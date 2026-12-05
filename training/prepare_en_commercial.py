"""Build commercially licensed English corpora for the transformer (A) and
adversarial (D) engines. Output: JSON arrays of {"text", "label" (1 = AI),
"source", "group", "model"[, "attack"]} as consumed by train_zh_detector.py
(whose name is historical: it fine-tunes any WordPiece classifier).

Replaces HC3 (not licensed for commercial use, docs/training_data_licensing.md):

  --task detector     DACTYL (MIT; GPT-4o, Claude 3.5, Gemini 1.5, Llama 3.x,
                      DeepSeek-V3, Mistral) + MAGE (Apache-2.0; 27 LLMs).
                      RAID is kept out entirely so it can serve as an external test.
  --task adversarial  RAID (MIT): 11 attacks (paraphrase, synonym swap,
                      homoglyph, zero-width, misspelling, …). Attacks are applied
                      to human and AI texts alike in RAID; every attack family is
                      balanced per label here, otherwise "was attacked" would
                      itself leak the label. Plus DACTYL's continued-pre-training
                      generations (built to evade detectors).

The App classifies sentence windows truncated at 192 WordPiece tokens, so half
of the samples are short 1–3 sentence windows and half are document heads.

Usage:
  .venv/bin/python prepare_en_commercial.py --task detector --out-dir data/en_commercial
  .venv/bin/python prepare_en_commercial.py --task adversarial --out-dir data/en_adversarial
"""
from __future__ import annotations

import argparse
import hashlib
import json
import random
import re
from pathlib import Path

import pandas as pd

SENT_SPLIT = re.compile(r"(?<=[.!?])\s+(?=[A-Z\"'])")


def split_of(group: str, dev: float, test: float) -> str:
    h = int(hashlib.sha1(group.encode()).hexdigest()[:8], 16) % 10_000
    if h < test * 10_000:
        return "test"
    if h < (test + dev) * 10_000:
        return "dev"
    return "train"


def view(text: str, rng: random.Random) -> str | None:
    """Either the document head or a 1–3 sentence window (App's unit)."""
    text = " ".join(text.split())
    if len(text.split()) < 15:
        return None
    if rng.random() < 0.5:
        return text
    sents = [s for s in SENT_SPLIT.split(text) if s.strip()]
    if len(sents) < 2:
        return text
    k = rng.randint(1, 3)
    start = rng.randrange(0, max(1, len(sents) - k + 1))
    window = " ".join(sents[start : start + k])
    return window if len(window.split()) >= 12 else text


def dactyl(data_dir: Path) -> pd.DataFrame:
    frames = []
    for split, name in (("train", "train"), ("validation", "dev"), ("test", "test")):
        df = pd.read_parquet(data_dir / "dactyl" / f"{split}.parquet",
                             columns=["id", "text", "domain", "model", "target"])
        frames.append(pd.DataFrame({
            "text": df["text"].astype(str), "label": df["target"].astype(int),
            "source": "dactyl:" + df["domain"].astype(str), "model": df["model"].astype(str),
            "group": "dactyl-" + df["id"].astype(str), "split": name,
        }))
    return pd.concat(frames)


def mage(data_dir: Path) -> pd.DataFrame:
    frames = []
    for split, name in (("train", "train"), ("valid", "dev"), ("test", "test")):
        df = pd.read_csv(data_dir / "mage" / f"{split}.csv")
        frames.append(pd.DataFrame({
            # MAGE: label 1 = human, 0 = machine
            "text": df["text"].astype(str), "label": 1 - df["label"].astype(int),
            "source": "mage:" + df["src"].astype(str).str.split("_").str[0],
            "model": df["src"].astype(str),
            "group": [f"mage-{name}-{i}" for i in range(len(df))], "split": name,
        }))
    return pd.concat(frames)


