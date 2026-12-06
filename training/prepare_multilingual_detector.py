"""Assemble a balanced 16-language commercially-licensed corpus for Phase C.5.

Combines:
  - 6 DetectRL-X languages (ar, de, es, fr, pt, ru; MIT)
  - 8 local languages (bg, id, it, ja, ko, ms, th, ur; Wiki CC-BY-SA + FineWeb-2 ODC-By vs Qwen2.5-1.5B-Instruct Apache-2.0)
  - en: data/en_commercial/{train,dev,test_with_label}.json (DACTYL + MAGE)
  - zh: data/zh_commercial4/{train,dev}.json + DetectRL-X zh test

Balances human (label=0) and AI (label=1) 1:1 per language and per source,
and splits strictly by group_id so no document/topic leaks across train/dev/test.
"""

from __future__ import annotations

import argparse
import json
import random
from collections import defaultdict
from pathlib import Path


def balance_per_source(rows: list[dict], cap: int, rng: random.Random) -> list[dict]:
    by_src_lbl: dict[tuple[str, int], list[dict]] = defaultdict(list)
    for r in rows:
        src = r.get("source", r.get("domain", "default"))
        by_src_lbl[(src, int(r["label"]))].append(r)

    sources = sorted({s for (s, _) in by_src_lbl})
    balanced: list[dict] = []
    # Pair human & AI within the same source when both exist; otherwise pool remaining
    unpaired_h, unpaired_a = [], []
    for s in sources:
        h = by_src_lbl.get((s, 0), [])
        a = by_src_lbl.get((s, 1), [])
        rng.shuffle(h)
        rng.shuffle(a)
        k = min(len(h), len(a))
        if k > 0:
            balanced.extend(h[:k])
            balanced.extend(a[:k])
        unpaired_h.extend(h[k:])
        unpaired_a.extend(a[k:])

    rng.shuffle(unpaired_h)
    rng.shuffle(unpaired_a)
    extra = min(len(unpaired_h), len(unpaired_a))
    balanced.extend(unpaired_h[:extra])
    balanced.extend(unpaired_a[:extra])

    # Cap total while preserving 1:1 human/AI
    h_all = [r for r in balanced if int(r["label"]) == 0]
    a_all = [r for r in balanced if int(r["label"]) == 1]
    rng.shuffle(h_all)
    rng.shuffle(a_all)
    half = min(cap // 2, len(h_all), len(a_all))
    out = h_all[:half] + a_all[:half]
    rng.shuffle(out)
    return out


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--out-dir", type=Path, default=Path("data/multilingual_detector"))
    ap.add_argument("--train-per-lang", type=int, default=2000)
    ap.add_argument("--dev-per-lang", type=int, default=300)
    ap.add_argument("--test-per-lang", type=int, default=400)
    ap.add_argument("--zh-train", type=int, default=4000)
    ap.add_argument("--zh-dev", type=int, default=600)
    args = ap.parse_args()

    rng = random.Random(20261206)
    train_all, dev_all, test_all = [], [], []

    # 1. DetectRL-X 6 languages
    drx_map = {
        "arabic": "ar",
        "german": "de",
        "spanish": "es",
        "french": "fr",
        "portuguese": "pt",
        "russian": "ru",
    }
    print("Loading DetectRL-X 6 languages...")
    drx_data = json.load(open("data/commercial/detectrl_x/binary_general_open.json"))
    drx_buckets: dict[tuple[str, str], list[dict]] = defaultdict(list)
    for idx, row in enumerate(drx_data):
        code = drx_map.get(row.get("lang"))
        if not code:
            continue
        sp = row.get("split", "train")
        if sp not in ("train", "dev", "test"):
            sp = "train"
        h = " ".join((row.get("human_written_text") or "").split())
        a = " ".join((row.get("llm_generated_text") or "").split())
        if len(h) < 120 or len(a) < 120:
            continue
        gid = f"drx:{code}:{idx}"
        dom = row.get("domain", "general")
        drx_buckets[(code, sp)].append({"text": h, "label": 0, "lang": code, "source": f"drx_{dom}", "group": gid})
        drx_buckets[(code, sp)].append({"text": a, "label": 1, "lang": code, "source": f"drx_{dom}", "group": gid})
    for code in sorted(drx_map.values()):
        tr_all = drx_buckets[(code, "train")]
        dv_all = drx_buckets[(code, "dev")]
        if not dv_all:
            # DetectRL-X binary_general_open only has train/test; carve dev from train by group
            groups = sorted({r["group"] for r in tr_all})
            rng.shuffle(groups)
            dev_groups = set(groups[: max(150, int(len(groups) * 0.1))])
            dv_all = [r for r in tr_all if r["group"] in dev_groups]
            tr_all = [r for r in tr_all if r["group"] not in dev_groups]
        tr = balance_per_source(tr_all, args.train_per_lang, rng)
        dv = balance_per_source(dv_all, args.dev_per_lang, rng)
        ts = balance_per_source(drx_buckets[(code, "test")], args.test_per_lang, rng)
        print(f"  {code}: train={len(tr)}, dev={len(dv)}, test={len(ts)}")
        train_all.extend(tr)
        dev_all.extend(dv)
        test_all.extend(ts)

    # 2. 8 local languages (paired by group)
    print("Loading 8 local languages...")
    hu_by_group = {}
    for line in open("data/multilingual/human_8langs.jsonl", encoding="utf-8"):
        if line.strip():
            r = json.loads(line)
            hu_by_group[r["group"]] = r
    pairs_by_lang: dict[str, list[tuple[dict, dict]]] = defaultdict(list)
    for line in open("data/multilingual/ai_8langs.jsonl", encoding="utf-8"):
        if line.strip():
            a = json.loads(line)
            h = hu_by_group.get(a["group"])
            if h:
                pairs_by_lang[a["lang"]].append((h, a))
    for lang, pairs in sorted(pairs_by_lang.items()):
        rng.shuffle(pairs)
        n = len(pairs)
        n_dev = min(args.dev_per_lang // 2, max(45, int(n * 0.15)))
        n_test = min(args.test_per_lang // 2, max(60, int(n * 0.15)))
        dev_p = pairs[:n_dev]
        test_p = pairs[n_dev : n_dev + n_test]
        train_p = pairs[n_dev + n_test :]
        for bucket, plist in ((train_all, train_p), (dev_all, dev_p), (test_all, test_p)):
            for h, a in plist:
                bucket.append({"text": h["text"], "label": 0, "lang": lang, "source": h.get("source", lang), "group": h["group"]})
                bucket.append({"text": a["text"], "label": 1, "lang": lang, "source": a.get("source", lang), "group": a["group"]})
        print(f"  {lang}: train={len(train_p)*2}, dev={len(dev_p)*2}, test={len(test_p)*2}")

    # 3. English
    print("Loading en...")
    en_tr = balance_per_source(
        [{"lang": "en", **r} for r in json.load(open("data/en_commercial/train.json"))],
        args.train_per_lang,
        rng,
    )
    en_dv = balance_per_source(
        [{"lang": "en", **r} for r in json.load(open("data/en_commercial/dev.json"))],
        args.dev_per_lang,
        rng,
    )
    en_ts = balance_per_source(
        [{"lang": "en", **r} for r in json.load(open("data/en_commercial/test_with_label.json"))],
        args.test_per_lang,
        rng,
    )
    print(f"  en: train={len(en_tr)}, dev={len(en_dv)}, test={len(en_ts)}")
    train_all.extend(en_tr)
    dev_all.extend(en_dv)
    test_all.extend(en_ts)

    # 4. Chinese (with clean Q&A upsampled: mfa_qa, webqa, oasst_zh, fineweb2_zh_qa, wikipedia_zh_lead)
    print("Loading zh (with clean Q&A)...")
    qa_extra_path = Path("data/zh_commercial_qa_extra.json")
    qa_tr, qa_dv = [], []
    if qa_extra_path.exists():
        qa_rows = json.load(qa_extra_path.open(encoding="utf-8"))
        rng.shuffle(qa_rows)
        cut = int(len(qa_rows) * 0.9)
        qa_tr, qa_dv = qa_rows[:cut], qa_rows[cut:]

    def sample_zh_balanced(rows: list[dict], cap: int) -> list[dict]:
        qa_srcs = {"mfa_qa", "webqa", "oasst_zh", "fineweb2_zh_qa", "wikipedia_zh_lead"}
        h_qa = [r for r in rows if int(r["label"]) == 0 and r.get("source") in qa_srcs]
        h_oth = [r for r in rows if int(r["label"]) == 0 and r.get("source") not in qa_srcs]
        a_all = [r for r in rows if int(r["label"]) == 1]
        rng.shuffle(h_qa); rng.shuffle(h_oth); rng.shuffle(a_all)
        half = min(cap // 2, len(h_qa) + len(h_oth), len(a_all))
        n_qa = min(len(h_qa), int(half * 0.65))
        n_oth = half - n_qa
        out = h_qa[:n_qa] + h_oth[:n_oth] + a_all[:half]
        rng.shuffle(out)
        return out

    zh_tr_raw = [{"lang": "zh", **r} for r in json.load(open("data/zh_commercial4/train.json"))] + qa_tr
    zh_dv_raw = [{"lang": "zh", **r} for r in json.load(open("data/zh_commercial4/dev.json"))] + qa_dv
    zh_tr = sample_zh_balanced(zh_tr_raw, args.zh_train)
    zh_dv = sample_zh_balanced(zh_dv_raw, args.zh_dev)
    zh_ts = balance_per_source(
        [{"lang": "zh", **r} for r in json.load(open("data/commercial/detectrl_x/zh/test_with_label.json"))],
        args.test_per_lang,
        rng,
    )
    print(f"  zh: train={len(zh_tr)}, dev={len(zh_dv)}, test={len(zh_ts)}")
    train_all.extend(zh_tr)
    dev_all.extend(zh_dv)
    test_all.extend(zh_ts)

    rng.shuffle(train_all)
    rng.shuffle(dev_all)
    args.out_dir.mkdir(parents=True, exist_ok=True)
    (args.out_dir / "train.json").write_text(json.dumps(train_all, ensure_ascii=False), encoding="utf-8")
    (args.out_dir / "dev.json").write_text(json.dumps(dev_all, ensure_ascii=False), encoding="utf-8")
    (args.out_dir / "test.json").write_text(json.dumps(test_all, ensure_ascii=False), encoding="utf-8")
    print(f"Total: train={len(train_all)}, dev={len(dev_all)}, test={len(test_all)} -> {args.out_dir}")


if __name__ == "__main__":
    main()
