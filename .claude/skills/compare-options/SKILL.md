---
name: compare-options
description: Use when the user asks to compare two or more solutions, tools, PRs or approaches ("compare X with Y", "which is better", "porównaj", "co lepsze", "zestaw opcje") or what each costs and buys ("is it worth it", "effort vs benefit", "czy warto", "ile roboty"). One numbered table with ✅ ❌ ⚠️ ⭐ cells and a verdict, what plan-scope asks and plan-architecture builds from. Weighted scoring is criteria-tables. Not for a single-option review.
---

# Compare options

One markdown table, verdict below. The reader should be able to pick from the table alone; the
prose only explains the non-obvious cells. Two shapes: the criteria table by default, the
effort-vs-benefit table when the question is what each option costs and what it buys.

## Shape: criteria

| | A · short name | **➜ B · short name** | … |
|---|:-:|:-:|:-:|
| Binary criterion | ✅ | ❌ | ⚠️ qualifier |
| … | | | |
| Effort now | ⭐ | ⭐⭐⭐ | |
| Ongoing friction | ⭐ | ⭐⭐⭐⭐ | |
| Overall fit **now** | ⭐⭐⭐⭐⭐ | ⭐⭐ | |
| Overall fit **long term** | ⭐⭐⭐ | ⭐⭐⭐⭐⭐ | |

## Shape: effort vs benefit

| | | Effort | Benefit |
|:-:|---|---|---|
| ➜ | A · short name | ⭐ ~1 h, one script | ⭐⭐⭐⭐ CI catches X |
| | B · short name | ⭐⭐⭐⭐ new service | ⭐⭐ saves a click |

- **Options are rows**, two rated columns only; a third means it is a criteria table.
- **Effort**: stars (more = more work) plus the size in concrete terms - hours, files, new
  dependencies, what has to be learned or maintained.
- **Benefit**: stars (more = better) plus what changes for the user, 2-5 words - not a feature
  name.
- **Rows ordered best ratio first**, so the top row is the cheapest win.
- Fits options that are not mutually exclusive (pick several) as well as alternatives; the
  recommendation says which rows to do and where the cut-off falls.

## Rules

- **Cells are verdicts, not essays.** `✅` / `❌` / `⚠️` plus at most a 2-4 word qualifier
  (`✅ per port`, `❌ new client`). Details go under the table, one short paragraph per option
  that needs one.
- **Icons are the self-coloured emoji `✅ ❌ ⚠️ ⭐`** (success / failure / warning / rating).
- **Stars are comparative, not absolute.** For cost rows (effort, friction) more stars = worse;
  for fit/quality rows more stars = better. Label the row so the direction is obvious.
- **Criteria come from the user's situation, not the vendor's feature list.** Include what
  stays unchanged, what breaks for other people/devices, who is depended on, and reversibility.
- **Include the "do nothing / keep current" column** when it is a real option.
- **Measure before rating.** If a cell can be checked (a port answers, a config parses), check
  it and say so; if an earlier claim turns out wrong, correct it above the table first.
- **Separate now vs long term** when they disagree - that is usually the real decision.
- **End with one recommendation** and the single condition under which it flips.
- **The recommended option is marked in the table with `➜`** (U+279C, not an emoji arrow), so
  the pick shows without reading the prose: in the picked column's heading of a criteria table,
  `**➜ B · name**`, and in a first column of its own beside each picked row of an
  effort-vs-benefit table.
- Ratings max 5 ⭐; 3-8 criteria rows and 2-6 option columns, or 2-8 effort-vs-benefit rows.
  Wider than that -> split or drop.
- **Every table is numbered**, a lone one too, in reading order, the number in the heading
  above each (`### 1. <What is chosen>`); the options keep their letters, so one answer is the
  number and the letter, `1A`. The recommendation under a table names the letter alone.
- **Several tables end with one line of picks**, `**➜ Picks: 1B, 2A, 3A+C**`, below the last
  one, so agreeing with every recommendation is one copied line.
