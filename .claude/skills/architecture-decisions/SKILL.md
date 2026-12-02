---
name: architecture-decisions
description: Use when the user asks to write down, capture, record or document architecture decisions, design choices, tech stack picks or "why I did X", including from a converged conversation or after a change of mind. A numbered list of decisions, each with a rationale and a table of what was rejected - the record plan-architecture writes when a plan opens. Not for multi-team ADRs, RFCs seeking review, runbooks or tutorials.
---

# Architecture decisions

A record for one person re-reading it in a year. Each entry answers two questions and no others:
what was chosen, and what was rejected instead.

## What goes in

- **Only decisions the user actually made** - the rule that breaks first. In a long conversation
  the assistant proposes much that the user adopts, ignores, or never answers; silence is not
  agreement. Before writing an entry, find the message where the user chose it. Everything else
  is Still open, or nothing.
- **Scope the user ruled out stays out**, even when it resurfaces later in passing.
- **A decision from a scoping.md table names the question it closes** by number and letter, in
  one line (`closes 2B`), so a reader can walk from the decision back to its table.

## Structure

Numbered decisions, then Still open, then an optional Out of scope. Nothing else - no problem
statement, requirements, solution overview, rollout, limitations or changelog; those belong to a
design doc, a different artifact. A decision's consequences go in its own paragraph, where the
reader will see them.

```
## <n>. <Imperative title>

<Two or three sentences: why this, and the constraint that drove it.>

<Comparison table, when alternatives were weighed.>
```

- **Titles state the choice, not the deliberation** - `Immich owns the folder`, not `Choosing a
  folder owner`. The titles alone should reconstruct the system.
- **The paragraph carries the reasoning and the cost being accepted.** Runs long -> it is two
  decisions.
- **Refer to decisions by bare number**, no "see" or "as mentioned in" - `The cost of 3 is that
  the tree can't be rearranged`. Renumbering on revision is fine; the document is read whole.

## The table

Shape and icons follow the `compare-options` skill, tightened to fit a decision entry: the chosen
option first, marked `(chosen)`; 2-4 columns, 3-5 rows, binary rows before rated ones. Skip the
table when there was only ever one option. Every row must apply to every column - a row that fits
one option belongs in the paragraph. Don't restate the table in prose: the table shows what
differs, the paragraph says why that mattered here.

> ## 3. Immich owns the folder
>
> Immich's storage template writes uploads as dated plain files with sidecars beside them. This
> buys iOS ingest for free, since the mobile app can only upload into Immich-owned storage.
>
> | | Immich owns (chosen) | digiKam owns, Immich external |
> |---|---|---|
> | **iOS app uploads directly** | ✅ | ❌ third-party uploader |
> | **Files land as plain dated files** | ✅ | ✅ |
> | **Reorganise or delete from the filesystem** | ❌ | ✅ |
> | **Moving parts** | ⭐⭐⭐⭐⭐ | ⭐⭐⭐ |

## Still open

One or two lines per genuinely unsettled question - things the user considered and didn't
resolve. Don't resolve them on their behalf to make the document look finished. A question that
reappears across revisions gets promoted to a decision: taken, or deferred with a reason.

## Revising

Rewrite affected decisions in place, never append. This states the current design, not the
history of reaching it - one settled moves out of Still open, one reopened moves back. Hand the
revision back with a plain statement of what changed and why, so the user can check it against
their own memory.
