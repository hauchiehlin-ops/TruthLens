"""Build a commercially licensed Chinese human/AI corpus (train/dev JSON arrays).

Why: the shipped Chinese models were trained with NLPCC-2025 (no licence) and
HC3-Chinese (CC-BY-SA with CC-BY-NC / unknown subsets), which cannot ship in a
paid App (docs/training_data_licensing.md). This script assembles a
replacement from sources whose licences allow commercial use:

  DetectRL-X zh (MIT)       human + AI, 2025 generators, document-rewrite register
  WildChat-4.8M (ODC-By)    AI only: Chinese assistant replies (GPT-3.5/4/4o) —
                            replaces HC3's assistant-reply register
  Wikipedia zh (CC-BY-SA)   human: expository prose
  FineWeb-2 cmn_Hani (ODC-By) human: web prose, only crawls before 2022-11
                            (pre-ChatGPT) so the human side is not AI-contaminated

Without the extra human sources DetectRL-X alone accused 67% of human Q&A text
(README, "兩個必須記住的教訓"); they are here to widen the human distribution.

Every source is split by group (record / article / document / conversation)
before chunking, so no source document spans train and dev. Output rows are
{"text", "label" (1 = AI), "source", "group"}.

Usage:
  .venv/bin/python prepare_zh_commercial.py --data-dir data/commercial \
      --detectrl-dir data/detectrl_x/zh --out-dir data/zh_commercial
"""
from __future__ import annotations

import argparse
import glob
import hashlib
import json
import random
import re
from pathlib import Path

import pyarrow.parquet as pq

HAN = re.compile(r"[一-鿿]")
PRE_CHATGPT_DUMP = "CC-MAIN-2022-49"  # ChatGPT launched 2022-11-30


def han_ratio(text: str) -> float:
    return len(HAN.findall(text)) / max(len(text), 1)


def strip_markdown(text: str) -> str:
    """Rendered documents carry no markdown marks; leaving them on the AI side
    only would teach the model that '**' means AI."""
    text = re.sub(r"```.*?```", " ", text, flags=re.S)
    text = re.sub(r"`([^`]*)`", r"\1", text)
    text = re.sub(r"(\*\*|__)(.+?)\1", r"\2", text)
    text = re.sub(r"^\s{0,3}#{1,6}\s*", "", text, flags=re.M)
    text = re.sub(r"^\s*[-*+]\s+", "", text, flags=re.M)
    text = re.sub(r"\[([^\]]+)\]\([^)]+\)", r"\1", text)
    return text.strip()


def chunks(text: str, lo: int, hi: int) -> list[str]:
    """Greedy paragraph packing into lo..hi characters."""
    out, cur = [], ""
    for para in re.split(r"\n\s*\n|\n", text):
        para = para.strip()
        if not para:
            continue
        if len(cur) + len(para) > hi and len(cur) >= lo:
            out.append(cur)
            cur = ""
        cur = f"{cur}\n{para}" if cur else para
        if len(cur) > hi:
            out.append(cur[:hi])
            cur = ""
    if len(cur) >= lo:
        out.append(cur)
    return out


def is_dev(group: str, frac: float) -> bool:
    h = int(hashlib.sha1(group.encode()).hexdigest()[:8], 16)
    return (h % 10_000) < frac * 10_000


def read_parquet_rows(pattern: str, columns: list[str], limit: int):
    seen = 0
    for path in sorted(glob.glob(pattern)):
        pf = pq.ParquetFile(path)
        for batch in pf.iter_batches(batch_size=2048, columns=columns):
            for row in batch.to_pylist():
                yield row
                seen += 1
                if seen >= limit:
                    return


