---
name: plan-scope
description: >-
  Use when a change is about to be planned and the questions are not answered yet - the user says
  "ready: scope", "scope this", "what do we need to decide", "zrób scoping", "co trzeba ustalić" -
  or when a plan-architecture plan is asked for without a scoping.md behind it. Writes
  `scoping.md` in a new plan folder: the problem, the requirements, what is decided, the repo
  facts and one compare-options table per open question.
---

# Plan scope

The first of three stages, before [[plan-architecture]] and its dispatch: the folder every
later file lands in, and the questions the user answers in chat before a plan is worth writing.
The answers come back as [[compare-options]] verdicts, and [[architecture-decisions]] records
only those.

## Output

`~/plans/<slug>/scoping.md`. The slug is `<repo>-<topic>`, one folder, never a path - so
`guestbook-roles`, not `roles` and not `plans/guestbook/roles`.

A machine may have its own skill saying where the plan folder lives, what writes and checks its
files and how a part is sent out; that skill is loaded before anything is written. Without one
the folder is `~/plans/<slug>/` and every file is written by hand, to the rules in these skills.

| Section | Holds |
|---|---|
| Title and one line | the change in one sentence |
| **Problem** | two or three sentences: what is wrong or missing, and for whom |
| **Requirements** | short bullets: what the change has to do, and what it must leave alone |
| **Decided** | what the user already answered in chat, one line each, with the day; an answer to a table is `<day>, <n><letter>: <the choice in words>` |
| **Findings** | a table of repo facts the plan will rely on - paths, names, versions - each one checked in the clone, never recalled |
| **Questions** | one `###` per open question, each a [[compare-options]] table and one recommendation with the condition that flips it |
| **Ready when** | one line: what the user has to answer before `ready: open the plan`, the recommended picks listed as `1A, 2B, …` |

Requirements and Decided are plain bullets: no IDs, no must/should grading, no status fields.
A section with nothing in it is left out.

## Requirements and Decided

A requirement is something the user said or the problem plainly implies - "English stays the
default", "vault data is never translated". It is what a question's criteria are measured
against, so a criterion row that tests one names it in its own words. A requirement the plan
would invent to look complete is not one.

Decided holds choices the user made before the file was written - "Switching is a per-browser
setting". A choice that is also a constraint goes under Requirements instead; nothing is
written twice.

## Findings

| Column | Holds |
|---|---|
| Fact | the path, name or version, as the plan will cite it |
| Where | the file or command that shows it |
| Checked | `✅`, or the day it was last true when the check is not possible from here |

A finding is something the plan stage would otherwise have to look up again, or get wrong: the
file a part edits, the command CI runs, the version a dependency is pinned at, the name a
container answers to. Not repo docs - those are linked.

## Questions

- One question per `###`, numbered as [[compare-options]] says, its title saying what is being
  chosen: `### 1. Who owns the folder`, not `### Storage`. A question that only exists after
  one option of another says so in its title: `### 3. How the text reaches the code (only with 2B)`.
- The table follows [[compare-options]] as it stands: options as columns, criteria as rows,
  the keep-current column when it is real, one recommendation and the single condition that
  flips it.
- A question the repo already answers is a finding, not a question. A question the user
  already answered in chat goes under Decided, so scoping.md holds no table the user has
  already closed.

## The reply

The reply repeats every question's table in chat, with its recommendation, because the user
answers from chat; then one line saying to answer by number and letter, then one line naming
the path of `scoping.md`.

## When the answer is obvious

A change with no open question - one way to do it, or a way the user already named - gets a
`scoping.md` without Questions, and a last line saying the plan stage can start:
`Nothing to answer - ready: open the plan`. No empty Questions section, no table with one
column.

## Anti-patterns

| Anti-pattern | Fix |
|---|---|
| A question whose options are one real choice and a strawman | it is obvious - Problem and Findings only |
| Questions answered in the file on the user's behalf | the answer comes from chat; the file holds the table |
