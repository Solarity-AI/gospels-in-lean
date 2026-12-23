<p align="center"><a href="https://solarityai.com"><img src="docs/assets/solarity-ai-logo.png" alt="Solarity AI" height="44"></a></p>

# Gospels in Lean

**Live demo:** https://solarity-ai.github.io/gospels-in-lean/

The 4 Gospels in Greek and in 2 English translations, pinned unchanged, with facts that Lean 4 (a proof language in which a machine checks every step) proves about the date of Easter, the old tables of parallel passages and the generations of Matthew 1. Beside them, 42 cited readings from Orthodox, Catholic and Protestant sources on 7 topics.

> ⚠ **Draft, not yet checked by scholars.** Readings are paraphrases of their sources, shown with no verdict.

## Start

```sh
git clone https://github.com/Solarity-AI/gospels-in-lean && cd gospels-in-lean && bash start.sh
```

It builds the proofs and runs every check. `bash start.sh --serve` also shows the site at http://localhost:8000. You need git, Python 3.9 or newer, and Lean ([elan](https://github.com/leanprover/elan); `start.sh` prints the install line when it is missing).

## The 3 headline proofs

1. **Easter.** By both church rules Easter is a Sunday from 22 March to 25 April, in every year. The Western rule counts in the Gregorian calendar and the Eastern rule in the Julian one. [Easter.lean](GospelsLean/Easter.lean)

2. **Parallel passages.** Eusebius of Caesarea cut the 4 Gospels into 1,162 sections and sorted them into 10 tables. Every section is in a table, and in 1 table only; the 2 gaps and 2 doubles of the pinned copy are named. [Eusebian.lean](GospelsLean/Eusebian.lean)

3. **3 times 14.** Lean reads the names of Matthew 1:2-16 from the Greek letters: 41 people, each son the next father down to Joseph. They make the 3 groups of 14 of verse 17 in exactly 2 ways, with David in 2 groups or with Jechoniah. [Genealogy.lean](GospelsLean/Genealogy.lean)

## What is proven, and what is not

<!-- claims:start -->
| Claim | Theorem | File | State |
| --- | --- | --- | --- |
| Easter always falls on a Sunday from 22 March to 25 April: by the Western rule in the Gregorian calendar, by the Eastern rule in the Julian calendar, in every year | `easter_range` | [GospelsLean/Easter.lean](GospelsLean/Easter.lean) | proven |
| The 10 tables of Eusebius name every section of the 4 Gospels (355, 233, 342 and 232) and no others, except Matthew 25 and John 17, which the pinned copy leaves out | `sections_covered` | [GospelsLean/Eusebian.lean](GospelsLean/Eusebian.lean) | proven |
| No section stands in 2 different tables, with 2 exceptions in the pinned copy: Matthew 24 and John 98 | `one_table_each` | [GospelsLean/Eusebian.lean](GospelsLean/Eusebian.lean) | proven |
| Matthew 1:2-16 names 41 people, and they make 3 groups of 14 in exactly 2 ways: David stands in 2 groups, or Jechoniah does | `three_times_fourteen` | [GospelsLean/Genealogy.lean](GospelsLean/Genealogy.lean) | proven |

| Claim | Why | State |
| --- | --- | --- |
| Which tradition reads the text rightly | Readings are shown side by side, with no verdict | not proven |
| Which of the 2 ways to count 3 times 14 Matthew meant | Lean finds both from the names; the text does not say | not proven |
| That the line of names is history | Lean checks the names and the counting, not the past | not proven |
| That the 2 Easter rules follow the moon in the sky | Both use calculated tables; the real full moon can differ by days | not proven |
| That the pinned tables match every manuscript of Eusebius | Lean checks 1 public-domain copy. A 2nd copy differs in 2 places: it has Matthew 25 with Luke 46 where this one has Matthew 24, and 1 more row with John 17 | not proven |
| That the 2 sections of a row tell the same story | That is the judgment of Eusebius; Lean checks that the tables are complete | not proven |
| That a paraphrase matches its source | Lean cannot read the source; each reading links to it and waits for a 2nd reader | not proven |
| Which verses belong to the oldest text | The Greek edition leaves out 23 verses that the 1611 English has; the site names them and takes no side | not proven |

All 16 claims with their proofs: [docs/what-is-proven.md](docs/what-is-proven.md).
<!-- claims:end -->

## The readings

7 topics: the law, the Sabbath, divorce, wealth, enemies, the kingdom and judgment. Each topic holds readings from Orthodox, Catholic and Protestant sources, in our own words, with a link to the source. Where 2 readings seem to disagree, the site shows an "apparent tension" and picks no side.

`lake exe scripture text sblgnt` prints the Greek as Lean holds it.

## What is inside

| Part | Where |
| --- | --- |
| The pinned texts and tables, their hashes and licenses | [data/SOURCES.md](data/SOURCES.md) |
| The readings | [data/readings](data/readings) |
| The proofs | [GospelsLean](GospelsLean) |
| The checks CI runs | [tools/ci.sh](tools/ci.sh) |
| The site | [docs](docs), served by GitHub Pages |

The shared parts come from [scripture-in-lean-template](https://github.com/Solarity-AI/scripture-in-lean-template).

## License

Free to download and use, personally or inside your organization, under the [Solarity AI Use License](LICENSE). Selling, redistributing or publishing modified versions needs written permission from Solarity AI LLC.

The pinned texts keep their own terms, listed in [data/SOURCES.md](data/SOURCES.md).

---
Made by [Solarity AI](https://solarityai.com) · Always Better.
© 2026 Solarity AI LLC. Solarity AI™ and the Solarity AI logo are trademarks of Solarity AI LLC. Free to use under the [Solarity AI Use License](LICENSE); see [TRADEMARKS.md](TRADEMARKS.md).
