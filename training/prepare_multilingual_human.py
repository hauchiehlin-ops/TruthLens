"""Fetch commercially-licensed human prose for 8 languages (ja, ko, th, id, ms, it, bg, ur).

Sources:
  - wikimedia/wikipedia (20231101.<lang>, CC-BY-SA)
  - HuggingFaceFW/fineweb-2 (<fw_config>, ODC-By, strictly dump < CC-MAIN-2022-49)

Streams Parquet row groups via HfFileSystem so we only download what we need.
Outputs JSONL with {text, label=0, lang, group, source, title}.
"""

from __future__ import annotations

import argparse
import json
import random
import re
from pathlib import Path

import pyarrow.parquet as pq
from huggingface_hub import HfApi, HfFileSystem

PRE_CHATGPT_DUMP = "CC-MAIN-2022-49"

LANGS: dict[str, str] = {
    "ja": "jpn_Jpan",
    "ko": "kor_Hang",
    "th": "tha_Thai",
    "id": "ind_Latn",
    "ms": "zsm_Latn",
    "it": "ita_Latn",
    "bg": "bul_Cyrl",
    "ur": "urd_Arab",
}


def extract_chunk(text: str, lo: int, hi: int, rng: random.Random) -> str | None:
    paras = [p.strip() for p in re.split(r"\n\s*\n|\n", text) if len(p.strip()) >= 40]
    if not paras:
        return None
    chunks: list[str] = []
    cur = ""
    for p in paras:
        if len(cur) + len(p) > hi and len(cur) >= lo:
            chunks.append(cur)
            cur = ""
        cur = f"{cur}\n{p}" if cur else p
        if len(cur) > hi:
            chunks.append(cur[:hi])
            cur = ""
    if len(cur) >= lo:
        chunks.append(cur)
    return rng.choice(chunks) if chunks else None


def fetch_wiki(
    api: HfApi,
    fs: HfFileSystem,
    lang: str,
    target: int,
    lo: int,
    hi: int,
    rng: random.Random,
) -> list[dict]:
    files = sorted(
        f.path
        for f in api.list_repo_tree(
            "wikimedia/wikipedia", path_in_repo=f"20231101.{lang}", repo_type="dataset"
        )
        if f.path.endswith(".parquet")
    )
    rows: list[dict] = []
    for fpath in files:
        with fs.open(f"datasets/wikimedia/wikipedia/{fpath}", "rb") as f:
            pf = pq.ParquetFile(f)
            rg_indices = list(range(pf.num_row_groups))
            rng.shuffle(rg_indices)
            for rg in rg_indices:
                table = pf.read_row_group(rg, columns=["id", "title", "text"])
                records = table.to_pylist()
                rng.shuffle(records)
                for rec in records:
                    chunk = extract_chunk(rec["text"], lo, hi, rng)
                    if chunk:
                        rows.append(
                            {
                                "text": chunk,
                                "label": 0,
                                "lang": lang,
                                "group": f"wiki-{lang}-{rec['id']}",
                                "source": f"wikipedia_{lang}",
                                "title": rec.get("title", ""),
                            }
                        )
                        if len(rows) >= target:
                            return rows
    return rows


def fetch_fineweb2(
    api: HfApi,
    fs: HfFileSystem,
    lang: str,
    fw_config: str,
    target: int,
    lo: int,
    hi: int,
    rng: random.Random,
) -> list[dict]:
    files = sorted(
        f.path
        for f in api.list_repo_tree(
            "HuggingFaceFW/fineweb-2",
            path_in_repo=f"data/{fw_config}/train",
            repo_type="dataset",
        )
        if f.path.endswith(".parquet")
    )
    rng.shuffle(files)
    rows: list[dict] = []
    for fpath in files:
        with fs.open(f"datasets/HuggingFaceFW/fineweb-2/{fpath}", "rb") as f:
            pf = pq.ParquetFile(f)
            rg_indices = list(range(pf.num_row_groups))
            rng.shuffle(rg_indices)
            for rg in rg_indices:
                table = pf.read_row_group(rg, columns=["id", "text", "dump"])
                records = table.to_pylist()
                rng.shuffle(records)
                for rec in records:
                    dump = rec.get("dump") or ""
                    if not dump or dump >= PRE_CHATGPT_DUMP:
                        continue
                    chunk = extract_chunk(rec["text"], lo, hi, rng)
                    if chunk:
                        rows.append(
                            {
                                "text": chunk,
                                "label": 0,
                                "lang": lang,
                                "group": f"fw2-{lang}-{rec['id']}",
                                "source": f"fineweb2_{fw_config}",
                                "title": "",
                            }
                        )
                        if len(rows) >= target:
                            return rows
    return rows


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--per-source", type=int, default=350, help="Docs per source per language")
    ap.add_argument("--min-chars", type=int, default=200)
    ap.add_argument("--max-chars", type=int, default=1200)
    ap.add_argument(
        "--out",
        type=Path,
        default=Path("data/multilingual/human_8langs.jsonl"),
    )
    ap.add_argument("--langs", nargs="+", default=list(LANGS.keys()))
    args = ap.parse_args()

    args.out.parent.mkdir(parents=True, exist_ok=True)
    api = HfApi()
    fs = HfFileSystem()
    rng = random.Random(20261205)

    all_rows: list[dict] = []
    for lang in args.langs:
        fw_cfg = LANGS[lang]
        # CJK/Thai characters carry more info per char than Latin/Cyrillic
        lo = 150 if lang in ("ja", "ko", "th") else args.min_chars
        hi = 800 if lang in ("ja", "ko", "th") else args.max_chars
        w = fetch_wiki(api, fs, lang, args.per_source, lo, hi, rng)
        fw = fetch_fineweb2(api, fs, lang, fw_cfg, args.per_source, lo, hi, rng)
        print(f"{lang}: wiki={len(w)}, fineweb2={len(fw)}")
        all_rows.extend(w)
        all_rows.extend(fw)

    with args.out.open("w", encoding="utf-8") as handle:
        for r in all_rows:
            handle.write(json.dumps(r, ensure_ascii=False) + "\n")
    print(f"Wrote {len(all_rows)} rows to {args.out}")


if __name__ == "__main__":
    main()