def raid(data_dir: Path, per_cell: int, seed: int) -> pd.DataFrame:
    """Reservoir-free sampling: keep a random fraction per chunk, then cap per
    (attack, label) cell."""
    cols = ["id", "source_id", "model", "domain", "attack", "title", "generation"]
    keep = []
    for chunk in pd.read_csv(data_dir / "raid" / "train.csv", usecols=cols, chunksize=250_000):
        # human rows are ~2% of RAID: keep them all, thin the AI rows
        human = chunk[chunk["model"] == "human"]
        ai = chunk[chunk["model"] != "human"].sample(frac=0.03, random_state=seed)
        keep.append(pd.concat([human, ai]))
    df = pd.concat(keep)
    df["label"] = (df["model"] != "human").astype(int)
    parts = []
    for (_, _), sub in df.groupby(["attack", "label"]):
        parts.append(sub.sample(min(per_cell, len(sub)), random_state=seed))
    df = pd.concat(parts)
    # human docs and their generations share the title → same split
    group = "raid-" + df["domain"].astype(str) + "-" + df["title"].astype(str)
    return pd.DataFrame({
        "text": df["generation"].astype(str), "label": df["label"],
        "source": "raid:" + df["domain"].astype(str), "model": df["model"].astype(str),
        "attack": df["attack"].astype(str), "group": group,
        "split": [split_of(g, 0.1, 0.1) for g in group],
    })


def balance(rows: list[dict], cap: int, rng: random.Random) -> list[dict]:
    """Balance labels *within* each corpus (and attack family), then merge.

    Balancing only the union lets one corpus be mostly human and another mostly
    AI (DACTYL is 4:1 human, MAGE 3:1 AI), and the model then learns which
    corpus a text came from instead of who wrote it."""
    cells: dict[str, dict[int, list[dict]]] = {}
    for r in rows:
        key = r["source"].split(":")[0] + "/" + r.get("attack", "-")
        cells.setdefault(key, {0: [], 1: []})[r["label"]].append(r)
    per_cell = max(1, cap // max(1, len(cells)))
    out = []
    for by in cells.values():
        n = min(per_cell, len(by[0]), len(by[1]))
        out += rng.sample(by[0], n) + rng.sample(by[1], n)
    rng.shuffle(out)
    return out


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--task", choices=["detector", "adversarial"], required=True)
    ap.add_argument("--data-dir", type=Path, default=Path("data/commercial"))
    ap.add_argument("--out-dir", type=Path, required=True)
    ap.add_argument("--train-per-class", type=int, default=30_000)
    ap.add_argument("--eval-per-class", type=int, default=3_000)
    ap.add_argument("--raid-per-cell", type=int, default=2_500)
    ap.add_argument("--seed", type=int, default=20261205)
    args = ap.parse_args()
    rng = random.Random(args.seed)

    if args.task == "detector":
        df = pd.concat([dactyl(args.data_dir), mage(args.data_dir)])
    else:
        cpt = dactyl(args.data_dir)
        cpt = cpt[cpt["model"].str.contains("fine-tuned-Llama", regex=False) |
                  (cpt["label"] == 0)]
        # pandas 3 drops grouping columns inside groupby.apply, so sample by hand
        cpt = pd.concat([
            sub.sample(min(len(sub), 4_000), random_state=args.seed)
            for _, sub in cpt.groupby(["split", "label"])
        ])
        cpt = cpt.copy()
        cpt["attack"] = "dactyl_cpt"
        df = pd.concat([raid(args.data_dir, args.raid_per_cell, args.seed), cpt])

    args.out_dir.mkdir(parents=True, exist_ok=True)
    summary = {}
    for split, cap in (("train", args.train_per_class), ("dev", args.eval_per_class),
                       ("test", args.eval_per_class)):
        rows = []
        for rec in df[df["split"] == split].to_dict("records"):
            text = view(rec["text"], rng) if split == "train" else " ".join(rec["text"].split())
            if not text or len(text.split()) < 12:
                continue
            row = {"text": text, "label": int(rec["label"]), "source": rec["source"],
                   "model": rec["model"], "group": rec["group"]}
            if "attack" in rec and isinstance(rec.get("attack"), str):
                row["attack"] = rec["attack"]
            rows.append(row)
        rows = balance(rows, cap, rng)
        name = "test_with_label" if split == "test" else split
        (args.out_dir / f"{name}.json").write_text(json.dumps(rows, ensure_ascii=False), encoding="utf-8")
        counts: dict[str, int] = {}
        for r in rows:
            k = f"{r['source'].split(':')[0]}/{r.get('attack', '-')}/{'ai' if r['label'] else 'human'}"
            counts[k] = counts.get(k, 0) + 1
        summary[name] = dict(sorted(counts.items()))
        print(name, len(rows), flush=True)
    (args.out_dir / "summary.json").write_text(json.dumps(summary, ensure_ascii=False, indent=2))


if __name__ == "__main__":
    main()
