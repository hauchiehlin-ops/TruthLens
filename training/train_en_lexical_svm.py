"""Train the English lexical TF-IDF/SVM on commercially licensed corpora.

Why: the bundled `pan25_tfidf_svm.json` was the PAN 2025 baseline, whose weights
were fitted on a research-only, no-redistribution corpus (see
docs/training_data_licensing.md). This script reproduces the same model shape —
word 1–4-gram TF-IDF (1,000 features) + LinearSVC — so the App's
`Pan25TfidfScorer` keeps working unchanged, but fits it on:

  train/dev : DACTYL (MIT, 2024–25 generators incl. GPT-4o, Claude 3.5,
              Gemini 1.5, Llama 3.x, DeepSeek-V3) + MAGE (Apache-2.0, 27 LLMs)
  test      : DACTYL test + MAGE test (same corpora, unseen documents)
  external  : RAID train sample (MIT, 2023 generators) — never used for fitting

A Platt scale is fitted on the dev split and folded into the coefficients so
that the App's fixed 0.58 / 0.42 bands mean roughly the same thing as before.

Usage:
  .venv/bin/python train_en_lexical_svm.py \
      --data-dir data/commercial --output ../assets/models/pan25_tfidf_svm.json \
      --report validation/en_lexical_svm.json
"""
from __future__ import annotations

import argparse
import json
import math
import re
from pathlib import Path

import numpy as np
import pandas as pd
from sklearn.feature_extraction.text import TfidfVectorizer
from sklearn.linear_model import LogisticRegression
from sklearn.metrics import roc_auc_score
from sklearn.svm import LinearSVC

# Must match Pan25TfidfScorer.score(): lowercase, then \b[a-z0-9_]{2,}\b.
TOKEN_PATTERN = r"\b[a-z0-9_]{2,}\b"
TOKEN_RE = re.compile(TOKEN_PATTERN)
AI_BAND = 0.58  # stylometry_engine.dart: >= 0.58 is reported as AI-like
HUMAN_BAND = 0.42
APP_MIN_TOKENS = 100  # the engine only runs this model on >= 100 tokens


def n_tokens(text: str) -> int:
    return len(TOKEN_RE.findall(text.lower()))


def load_dactyl(data_dir: Path, split: str) -> pd.DataFrame:
    df = pd.read_parquet(data_dir / "dactyl" / f"{split}.parquet")
    return pd.DataFrame(
        {
            "text": df["text"].astype(str),
            "label": df["target"].astype(int),
            "source": "dactyl",
            "group": df["domain"].astype(str),
            "model": df["model"].astype(str),
        }
    )


def load_mage(data_dir: Path, split: str) -> pd.DataFrame:
    df = pd.read_csv(data_dir / "mage" / f"{split}.csv")
    # MAGE (DeepfakeTextDetect): label 1 = human-written, 0 = machine-generated.
    return pd.DataFrame(
        {
            "text": df["text"].astype(str),
            "label": 1 - df["label"].astype(int),
            "source": "mage",
            "group": df["src"].astype(str).str.split("_").str[0],
            "model": df["src"].astype(str),
        }
    )


def load_raid_sample(data_dir: Path, per_class: int, seed: int) -> pd.DataFrame:
    path = data_dir / "raid" / "train.csv"
    if per_class <= 0 or not path.exists():
        return pd.DataFrame(columns=["text", "label", "source", "group", "model"])
    rng = np.random.default_rng(seed)
    keep = []
    cols = ["model", "domain", "attack", "generation"]
    for chunk in pd.read_csv(path, usecols=cols, chunksize=200_000):
        chunk = chunk[chunk["attack"] == "none"]
        # thin the stream so the sample spans the whole file, not its head
        keep.append(chunk.sample(frac=0.05, random_state=int(rng.integers(1 << 31))))
    df = pd.concat(keep)
    human = df[df["model"] == "human"]
    ai = df[df["model"] != "human"]
    human = human.sample(min(per_class, len(human)), random_state=seed)
    ai = ai.sample(min(per_class, len(ai)), random_state=seed)
    out = pd.concat([human, ai])
    return pd.DataFrame(
        {
            "text": out["generation"].astype(str),
            "label": (out["model"] != "human").astype(int),
            "source": "raid",
            "group": out["domain"].astype(str),
            "model": out["model"].astype(str),
        }
    )


