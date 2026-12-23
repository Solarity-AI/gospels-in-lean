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

2. **Parallel passages.** Eusebius of Caesarea sorted the numbered sections of the 4 Gospels into 10 tables. The pinned copy counts 1,162 sections, and each stands in exactly 1 table, apart from 2 gaps and 2 doubles, which are named. [Eusebian.lean](GospelsLean/Eusebian.lean)

3. **3 times 14.** Lean reads the line from Abraham to Jesus in Matthew 1:2-16 from the Greek letters: 41 people, each time the 1st son named being the next father, down to Joseph. 3 groups of 14 neighbours that leave nobody out, as verse 17 counts them, fit this line in exactly 2 ways: with David in 2 groups, or with Jechoniah. [Genealogy.lean](GospelsLean/Genealogy.lean)

## What is proven, and what is not

<!-- claims:start -->
| Claim | Theorem | File | State |
| --- | --- | --- | --- |
| Easter always falls on a Sunday from 22 March to 25 April: by the Western rule in the Gregorian calendar, by the Eastern rule in the Julian calendar, in every year | `easter_range` | [GospelsLean/Easter.lean](GospelsLean/Easter.lean) | proven |
| In the pinned copy, the 10 tables of Eusebius name every section it counts in the 4 Gospels (355, 233, 342 and 232) except Matthew 25 and John 17, and no others | `sections_covered` | [GospelsLean/Eusebian.lean](GospelsLean/Eusebian.lean) | proven |
| In the pinned copy, no section stands in 2 different tables, with 2 exceptions: Matthew 24 and John 98 | `one_table_each` | [GospelsLean/Eusebian.lean](GospelsLean/Eusebian.lean) | proven |
| The line from Abraham to Jesus in Matthew 1:2-16 has 41 people, and 3 groups of 14 neighbours that leave nobody out fit it in exactly 2 ways: David stands in 2 groups, or Jechoniah does | `three_times_fourteen` | [GospelsLean/Genealogy.lean](GospelsLean/Genealogy.lean) | proven |

| Claim | Why | State |
| --- | --- | --- |
| Which tradition reads the text rightly | Readings are shown side by side, with no verdict | not proven |
| Which way to count 3 times 14 Matthew meant | Lean finds 2 ways from the line of names; the text does not say. Others count differently: Chrysostom, in Homily 4 on Matthew, takes the time of the exile as a generation | not proven |
| That the line of names is history | Lean checks the names and the counting, not the past | not proven |
| That the 2 Easter rules follow the moon in the sky | Both use calculated tables; the real full moon can differ by days | not proven |
| That every church kept Easter on the dates of these 2 rules | Lean checks the rules, not the history. Protestant states in Germany, for example, kept Easter 1 week before the Western date in 1724 and 1744 | not proven |
| That the pinned tables match every manuscript of Eusebius | Lean checks 1 public-domain copy, made from the Nestle-Aland edition, which its compiler calls a later revision of the system of Eusebius. His newer copy differs in 2 places: it has Matthew 25 with Luke 46 where this one has Matthew 24, and 1 more row with John 17. John 98 stands in 2 tables in both | not proven |
| That the sections of a row tell the same story | That is the judgment of Eusebius; Lean checks the section numbers, not the stories | not proven |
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
