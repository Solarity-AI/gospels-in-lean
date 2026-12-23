<!-- SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com> -->
<!-- SPDX-License-Identifier: LicenseRef-Solarity-AI-Use -->
# Sources

Every file is pinned: `tools/ci.d/pins.sh` compares its SHA-256 hash with this page, and `tools/pin.py` compares the texts with `data/SHA256SUMS` too. `python3 data/fetch.py` downloads every source again and compares it with the pinned files.

| File | Text | Taken from | License | SHA-256 |
| --- | --- | --- | --- | --- |
| data/text/kjv.tsv | King James Version, English, 3,779 verses | [getBible](https://api.getbible.net/v2/kjv.json) | Public domain in the United States; in the United Kingdom the Crown's letters patent apply | d81b11418c0e4f5f2f827ec8061be466ecaa8157895f10b3b97cdc98b9216807 |
| data/text/sblgnt.tsv | SBL Greek New Testament, Greek, 3,756 verses | [Faithlife/SBLGNT](https://github.com/Faithlife/SBLGNT/tree/489e9591fcb25c7d13c953247376aec4e3b5f431), commit 489e959 | [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Copyright 2010 Society of Biblical Literature and Logos Bible Software | 9ab7259b4eaaac6708f736bd2342f43273424d80bf6db2f5de485867fa49b17e |
| data/text/web.tsv | World English Bible, English, 3,778 verses | [getBible](https://api.getbible.net/v2/web.json) | Public domain | d0a38386fdde529a1ed3bcb4ce212a7d7dffb033d1dc7408855e8b4575ef86ba |
| data/eusebian/canons.tsv | The 10 tables of Eusebius, 650 rows | [adamb924/eusebian-canons](https://github.com/adamb924/eusebian-canons/tree/ad27f9cbe78017cea7864b5eedf17a6b48260677), a copy of [Kevin P. Edgecomb's page](https://www.tertullian.org/fathers/eusebius_canon_tables_01.htm) | Public domain, as both say | 6e250179e7d12d87fcd224dd039fc069fb89ac4f167167625ebe1d557bd1af07 |

What was changed:

- Texts: each verse is 1 line, `<book> <chapter>:<verse>`, a tab, then the verse. A run of spaces and line breaks became 1 space. The marks of the Greek edition (such as ⸀) are kept.

- Tables: each row is 1 line, the table and then the section in Matthew, Mark, Luke and John, `-` for none.

The named exceptions of the tables:

- Matthew 25 and John 17 are in no table of the pinned copy, and Matthew 24 is in 2. These are slips of the copy: the list of sections on the same page has Matthew 25 in table 5, Matthew 24 in table 10 only and John 17 in table 1, and so does the compiler's [newer copy](https://www.bombaxo.com/eusebian-tables/) of 651 rows.
- John 98 is in tables 1 and 4. This is no slip: the list of sections gives it both tables, and so does the newer copy.
- The compiler [writes](https://www.bombaxo.com/eusebian-canon-tables-with-citations/) that his tables follow the Nestle-Aland edition, and that this is a later revision of what Eusebius made. Other copies count other numbers of sections.

Easter outside the 2 rules: the Protestant states in Germany and the churches of Sweden took the full moon from astronomical tables for a time, so some of their dates differ from the Western rule. The years are listed in [Date of Easter](https://en.wikipedia.org/wiki/Date_of_Easter#Protestant_astronomical_Easter), Wikipedia.

Verses that an edition leaves out are named in `data/repo.json` and on the site: 23 in the Greek text (such as John 7:53 to 8:11), 1 in the World English Bible.

Readings are our own paraphrases; each names its source and links to it in `data/readings/`.