def balance(df: pd.DataFrame, per_class: int, seed: int) -> pd.DataFrame:
    """Balance labels within each corpus, then merge (see prepare_en_commercial.py:
    DACTYL is mostly human and MAGE mostly AI, so a union-level balance would
    teach the model which corpus a text came from)."""
    sources = sorted(df["source"].unique())
    per_cell = max(1, per_class // len(sources))
    parts = []
    for source in sources:
        sub = df[df["source"] == source]
        n = min(per_cell, (sub["label"] == 0).sum(), (sub["label"] == 1).sum())
        for label in (0, 1):
            parts.append(sub[sub["label"] == label].sample(n, random_state=seed))
    return pd.concat(parts).sample(frac=1, random_state=seed)


def wilson_upper(k: int, n: int, z: float = 1.959964) -> float:
    if n == 0:
        return float("nan")
    p = k / n
    denom = 1 + z * z / n
    centre = p + z * z / (2 * n)
    margin = z * math.sqrt(p * (1 - p) / n + z * z / (4 * n * n))
    return (centre + margin) / denom


def score_asset(asset: dict, texts: list[str]) -> np.ndarray:
    """Replays Pan25TfidfScorer.score() exactly, for any exported asset."""
    vocab = asset["vocabulary"]
    idf = asset["idf"]
    coef = asset["coefficients"]
    out = []
    for raw in texts:
        toks = TOKEN_RE.findall(raw.lower())
        counts: dict[int, float] = {}
        for n in range(1, 5):
            for s in range(0, len(toks) - n + 1):
                i = vocab.get(" ".join(toks[s : s + n]))
                if i is not None:
                    counts[i] = counts.get(i, 0.0) + 1.0
        if not counts:
            out.append(0.5)
            continue
        vals = {i: c * idf[i] for i, c in counts.items()}
        norm = math.sqrt(sum(v * v for v in vals.values()))
        if norm == 0:
            out.append(0.5)
            continue
        d = asset["intercept"] + sum(v / norm * coef[i] for i, v in vals.items())
        out.append(1 / (1 + math.exp(-d)))
    return np.array(out)


def metrics(labels: np.ndarray, probs: np.ndarray) -> dict:
    human = probs[labels == 0]
    ai = probs[labels == 1]
    fp = int((human >= AI_BAND).sum())
    return {
        "n_human": int(len(human)),
        "n_ai": int(len(ai)),
        "auc": round(float(roc_auc_score(labels, probs)), 4) if len(set(labels)) == 2 else None,
        "fpr_at_ai_band": round(fp / max(len(human), 1), 4),
        "fpr_upper_95": round(wilson_upper(fp, len(human)), 4),
        "recall_at_ai_band": round(float((ai >= AI_BAND).mean()), 4) if len(ai) else None,
        "human_called_human": round(float((human <= HUMAN_BAND).mean()), 4) if len(human) else None,
    }


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--data-dir", type=Path, default=Path("data/commercial"))
    ap.add_argument("--output", type=Path, required=True)
    ap.add_argument("--report", type=Path, required=True)
    ap.add_argument("--old-asset", type=Path, default=None,
                    help="previous asset to replay on the same test sets for comparison")
    ap.add_argument("--per-class", type=int, default=60_000)
    ap.add_argument("--vocab-docs", type=int, default=40_000)
    ap.add_argument("--raid-per-class", type=int, default=5_000)
    ap.add_argument("--seed", type=int, default=42)
    ap.add_argument("--max-features", type=int, default=1000)
    ap.add_argument("--C", type=float, default=1.0)
    args = ap.parse_args()

    train = pd.concat([load_dactyl(args.data_dir, "train"), load_mage(args.data_dir, "train")])
    dev = pd.concat([load_dactyl(args.data_dir, "validation"), load_mage(args.data_dir, "valid")])
    tests = {
        "dactyl_test": load_dactyl(args.data_dir, "test"),
        "mage_test": load_mage(args.data_dir, "test"),
        "raid_external": load_raid_sample(args.data_dir, args.raid_per_class, args.seed),
    }
    train = train[train["text"].map(n_tokens) >= 30]
    train = balance(train, args.per_class, args.seed)
    dev = balance(dev[dev["text"].map(n_tokens) >= APP_MIN_TOKENS], 10_000, args.seed)
    print(f"train {len(train)} (AI {train.label.sum()}), dev {len(dev)}", flush=True)

    vec = TfidfVectorizer(
        ngram_range=(1, 4), max_features=args.max_features, lowercase=True, token_pattern=TOKEN_PATTERN
    )
    vec.fit(train["text"].sample(min(args.vocab_docs, len(train)), random_state=args.seed))
    clf = LinearSVC(C=args.C, class_weight="balanced", max_iter=5000)
    clf.fit(vec.transform(train["text"]), train["label"])

    # Platt scale on dev, folded into the linear model: sigmoid(a*d + b).
    d_dev = clf.decision_function(vec.transform(dev["text"])).reshape(-1, 1)
    platt = LogisticRegression().fit(d_dev, dev["label"])
    a = float(platt.coef_[0][0])
    b = float(platt.intercept_[0])
    coef = (clf.coef_[0] * a).tolist()
    intercept = float(clf.intercept_[0] * a + b)

    terms = vec.vocabulary_
    asset = {
        "format": "omnitrace-pan25-tfidf-svm-v1",  # kept: the scorer checks this id
        "source": "OmniTrace English lexical TF-IDF/SVM (PAN 2025 baseline architecture), "
                  "trained on DACTYL (MIT) + MAGE (Apache-2.0)",
        "source_url": "https://huggingface.co/datasets/ShantanuT01/DACTYL",
        "training_corpora": [
            {"name": "DACTYL", "url": "https://huggingface.co/datasets/ShantanuT01/DACTYL", "license": "MIT"},
            {"name": "MAGE", "url": "https://huggingface.co/datasets/yaful/MAGE", "license": "Apache-2.0"},
        ],
        "license": "Apache-2.0 (architecture from the PAN 2025 baseline code); weights trained by OmniTrace",
        "ngram_range": [1, 4],
        "intercept": intercept,
        "vocabulary": {t: int(i) for t, i in terms.items()},
        "idf": vec.idf_.tolist(),
        "coefficients": coef,
    }

    report: dict = {"train_size": len(train), "dev_size": len(dev), "platt": {"a": a, "b": b},
                    "ai_band": AI_BAND, "min_tokens": APP_MIN_TOKENS, "results": {}}
    old = json.loads(args.old_asset.read_text()) if args.old_asset else None
    for name, df in tests.items():
        if df.empty:
            continue
        df = df[df["text"].map(n_tokens) >= APP_MIN_TOKENS]
        df = balance(df, 5_000, args.seed)
        labels = df["label"].to_numpy()
        texts = df["text"].tolist()
        entry = {"new": metrics(labels, score_asset(asset, texts))}
        if old is not None:
            entry["old_pan25"] = metrics(labels, score_asset(old, texts))
        per_model = {}
        probs = score_asset(asset, texts)
        ai_rows = df.reset_index(drop=True)
        for model, idx in ai_rows[ai_rows["label"] == 1].groupby("model").groups.items():
            per_model[model] = round(float((probs[list(idx)] >= AI_BAND).mean()), 3)
        entry["recall_by_generator"] = per_model
        report["results"][name] = entry
        print(name, json.dumps(entry, ensure_ascii=False), flush=True)

    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(asset, ensure_ascii=True, separators=(",", ":")), encoding="utf-8")
    args.report.parent.mkdir(parents=True, exist_ok=True)
    args.report.write_text(json.dumps(report, ensure_ascii=False, indent=2), encoding="utf-8")
    print(f"wrote {args.output} and {args.report}")


if __name__ == "__main__":
    main()
