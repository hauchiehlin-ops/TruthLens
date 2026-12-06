"""Evaluate the INT8 ONNX multilingual detector per language (Phase C.5).

Selects a global threshold on dev.json at --target-fpr (default 0.005),
and evaluates test.json per language (reporting FPR, Wilson 95% upper bound,
recall, and ROC-AUC), plus per-language dev thresholds for comparison.
"""

from __future__ import annotations

import argparse
import json
import math
from collections import defaultdict
from pathlib import Path

import numpy as np
import onnxruntime as ort
from sklearn.metrics import roc_auc_score
from tokenizers import Tokenizer


def wilson_upper_95(k: int, n: int) -> float:
    if n == 0:
        return 1.0
    z = 1.6448536269514722
    p = k / n
    denom = 1.0 + z * z / n
    center = p + z * z / (2 * n)
    rad = z * math.sqrt((p * (1.0 - p) + z * z / (4 * n)) / n)
    return min(1.0, (center + rad) / denom)


def score_texts(
    sess: ort.InferenceSession,
    tok: Tokenizer,
    texts: list[str],
    max_length: int = 192,
    batch_size: int = 32,
) -> np.ndarray:
    tok.enable_truncation(max_length=max_length)
    tok.enable_padding(length=max_length)
    probs = []
    for i in range(0, len(texts), batch_size):
        batch = texts[i : i + batch_size]
        encs = tok.encode_batch(batch)
        input_ids = np.array([e.ids for e in encs], dtype=np.int64)
        attention_mask = np.array([e.attention_mask for e in encs], dtype=np.int64)
        logits = sess.run(None, {"input_ids": input_ids, "attention_mask": attention_mask})[0]
        shifted = logits - logits.max(axis=-1, keepdims=True)
        exps = np.exp(shifted)
        p = exps[:, 1] / exps.sum(axis=-1)
        probs.append(p)
    return np.concatenate(probs) if probs else np.array([], dtype=np.float32)


def select_threshold(human_scores: np.ndarray, target_fpr: float) -> float:
    # Smallest threshold (rounded to 0.001) where FPR <= target_fpr
    for t in np.linspace(0.5, 0.999, 500):
        if float((human_scores >= t).mean()) <= target_fpr:
            return round(float(t), 4)
    return 0.999


def eval_group(labels: np.ndarray, scores: np.ndarray, thresh: float) -> dict:
    h = scores[labels == 0]
    a = scores[labels == 1]
    fp = int((h >= thresh).sum())
    tp = int((a >= thresh).sum())
    auc = float(roc_auc_score(labels, scores)) if len(np.unique(labels)) > 1 else float("nan")
    return {
        "n_human": int(len(h)),
        "n_ai": int(len(a)),
        "auc": round(auc, 4),
        "fpr": round(fp / max(len(h), 1), 4),
        "fpr_upper_95": round(wilson_upper_95(fp, len(h)), 4),
        "recall": round(tp / max(len(a), 1), 4),
    }


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--model", type=Path, default=Path("artifacts/multilingual_detector_onnx/multilingual_detector_int8.onnx"))
    ap.add_argument("--tokenizer", type=Path, default=Path("artifacts/multilingual_detector_onnx/tokenizer.json"))
    ap.add_argument("--dev", type=Path, default=Path("data/multilingual_detector/dev.json"))
    ap.add_argument("--test", type=Path, default=Path("data/multilingual_detector/test.json"))
    ap.add_argument("--target-fpr", type=float, default=0.005)
    ap.add_argument("--max-length", type=int, default=192)
    ap.add_argument("--json-out", type=Path, default=Path("validation/multilingual_detector_test.json"))
    args = ap.parse_args()

    sess = ort.InferenceSession(str(args.model), providers=["CPUExecutionProvider"])
    tok = Tokenizer.from_file(str(args.tokenizer))

    dev = json.loads(args.dev.read_text(encoding="utf-8"))
    test = json.loads(args.test.read_text(encoding="utf-8"))

    print(f"Scoring dev ({len(dev)} docs)...")
    dev_scores = score_texts(sess, tok, [r["text"] for r in dev], args.max_length)
    dev_labels = np.array([int(r["label"]) for r in dev])
    global_thresh = select_threshold(dev_scores[dev_labels == 0], args.target_fpr)
    print(f"Global dev threshold @ {args.target_fpr:.1%} FPR: {global_thresh}")

    print(f"Scoring test ({len(test)} docs)...")
    test_scores = score_texts(sess, tok, [r["text"] for r in test], args.max_length)
    test_labels = np.array([int(r["label"]) for r in test])

    by_lang_idx: dict[str, list[int]] = defaultdict(list)
    for i, r in enumerate(test):
        by_lang_idx[r.get("lang", "unknown")].append(i)

    dev_by_lang_idx: dict[str, list[int]] = defaultdict(list)
    for i, r in enumerate(dev):
        dev_by_lang_idx[r.get("lang", "unknown")].append(i)

    report = {
        "global_threshold": global_thresh,
        "target_fpr": args.target_fpr,
        "overall_test": eval_group(test_labels, test_scores, global_thresh),
        "per_language": {},
    }

    print(f"\n{'Lang':<6}{'N_h':>6}{'N_a':>6}{'AUC':>8}{'FPR':>8}{'FPRu95':>8}{'Recall':>8}  {'Pass?':<6}  {'LangThresh@0.5%':>15}")
    print("-" * 80)
    for lang in sorted(by_lang_idx):
        idx = by_lang_idx[lang]
        res = eval_group(test_labels[idx], test_scores[idx], global_thresh)
        d_idx = dev_by_lang_idx[lang]
        d_h = dev_scores[d_idx][dev_labels[d_idx] == 0]
        lt = select_threshold(d_h, args.target_fpr) if len(d_h) else global_thresh
        res_lt = eval_group(test_labels[idx], test_scores[idx], lt)
        res["lang_threshold"] = lt
        res["at_lang_threshold"] = res_lt
        passed = res["fpr_upper_95"] <= 0.01 and res["recall"] >= 0.50
        res["contract_pass_global"] = passed
        report["per_language"][lang] = res
        mark = "PASS" if passed else "FAIL"
        print(
            f"{lang:<6}{res['n_human']:>6}{res['n_ai']:>6}{res['auc']:>8.3f}"
            f"{res['fpr']:>7.1%}{res['fpr_upper_95']:>8.1%}{res['recall']:>8.1%}  "
            f"{mark:<6}  {lt:>6.3f} (FPRu95 {res_lt['fpr_upper_95']:.1%}, Rec {res_lt['recall']:.1%})"
        )

    args.json_out.parent.mkdir(parents=True, exist_ok=True)
    args.json_out.write_text(json.dumps(report, ensure_ascii=False, indent=2), encoding="utf-8")
    print(f"\nSaved to {args.json_out}")


if __name__ == "__main__":
    main()
