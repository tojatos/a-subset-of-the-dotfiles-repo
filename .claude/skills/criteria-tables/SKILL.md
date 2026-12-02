---
name: criteria-tables
description: Use when the user asks to list, weight or score the criteria, features or requirements for choosing something ("what should I look at when choosing X", "jakie kryteria", "wymagania", "parametry wyboru"), to build an evaluation checklist or scorecard ("scoring", "oceń opcje", "punktuj"), or to score options against such a list. A weighted criteria table with a score, extending compare-options. Not for a side-by-side comparison without weights.
---

# Criteria tables

## Criterion types (never mixed)

- **Yes/No:** the cell is ✅ or ❌ only. No ⚠️, no partial credit, no caveats. If an answer needs a caveat, split the criterion.
- **Measured:** a raw number with its unit from public data (`€12`, `4 GB`, `∞`). Never converted to stars.
- **Rated:** ⭐ 1–5 from public information only (reputation, independent tests, reviews, documentation, community reports), on the compare-options scale.

## Rules

1. One criterion = one fact. No "X and Y" or "X or Y" criteria that could get a different answer for each part.
2. Every criterion has a "Why I care": one line in the user's voice, tied to what they've said about their situation. If their reason isn't known, write the most plausible one; the user will correct it.
3. Must-haves are Yes/No criteria with no weight. Any ❌ eliminates an option: it gets no column, just one line below the table naming the must-have it fails.
4. No trials. Use only available data and never suggest trials or experiments to fill a cell. Look up current data rather than relying on memory, since prices and features change.
5. Unknown is `?`, never a guessed ❌. List `?` cells under "Couldn't verify" after the table.

## Scoring

Notation: w = weight 1–5 (importance), b ∈ {0, 1} for ❌/✅, s ∈ {1, …, 5} stars, x = measured value, c(t) = min(1, max(0, t)).

Every criterion except must-haves gets a weight w and a **shape** that sets its direction and where zero lies. Every score function f spans exactly 1 (max f − min f = 1), so a criterion's impact is exactly w whatever its type or shape.

| Shape | Use when | Yes/No | Rated | Measured | Range |
|---|---|---|---|---|---|
| **Gain** | More is a plus; lacking it is neutral | f = b | f = (s − 1)/4 | f = g(x) | [0, 1] |
| **Loss** | More is a minus (cost, risk) | f = −b | f = −(s − 1)/4 | f = −g(x) | [−1, 0] |
| **Shortfall** | Expected baseline: meeting it is neutral, missing it hurts | f = b − 1 | f = (s − 5)/4 | f = g(x) − 1 | [−1, 0] |
| **Bipolar** | Good helps, bad hurts, middle is neutral | f = b − ½ | f = (s − 3)/4 | f = g(x) − ½ | [−½, ½] |

g(x) maps a measured value to [0, 1], increasing in x. x₀ scores 0, x₁ scores 1, ∞ scores 1:

- Linear: g = c((x − x₀) / (x₁ − x₀))
- Logarithmic, for diminishing returns over a wide range: g = c(ln((1 + x)/(1 + x₀)) / ln((1 + x₁)/(1 + x₀)))
- Saturating, for fast early gains with no hard cap: g = 1 − e^(−x/τ)

Choose the shape for what the criterion means, not by its type: costs are Loss, hygiene factors are Shortfall, nice-to-haves are Gain, things that can be clearly good or bad are Bipolar.

**Total: S = 100 · Σ wᵢfᵢ / Σ wᵢ.** Because every span is 1, S_max − S_min = 100 for any list: differences between options are points out of 100, and S = 0 means pluses and minuses balance. State the list's [S_min, S_max] alongside the criteria.

**Unknowns:** for `?` cells, compute S⁻ with fᵢ = min fᵢ and S⁺ with fᵢ = max fᵢ, and show `S⁻ … S⁺`.

Propose weights and shapes from what the user has said; the user adjusts them. In the verdict, name the high-weight criteria that drive the score difference, and say when a lead rests on low-weight criteria or on `?` cells.

## Listing criteria

One table per type, in this order: Must-haves, Yes/No, Measured, Rated. Within a type, group by category if there are many. Bold criterion names. Columns:

- Must-haves: Criterion | Why I care | Counts as ✅ when
- Yes/No: Criterion | Why I care | Counts as ✅ when | w | Shape
- Measured: Criterion | Why I care | How it's measured | w | Shape, x₀ → x₁, g
- Rated: Criterion | Why I care | What the stars reflect | w | Shape

The Measured Shape cell carries everything a score needs, e.g. `Loss, €0 → €30, linear` or `Gain, 1 GB → 64 GB, log`; a saturating g names τ instead of x₁.

## Comparing options

Follow compare-options (framing, table numbering, `➜` on the pick, verdict with the condition that flips it) with these overrides:

- Options are columns, at most 4. Apply the must-haves first; if more than 4 remain, ask which to keep or split into several tables.
- Yes/No cells are ✅ or ❌ only; `⚠️` never appears.
- "Measure before rating" means checking what public data, docs and local config answer; it never means a trial of the product.
- Rows go Yes/No, then Measured, then Rated, then a bold **Score** row with S (or `S⁻ … S⁺`) for each option.
- Omit "Why I care" and weights unless asked.
- End with "Couldn't verify" and the date the data was gathered.