def load_wiki(data_dir: Path, target: int, lo: int, hi: int, rng: random.Random):
    rows = []
    for row in read_parquet_rows(str(data_dir / "wiki_zh" / "*.parquet"), ["id", "text"], target * 3):
        pieces = [c for c in chunks(row["text"], lo, hi) if han_ratio(c) > 0.5]
        if pieces:
            rows.append({"text": rng.choice(pieces), "label": 0, "source": "wikipedia_zh",
                         "group": f"wiki-{row['id']}"})
        if len(rows) >= target:
            break
    return rows


def load_wiki_leads(data_dir: Path, target: int, lo: int, hi: int, skip: int):
    """Lead paragraphs of Wikipedia articles (short definitional prose,
    "X 是指…"). The body chunks from load_wiki are ≥150 chars from anywhere in
    an article, so short encyclopedic definitions were missing on the human
    side and got flagged as AI. Articles used by load_wiki are skipped."""
    rows = []
    for k, row in enumerate(read_parquet_rows(str(data_dir / "wiki_zh" / "*.parquet"),
                                              ["id", "text"], 10_000_000)):
        if k < skip:
            continue
        paras = [p.strip() for p in re.split(r"\n\s*\n|\n", row["text"]) if p.strip()]
        lead = paras[0] if paras else ""
        if lo <= len(lead) <= hi and han_ratio(lead) > 0.5:
            rows.append({"text": lead, "label": 0, "source": "wikipedia_zh_lead",
                         "group": f"wiki-{row['id']}"})
        if len(rows) >= target:
            break
    return rows


def load_fineweb(data_dir: Path, target: int, lo: int, hi: int, rng: random.Random):
    rows = []
    cols = ["id", "text", "dump"]
    for row in read_parquet_rows(str(data_dir / "fineweb2_zh" / "*.parquet"), cols, target * 40):
        if not row.get("dump") or row["dump"] >= PRE_CHATGPT_DUMP:
            continue
        pieces = [c for c in chunks(row["text"], lo, hi) if han_ratio(c) > 0.6]
        if pieces:
            rows.append({"text": rng.choice(pieces), "label": 0, "source": "fineweb2_zh",
                         "group": f"fw-{row['id']}"})
        if len(rows) >= target:
            break
    return rows


def load_csl(data_dir: Path, target: int, lo: int, rng: random.Random):
    """CSL scientific abstracts (2010–2020, pre-ChatGPT). NeuCLIR's HF mirror
    is tagged Apache-2.0; the original ydli-ai/CSL repo states no licence, so
    this source is medium risk (docs/training_data_licensing.md)."""
    import gzip
    path = data_dir / "csl" / "csl.jsonl.gz"
    if target <= 0 or not path.exists():
        return []
    rows = []
    with gzip.open(path, "rt", encoding="utf-8") as handle:
        for line in handle:
            row = json.loads(line)
            text = (row.get("abstract") or "").strip()
            if len(text) >= lo and han_ratio(text) > 0.6:
                rows.append({"text": text, "label": 0, "source": "csl",
                             "group": f"csl-{row['doc_id']}"})
    rng.shuffle(rows)
    return rows[:target]


def load_oasst(path: Path, max_ai: float, target: int, rng: random.Random):
    """OpenAssistant oasst1/oasst2 Chinese assistant replies written by
    volunteers (Apache-2.0): the human side of the assistant-reply register.
    Many 2023 volunteers pasted ChatGPT answers, so rows are pre-scored with
    the independent AIGC_detector_zhv3 and only low scores are kept."""
    if target <= 0 or not path.exists():
        return []
    rows = []
    for line in path.open(encoding="utf-8"):
        r = json.loads(line)
        if r["zhv3_ai"] < max_ai and han_ratio(r["text"]) > 0.5:
            rows.append({"text": strip_markdown(r["text"]), "label": 0, "source": "oasst_zh",
                         "group": f"oasst-{r['tree']}"})
    rng.shuffle(rows)
    return rows[:target]


