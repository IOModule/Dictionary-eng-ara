#!/usr/bin/env python3
"""Offline English-to-Arabic dictionary lookup.

This script reads the local `engAraDictionary.sql` file and provides a simple
CLI for translating words or short phrases without internet access.
"""

from __future__ import annotations

import argparse
import re
import sys
import unicodedata
from functools import lru_cache
from pathlib import Path
from typing import Iterable


DICTIONARY_FILE = Path(__file__).with_name("engAraDictionary.sql")
ENTRY_RE = re.compile(r"^\((\d+),\s*'(.*)',\s*'(.*)'\),?$")
TOKEN_RE = re.compile(r"[A-Za-z0-9][A-Za-z0-9'\-]*|[^A-Za-z0-9'\-]+")


def normalize(text: str) -> str:
    text = unicodedata.normalize("NFKC", text).strip()
    text = re.sub(r"\s+", " ", text)
    return text.lower()


def unescape_sql_string(value: str) -> str:
    return value.replace("''", "'")


@lru_cache(maxsize=1)
def load_dictionary() -> dict[str, str]:
    if not DICTIONARY_FILE.exists():
        raise FileNotFoundError(f"Dictionary file not found: {DICTIONARY_FILE}")

    dictionary: dict[str, str] = {}
    with DICTIONARY_FILE.open("r", encoding="utf-8", errors="ignore") as handle:
        for line in handle:
            match = ENTRY_RE.match(line.rstrip("\n"))
            if not match:
                continue
            english = unescape_sql_string(match.group(2))
            arabic = unescape_sql_string(match.group(3))
            dictionary[normalize(english)] = arabic
    return dictionary


def translate_term(term: str) -> str | None:
    dictionary = load_dictionary()
    return dictionary.get(normalize(term))


def translate_text(text: str) -> str:
    exact = translate_term(text)
    if exact:
        return exact

    parts: list[str] = []
    for token in TOKEN_RE.findall(text):
        if TOKEN_RE.fullmatch(token) and re.search(r"[A-Za-z0-9]", token):
            parts.append(translate_term(token) or token)
        else:
            parts.append(token)
    return "".join(parts)


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(
        prog="mean",
        description="Offline English-to-Arabic dictionary lookup.",
    )
    parser.add_argument("text", nargs="+", help="English word or phrase to translate")
    return parser


def main(argv: Iterable[str] | None = None) -> int:
    parser = build_parser()
    args = parser.parse_args(argv)
    text = " ".join(args.text)
    result = translate_text(text)
    print(result)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
