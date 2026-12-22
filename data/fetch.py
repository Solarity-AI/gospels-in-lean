#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com>
# SPDX-License-Identifier: LicenseRef-Solarity-AI-Use
"""Rebuild data/text/*.tsv and data/eusebian/canons.tsv from the published sources and compare with the pinned files.

  python3 data/fetch.py           # compare (needs the network)
  python3 data/fetch.py --write   # write the files, then run tools/pin.py --write
"""
import json
import re
import sys
import urllib.request
from pathlib import Path

DATA = Path(__file__).resolve().parent
BOOKS = [("matt", "Matt", 40), ("mark", "Mark", 41), ("luke", "Luke", 42), ("john", "John", 43)]
SBL = "https://raw.githubusercontent.com/Faithlife/SBLGNT/489e9591fcb25c7d13c953247376aec4e3b5f431/data/sblgnt/text"
EUS = "https://raw.githubusercontent.com/adamb924/eusebian-canons/ad27f9cbe78017cea7864b5eedf17a6b48260677/data"


def get(url: str) -> str:
    with urllib.request.urlopen(urllib.request.Request(url, headers={"User-Agent": "text-check/1.0"}), timeout=60) as r:
        return r.read().decode("utf-8")


def greek() -> str:
    """1 line per verse, as printed; the headings are left out."""
    out = []
    for book, name, _ in BOOKS:
        for line in get(f"{SBL}/{name}.txt").splitlines():
            m = re.fullmatch(rf"{name} (\d+:\d+)\t(.*)", line)
            if m:
                out.append(f"{book} {m[1]}\t{' '.join(m[2].split())}\n")
    return "".join(out)


def english(version: str) -> str:
    out = []
    for book, _, n in BOOKS:
        for c in json.loads(get(f"https://api.getbible.net/v2/{version}/{n}.json"))["chapters"]:
            out += [f"{book} {c['chapter']}:{v['verse']}\t{' '.join(v['text'].split())}\n" for v in c["verses"]]
    return "".join(out)


def canons() -> str:
    """1 line per row of the tables: canon, then the section in Matthew, Mark, Luke and John (- for none).
    Files 10 to 13 are the 4 lists of canon X, the sections found in 1 Gospel only."""
    place = {"Mt": 1, "Mk": 2, "Lk": 3, "Jn": 4}
    out = []
    for f in range(1, 14):
        head, *lines = get(f"{EUS}/canon-{f}.txt").split("\n")
        for line in filter(str.strip, lines):
            row = [str(min(f, 10)), "-", "-", "-", "-"]
            for gospel, section in zip(head.split(), line.split()):
                row[place[gospel]] = str(int(section))
            out.append("\t".join(row) + "\n")
    return "".join(out)


def main() -> int:
    bad = 0
    for path, make in ((DATA / "text/kjv.tsv", lambda: english("kjv")), (DATA / "text/sblgnt.tsv", greek),
                       (DATA / "text/web.tsv", lambda: english("web")), (DATA / "eusebian/canons.tsv", canons)):
        text = make()
        if "--write" in sys.argv:
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(text, encoding="utf-8")
        same = path.exists() and path.read_text(encoding="utf-8") == text
        bad += not same
        print("✅" if same else "❌", f"{path.name}: {text.count(chr(10))} lines", "match the source" if same else "differ")
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