def load_mfa(data_dir: Path, target: int, lo: int, hi: int, rng: random.Random):
    """Ministry of Foreign Affairs press-conference Q&A (MNBVC qa/mfa, 2001–2022,
    pre-ChatGPT): spoken human answers. Fields 问/答 are sometimes swapped, so
    the longer one is taken."""
    import gzip
    path = data_dir / "mnbvc" / "qa" / "20230196" / "mfa" / "0.jsonl.gz"
    if target <= 0 or not path.exists():
        return []
    rows = []
    for line in gzip.open(path, "rt", encoding="utf-8"):
        r = json.loads(line)
        created = (r.get("元数据") or {}).get("create_time", "")
        if created and created[:8] >= "20221130":
            continue
        text = max((r.get("问") or "", r.get("答") or ""), key=len).strip()
        if len(text) >= lo and han_ratio(text) > 0.6:
            rows.append({"text": text[:hi], "label": 0, "source": "mfa_qa", "group": f"mfa-{r['id']}"})
    rng.shuffle(rows)
    return rows[:target]


def load_webqa(data_dir: Path, target: int, lo: int, hi: int, rng: random.Random):
    """Baidu WebQA evidence passages (2016 web Q&A snippets; HF suolyer/webqa,
    tagged Apache-2.0 — the original release is Baidu's, medium risk)."""
    if target <= 0:
        return []
    rows = []
    for split in ("train", "dev", "test"):
        path = data_dir / "webqa" / f"{split}.json"
        if not path.exists():
            continue
        raw = path.read_text(encoding="utf-8")
        items = json.loads(raw) if raw.lstrip().startswith("[") else [json.loads(l) for l in raw.splitlines() if l.strip()]
        for i, r in enumerate(items):
            for j, passage in enumerate((r.get("output") or "").split("<e>")):
                passage = passage.strip()
                if len(passage) >= lo and han_ratio(passage) > 0.6:
                    rows.append({"text": passage[:hi], "label": 0, "source": "webqa",
                                 "group": f"webqa-{split}-{i}"})
                    break
    rng.shuffle(rows)
    return rows[:target]


