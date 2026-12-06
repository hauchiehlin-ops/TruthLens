"""Per-language evaluation & threshold calibration for multilingual Binoculars (Phase C.4).

Joins scores_multilingual.jsonl with corpus_multilingual.jsonl by id, splits each
language 50/50 by group_id (so human/AI pairs stay on the same side), selects
thresholds at target FPR (default 1% and 5%) on dev, and reports test FPR,
Wilson 95% upper bound, test recall, and ROC-AUC vs raw log_perplexity.
"""

from __future__ import annotations

import argparse
import json
import math
import random
from collections import defaultdict
from pathlib import Path

import numpy as np
from sklearn.metrics import roc_auc_score


def wilson_upper_95(k: int, n: int) -> float:
    if n == 0:
        return 1.0
    z = 1.6448536269514722  # one-sided 95%
    p = k / n
    denom = 1.0 + z * z / n
    center = p + z * z / (2 * n)
    rad = z * math.sqrt((p * (1.0 - p) + z * z / (4 * n)) / n)
    return min(1.0, (center + rad) / denom)


def eval_lang(rows: list[dict], target_fpr: float = 0.01, seed: int = 20261205) -> dict:
    by_group: dict[str, list[dict]] = defaultdict(list)
    for r in rows:
        by_group[r["group_id"]].append(r)

    groups = sorted(by_group)
    random.Random(seed).shuffle(groups)
    cut = len(groups) // 2
    dev = [r for g in groups[:cut] for r in by_group[g]]
    test = [r for g in groups[cut:] for r in by_group[g]]

    # Overall AUC (lower is AI -> negate score)
    y_all = np.array([1 if r["label"] == "ai" else 0 for r in rows])
    b_all = -np.array([r["binoculars"] for r in rows], dtype=float)
    p_all = -np.array([r["log_perplexity"] for r in rows], dtype=float)
    auc_bino = float(roc_auc_score(y_all, b_all))
    auc_ppl = float(roc_auc_score(y_all, p_all))

    def eval_split(key: str, fpr_budget: float):
        dev_h = np.array([r[key] for r in dev if r["label"] == "human"], dtype=float)
        thresh = float(np.quantile(dev_h, fpr_budget))
        test_h = np.array([r[key] for r in test if r["label"] == "human"], dtype=float)
        test_a = np.array([r[key] for r in test if r["label"] == "ai"], dtype=float)
        fp = int((test_h < thresh).sum())
        n_h = len(test_h)
        tp = int((test_a < thresh).sum())
        n_a = len(test_a)
        return {
            "threshold": round(thresh, 4),
            "test_fpr": round(fp / max(n_h, 1), 4),
            "test_fpr_upper95": round(wilson_upper_95(fp, n_h), 4),
            "test_recall": round(tp / max(n_a, 1), 4),
        }

    return {
        "n_docs": len(rows),
        "auc_binoculars": round(auc_bino, 4),
        "auc_log_ppl": round(auc_ppl, 4),
        "auc_diff": round(auc_bino - auc_ppl, 4),
        "bino_1pct": eval_split("binoculars", target_fpr),
        "ppl_1pct": eval_split("log_perplexity", target_fpr),
        "bino_5pct": eval_split("binoculars", 0.05),
        "ppl_5pct": eval_split("log_perplexity", 0.05),
    }


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--corpus", type=Path, default=Path("binoculars/data/corpus_multilingual.jsonl"))
    ap.add_argument("--scores", type=Path, default=Path("binoculars/data/scores_multilingual.jsonl"))
    ap.add_argument("--target-fpr", type=float, default=0.01)
    ap.add_argument("--json-out", type=Path, default=Path("validation/binoculars_multilingual.json"))
    args = ap.parse_args()

    meta = {}
    for line in args.corpus.open(encoding="utf-8"):
        if line.strip():
            r = json.loads(line)
            meta[r["id"]] = r

    by_lang: dict[str, list[dict]] = defaultdict(list)
    for line in args.scores.open(encoding="utf-8"):
        if not line.strip():
            continue
        r = json.loads(line)
        m = meta.get(r["id"], {})
        r["language"] = m.get("language", "unknown")
        r["group_id"] = m.get("group_id", r["doc_id"])
        by_lang[r["language"]].append(r)

    results = {}
    print(
        f"{'Lang':<6}{'N':>6}  {'BinoAUC':>8}{'PplAUC':>8}{'ΔAUC':>7} | "
        f"{'Bino@1%Rec':>10}{'FPRu95':>8}{'Thresh':>8} | {'Ppl@1%Rec':>10}"
    )
    print("-" * 82)
    for lang in sorted(by_lang):
        res = eval_lang(by_lang[lang], target_fpr=args.target_fpr)
        results[lang] = res
        b1 = res["bino_1pct"]
        p1 = res["ppl_1pct"]
        print(
            f"{lang:<6}{res['n_docs']:>6}  "
            f"{res['auc_binoculars']:>8.3f}{res['auc_log_ppl']:>8.3f}{res['auc_diff']:>+7.3f} | "
            f"{b1['test_recall']:>9.1%}{b1['test_fpr_upper95']:>8.1%}{b1['threshold']:>8.4f} | "
            f"{p1['test_recall']:>9.1%}"
        )

    args.json_out.parent.mkdir(parents=True, exist_ok=True)
    args.json_out.write_text(json.dumps(results, ensure_ascii=False, indent=2), encoding="utf-8")
    print(f"\nSaved to {args.json_out}")


if __name__ == "__main__":
    main()
