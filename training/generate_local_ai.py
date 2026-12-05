"""Generate commercially-licensed multilingual AI texts locally on MPS.

Uses open-weight Apache-2.0 / MIT models only (e.g. Qwen/Qwen2.5-7B-Instruct
or Qwen/Qwen2.5-1.5B-Instruct; NEVER 3B or 72B which have custom Qwen licences).

Reads human texts from --human-jsonl (with {text, lang, group, title}),
prompts the model to write an original passage in the same language and on
a similar topic/opening, and writes JSONL with {text, label=1, lang, group, source}.
"""

from __future__ import annotations

import argparse
import json
import re
import time
from collections import defaultdict
from pathlib import Path

import torch
from transformers import AutoModelForCausalLM, AutoTokenizer

LANG_NAMES = {
    "ja": "Japanese (日本語)",
    "ko": "Korean (한국어)",
    "th": "Thai (ภาษาไทย)",
    "id": "Indonesian (Bahasa Indonesia)",
    "ms": "Malay (Bahasa Melayu)",
    "it": "Italian (Italiano)",
    "bg": "Bulgarian (Български)",
    "ur": "Urdu (اردو)",
    "fr": "French (Français)",
    "de": "German (Deutsch)",
    "es": "Spanish (Español)",
    "pt": "Portuguese (Português)",
    "ru": "Russian (Русский)",
    "ar": "Arabic (العربية)",
}


def strip_markdown(text: str) -> str:
    text = re.sub(r"```.*?```", " ", text, flags=re.S)
    text = re.sub(r"`([^`]*)`", r"\1", text)
    text = re.sub(r"(\*\*|__)(.+?)\1", r"\2", text)
    text = re.sub(r"^\s{0,3}#{1,6}\s*", "", text, flags=re.M)
    text = re.sub(r"^\s*[-*+]\s+", "", text, flags=re.M)
    return re.sub(r"\n{3,}", "\n\n", text).strip()


def make_prompt(row: dict) -> str:
    lang_name = LANG_NAMES.get(row["lang"], row["lang"])
    title = (row.get("title") or "").strip()
    snippet = " ".join(row["text"].split())[:140]
    topic_hint = f"Topic: {title}" if title else f"Context/opening theme: {snippet}"
    return (
        f"Write an original, natural-sounding informative passage in {lang_name} "
        f"related to the following topic or theme.\n"
        f"{topic_hint}\n\n"
        f"Requirements:\n"
        f"- Write strictly in {lang_name}.\n"
        f"- Length: roughly 200 to 450 words (or 250 to 600 characters for CJK/Thai).\n"
        f"- Write plain prose paragraphs only. No title, no bullet points, no markdown, "
        f"no meta-commentary."
    )


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--human-jsonl", type=Path, required=True)
    ap.add_argument("--out", type=Path, required=True)
    ap.add_argument("--model", default="Qwen/Qwen2.5-7B-Instruct")
    ap.add_argument("--per-lang", type=int, default=650)
    ap.add_argument("--batch-size", type=int, default=4)
    ap.add_argument("--max-new-tokens", type=int, default=480)
    ap.add_argument("--langs", nargs="+", default=None)
    ap.add_argument("--resume", action="store_true", default=True)
    args = ap.parse_args()

    allowed = {"Qwen/Qwen2.5-0.5B-Instruct", "Qwen/Qwen2.5-1.5B-Instruct", "Qwen/Qwen2.5-7B-Instruct"}
    if args.model.startswith("Qwen/Qwen2.5-") and args.model not in allowed:
        raise ValueError(f"Model {args.model} is not in Apache-2.0 allowlist: {allowed}")

    done_groups: set[str] = set()
    if args.resume and args.out.exists():
        for line in args.out.open(encoding="utf-8"):
            if line.strip():
                done_groups.add(json.loads(line)["group"])
        print(f"Resuming: {len(done_groups)} groups already generated")

    by_lang: dict[str, list[dict]] = defaultdict(list)
    for line in args.human_jsonl.open(encoding="utf-8"):
        if not line.strip():
            continue
        row = json.loads(line)
        if args.langs and row["lang"] not in args.langs:
            continue
        if len(by_lang[row["lang"]]) < args.per_lang:
            by_lang[row["lang"]].append(row)

    todo: list[dict] = []
    for lang in sorted(by_lang):
        for row in by_lang[lang]:
            if row["group"] not in done_groups:
                todo.append(row)
    print(f"Total prompts to generate: {len(todo)}")
    if not todo:
        return

    device = "mps" if torch.backends.mps.is_available() else "cpu"
    dtype = torch.float16 if device == "mps" else torch.float32
    print(f"Loading {args.model} on {device} ({dtype})...")
    tok = AutoTokenizer.from_pretrained(args.model, padding_side="left")
    if tok.pad_token is None:
        tok.pad_token = tok.eos_token
    model = AutoModelForCausalLM.from_pretrained(
        args.model, torch_dtype=dtype
    ).to(device).eval()

    args.out.parent.mkdir(parents=True, exist_ok=True)
    mode = "a" if args.resume and args.out.exists() else "w"
    t0 = time.time()
    written = 0
    with args.out.open(mode, encoding="utf-8") as out_f:
        for i in range(0, len(todo), args.batch_size):
            batch = todo[i : i + args.batch_size]
            prompts = [
                tok.apply_chat_template(
                    [{"role": "user", "content": make_prompt(r)}],
                    tokenize=False,
                    add_generation_prompt=True,
                )
                for r in batch
            ]
            enc = tok(prompts, return_tensors="pt", padding=True).to(device)
            prompt_len = enc.input_ids.shape[1]
            with torch.no_grad():
                gen = model.generate(
                    **enc,
                    max_new_tokens=args.max_new_tokens,
                    do_sample=True,
                    temperature=0.8,
                    top_p=0.92,
                    pad_token_id=tok.pad_token_id,
                )
            for row, seq in zip(batch, gen):
                text = tok.decode(seq[prompt_len:], skip_special_tokens=True)
                text = strip_markdown(text)
                if len(text) < 120:
                    continue
                out_f.write(
                    json.dumps(
                        {
                            "text": text,
                            "label": 1,
                            "lang": row["lang"],
                            "group": row["group"],
                            "source": args.model,
                        },
                        ensure_ascii=False,
                    )
                    + "\n"
                )
                written += 1
            out_f.flush()
            if (i // args.batch_size + 1) % 5 == 0 or i + args.batch_size >= len(todo):
                elapsed = time.time() - t0
                rate = written / max(elapsed, 1e-6)
                print(
                    f"[{i + len(batch)}/{len(todo)}] written={written}, "
                    f"{rate:.2f} docs/s, elapsed={elapsed/60:.1f}m"
                )


if __name__ == "__main__":
    main()