def shingles(text: str, n: int = 20) -> set[str]:
    t = re.sub(r"\s+", "", text)
    return {t[i:i + n] for i in range(0, max(1, len(t) - n + 1), n // 2)}


def drop_overlap(rows: list[dict], eval_paths: list[Path]) -> list[dict]:
    """Remove training rows sharing any 20-char span with an evaluation set, so
    external NLPCC / HC3 numbers stay external (WebQA and HC3 both quote
    Baidu pages)."""
    banned: set[str] = set()
    for path in eval_paths:
        for r in json.loads(path.read_text(encoding="utf-8")):
            t = re.sub(r"\s+", "", r["text"])
            banned.update(t[i:i + 20] for i in range(0, max(1, len(t) - 19)))
    kept = [r for r in rows if not (shingles(r["text"]) & banned)]
    print(f"dedup: dropped {len(rows) - len(kept)} of {len(rows)} rows overlapping eval sets", flush=True)
    return kept


def load_wildchat(data_dir: Path, target: int, lo: int, hi: int, rng: random.Random):
    rows = []
    cols = ["conversation_hash", "model", "language", "conversation"]
    for row in read_parquet_rows(str(data_dir / "wildchat" / "*.parquet"), cols, 10_000_000):
        if row.get("language") != "Chinese":
            continue
        replies = [t.get("content") or "" for t in row["conversation"] if t.get("role") == "assistant"]
        replies = [strip_markdown(r) for r in replies if len(r) >= lo]
        replies = [r for r in replies if han_ratio(r) > 0.5]
        if not replies:
            continue
        text = rng.choice(replies)
        if len(text) > hi:
            text = chunks(text, lo, hi)[0] if chunks(text, lo, hi) else text[:hi]
        rows.append({"text": text, "label": 1, "source": f"wildchat:{row.get('model')}",
                     "group": f"wc-{row['conversation_hash']}"})
        if len(rows) >= target:
            break
    return rows


def load_detectrl(detectrl_dir: Path, split: str):
    rows = json.loads((detectrl_dir / f"{split}.json").read_text(encoding="utf-8"))
    return [{"text": r["text"], "label": int(r["label"]), "source": "detectrl_x",
             "group": f"drx-{r.get('id', i)}"} for i, r in enumerate(rows)]


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--data-dir", type=Path, default=Path("data/commercial"))
    ap.add_argument("--detectrl-dir", type=Path, default=Path("data/detectrl_x/zh"))
    ap.add_argument("--out-dir", type=Path, default=Path("data/zh_commercial"))
    ap.add_argument("--wildchat", type=int, default=12_000)
    ap.add_argument("--wiki", type=int, default=7_000)
    ap.add_argument("--fineweb", type=int, default=7_000)
    ap.add_argument("--csl", type=int, default=0, help="CSL abstracts (medium licence risk)")
    ap.add_argument("--oasst-scored", type=Path, default=Path("data/commercial/oasst_zh_scored.jsonl"))
    ap.add_argument("--oasst", type=int, default=0, help="oasst zh human assistant replies")
    ap.add_argument("--oasst-max-ai", type=float, default=0.5)
    ap.add_argument("--wiki-leads", type=int, default=0, help="Wikipedia lead paragraphs (60–400 chars)")
    ap.add_argument("--mfa", type=int, default=0, help="MFA press-conference Q&A")
    ap.add_argument("--webqa", type=int, default=0, help="WebQA evidence passages (medium risk)")
    ap.add_argument("--exclude", type=Path, action="append", default=[],
                    help="evaluation set whose text must not appear in training (repeatable)")
    ap.add_argument("--min-chars", type=int, default=150)
    ap.add_argument("--max-chars", type=int, default=900)
    ap.add_argument("--dev-fraction", type=float, default=0.15)
    ap.add_argument("--seed", type=int, default=20261205)
    args = ap.parse_args()
    rng = random.Random(args.seed)

    extra = (
        load_wildchat(args.data_dir, args.wildchat, args.min_chars, args.max_chars, rng)
        + load_wiki(args.data_dir, args.wiki, args.min_chars, args.max_chars, rng)
        + load_fineweb(args.data_dir, args.fineweb, args.min_chars, args.max_chars, rng)
        + load_csl(args.data_dir, args.csl, args.min_chars, rng)
        + load_oasst(args.oasst_scored, args.oasst_max_ai, args.oasst, rng)
        + load_wiki_leads(args.data_dir, args.wiki_leads, 60, 400, skip=args.wiki * 3)
        + load_mfa(args.data_dir, args.mfa, args.min_chars, args.max_chars, rng)
        + load_webqa(args.data_dir, args.webqa, args.min_chars, args.max_chars, rng)
    )
    if args.exclude:
        extra = drop_overlap(extra, args.exclude)
    train = load_detectrl(args.detectrl_dir, "train")
    dev = load_detectrl(args.detectrl_dir, "dev")
    for row in extra:
        (dev if is_dev(row["group"], args.dev_fraction) else train).append(row)
    rng.shuffle(train)
    rng.shuffle(dev)

    args.out_dir.mkdir(parents=True, exist_ok=True)
    for name, rows in (("train", train), ("dev", dev)):
        (args.out_dir / f"{name}.json").write_text(
            json.dumps(rows, ensure_ascii=False), encoding="utf-8")
    summary = {}
    for name, rows in (("train", train), ("dev", dev)):
        counts: dict[str, int] = {}
        for r in rows:
            key = f"{r['source'].split(':')[0]}/{'ai' if r['label'] else 'human'}"
            counts[key] = counts.get(key, 0) + 1
        summary[name] = dict(sorted(counts.items()))
    (args.out_dir / "summary.json").write_text(json.dumps(summary, ensure_ascii=False, indent=2))
    print(json.dumps(summary, ensure_ascii=False, indent=2))


if __name__ == "__main__":
    main()
