---
name: plan-architecture
description: >-
  Use when the scoping questions are answered and the user wants the plan as files to iterate on
  and dispatch from - "ready: open the plan", "ready: compile part N", "ready: dispatch", "show me
  the architecture", "make a plan", "pokaż architekturę planu", "zaplanuj". Writes `decisions.md`,
  `plan.yaml` - the goal and two stories - and one YAML part per part into the plan folder, then
  sends out the parts whose dependencies have landed.
---

# Plan architecture

The plan and dispatch stages, after [[plan-scope]] left `scoping.md` and the user answered its
tables in chat. The folder is the file every change starts from: a simple change is a one-part
plan, a big one is several parts, and each part leaves as one agent's PR. An existing draft is
presented section by section and confirmed, never re-derived.

## Output

The folder [[plan-scope]] created - `~/plans/<slug>/`, or where the machine's own skill puts it
([[plan-scope]], Output).

| File | Written by | Holds |
|---|---|---|
| `scoping.md` | [[plan-scope]] | the problem, requirements, decided, findings, questions - read, never rewritten here |
| `decisions.md` | [[architecture-decisions]] | the why: only what the user chose in chat or in scoping.md's tables; everything else under Still open |
| `plan.yaml` | this skill | the title, the goal and the two stories |
| `NN-<part-slug>.yaml` | [[plan-parts]] | one part: its why, data model, design, tests or spec text and the whole prompt its agent gets |

## `plan.yaml`

| Key | Holds | Rule |
|---|---|---|
| `title` | the plan's name | two or three words |
| `goal` | what is true when every part has landed | one plain sentence, at most 20 words; it comes before the stories |
| `story.technical` | the plan for someone who knows the system | written first; at most 120 words |
| `story.plain` | the same plan for a 15-year-old | written second, on one everyday analogy; at most 120 words |

```yaml
title: Roles at the door
goal: Every page opens only for the people it is meant for.
story:
  technical: |
    Access is decided by a role on the session, not by being logged in.
    Login hands out a role: every session records guest or staff, and each page states the role it needs.
    Old sessions are signed out by a new signing key at a restart, so every session is issued again with a role.
  plain: |
    Think of the app as a hotel.
    Login hands out a role, the way a front desk prints guest or staff on every key card, and each door reads the card before it opens.
    Old sessions are signed out, like the night every old card stops working, so everyone picks up a new one at the desk.
```

## The story

The planning session writes both stories, for the whole plan. A part has no story of its own,
only its `why`.

| Rule | Because |
|---|---|
| Technical first, then plain | the plain one retells a plan that is already exact |
| `technical` is one concise paragraph | it is the plan at a glance, not the spec |
| `plain` holds one everyday analogy from its first line to its last - auth is a hotel: key cards, guests and staff who open different rooms | a second analogy halfway is a second thing to learn |
| One line per part, in part order; an opening line may stand alone before them | the parts read as chapters |
| Each line names its part's `title` verbatim, capitals included | a reader finds the part by it |
| No file, class or tool name in a story or a `goal` | the reader has never opened the repo |
| The story never goes into a prompt, and no agent is told to copy it into a PR | it is for humans |

## Prompts

One fixed sentence per stage; everything downstream derives from the folder, never from the
chat.

| The user says | What happens |
|---|---|
| `ready: open the plan` | `decisions.md` through [[architecture-decisions]], then `plan.yaml`, then every part through [[plan-parts]] - a one-part plan is `plan.yaml` and one part file |
| `ready: compile part N` | part N rewritten in place; a changed title goes into both stories |
| `ready: dispatch` | every part whose depends are all landed goes out; the rest wait for the next `ready: dispatch` |

The reply to `ready: open the plan` ends with one [[compare-options]] table per Still open item
and a recommendation under each, so the user answers from chat. An answer moves the item out of
Still open in `decisions.md` and rewrites the parts it touches in place.

## Dispatch

A part has landed when its PR is merged, or, for a manual part, when the user says its steps
are done. Unless the machine's own skill sends parts out ([[plan-scope]], Output), the user
opens a fresh agent session in the part's repo and gives it `work.lab.prompt` and nothing else -
no story, no why, no other key. A manual part is never dispatched: the user does its steps.

## Iterating

- Rewrite in place, never append: the folder states the current plan, not how it got there.
- A part is refined in chat, one at a time, and compiled only on `ready`, so no file holds a
  half-refined part.

## Anti-patterns

| Anti-pattern | Fix |
|---|---|
| A plan that restates the repo docs | link the doc page from `decisions.md`, keep only what is new |
