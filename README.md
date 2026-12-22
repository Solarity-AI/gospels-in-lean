<p align="center"><a href="https://solarityai.com"><img src="docs/assets/solarity-ai-logo.png" alt="Solarity AI" height="44"></a></p>

# Gospels in Lean

**Live site: https://solarity-ai.github.io/gospels-in-lean/**

The 4 Gospels in Greek and in 2 English translations, pinned unchanged, beside 42 cited readings from Orthodox, Catholic and Protestant sources on 7 topics.

> ⚠ **Draft, not yet checked by scholars.** Readings are paraphrases of their sources, shown with no verdict.

## Start

```sh
git clone https://github.com/Solarity-AI/gospels-in-lean && cd gospels-in-lean && bash start.sh
```

It builds the proofs and runs every check. `bash start.sh --serve` also shows the site at http://localhost:8000. You need git, Python 3.9 or newer, and Lean ([elan](https://github.com/leanprover/elan); `start.sh` prints the install line when it is missing).

## What is proven, and what is not

<!-- claims:start -->
| Claim | Theorem | File |
| --- | --- | --- |
| The King James text has 3,779 verses in the 4 Gospels | `canon_verses` | [GospelsLean/generated/Texts.lean](GospelsLean/generated/Texts.lean) |
| The Greek text has the same chapters and verse numbers, with the 23 verses it leaves out named | `textSblgnt_matches` | [GospelsLean/generated/Texts.lean](GospelsLean/generated/Texts.lean) |
| The World English Bible has the same chapters and verse numbers, with the 1 verse it leaves out named | `textWeb_matches` | [GospelsLean/generated/Texts.lean](GospelsLean/generated/Texts.lean) |
| Every verse a reading cites exists, every reading's rules can be followed together, and all 3 traditions are present in each of the 7 topics | `topics_ok` | [GospelsLean/generated/Topics.lean](GospelsLean/generated/Topics.lean) |
| The repo holds 42 readings | `reading_count` | [GospelsLean/generated/Topics.lean](GospelsLean/generated/Topics.lean) |

| Not proven | Why |
| --- | --- |
| Which tradition reads the text rightly | Readings are shown side by side, with no verdict |
| That a paraphrase matches its source | Lean cannot read the source; each reading links to it and waits for a 2nd reader |

All 5 claims with their proofs: [docs/what-is-proven.md](docs/what-is-proven.md).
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
