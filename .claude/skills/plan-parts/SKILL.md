---
name: plan-parts
description: >-
  Use when plan-architecture opens a plan or recompiles one part - "split the plan", "make lab
  parts", "podziel plan", "rozbij na taski dla laba". Writes one `NN-<part-slug>.yaml` per part
  into the plan folder: a one-sentence why, a Scala data model, a list of visuals, a list of
  tests or their specs2 text, and the whole prompt the part's agent gets.
---

# Plan parts

One file per part, each of which a single agent takes end-to-end to a merged PR. One
part = one repo = one PR. [[plan-architecture]] writes them all when the plan opens and
rewrites one on `ready: compile part N`; `plan.yaml` beside them holds the goal and the two
stories, and nothing a part holds.

## The file: `NN-<part-slug>.yaml`

A part an agent takes is an agent part, and its key is `work.lab` on every machine. What
writes and checks the file is the machine's own skill, where there is one ([[plan-scope]],
Output).

| Key | Holds | Rule |
|---|---|---|
| the file name | `NN`, the two-digit part number, and `<part-slug>`, the session slug a dispatch uses | never repeated in a key; the slug is `[a-z0-9][a-z0-9-]*` |
| `title` | the part's name | a short clause in plain words: both stories in `plan.yaml` quote it verbatim |
| `repo` | the one repo the part changes | `host` for a manual part |
| `depends` | the numbers of the parts that have to land first | left out when empty |
| `why` | what is wrong without the part | one plain sentence, at most 20 words, no file, class or tool name |
| `model` | the part's data model as Scala types | required for an agent part |
| `design` | an ordered list of visuals, any number | may be empty or left out |
| `tests` | a list of plain sentences | at least one for an agent part, unless it has `spec` |
| `spec` | the specs2 text of the part's tests, as it will stand in the spec file | used when the repo's tests are specs2 text; then `tests` is left out |
| `work.lab` | `model`, `effort` and `prompt` | an agent part; `work.manual` takes its place in a manual part |

```yaml
title: Login hands out a role
repo: guestbook
why: Anyone who is logged in can open the admin pages.
model: |
  // src/main/scala/auth/Role.scala
  enum Role { case Guest, Staff }
  // src/main/scala/auth/Session.scala
  final case class Session(user: String, role: Role)
design:
  - caption: Request path
    diagram: |
      login: "login"
      session: "session"
      page: "admin page"
      login -> session: "role"
      session -> page: "checked"
  - tree: |
      src/main/scala/auth/
      ├── Role.scala       # [new]
      └── Session.scala    # [edit]
tests:
  - A guest who opens an admin page gets a 403
  - A staff session opens every page
work:
  lab:
    model: opus
    effort: high
    prompt: |
      Give every session a role and make each admin page ask for the staff role.

      REPO FACTS
      - src/main/scala/auth/Session.scala holds Session(user); Login.scala creates it.
      - Admin routes are in src/main/scala/admin/Routes.scala and only check that a session exists.

      WHAT TO CHANGE
      1. Role.scala (new): enum Role { case Guest, Staff }.
      2. Session.scala: add role: Role; Login.scala sets Staff for a user in the STAFF env list.
      3. Routes.scala: an admin route answers 403 unless the session's role is Staff.

      TESTS TO COVER (an automated test each)
      - A guest who opens an admin page gets a 403
      - A staff session opens every page

      MUST NOT
      - Change the login form or the name of the session cookie.

      DONE WHEN
      - The PR is merged and a guest session gets a 403 on /admin.

      CONVENTIONS
      - The repo's contribution rules. PR description: Problem / Solution / What to test manually.
```

The same part in a repo whose tests are specs2 text carries `spec` in place of `tests`:

```yaml
spec: |
  Admin pages by role

  When a guest opens an admin page
    the page answers 403
  When a staff member opens an admin page
    the page opens
```

and in its prompt this section takes the place of TESTS TO COVER:

```text
SPEC TEXT
Your first commit is src/test/scala/admin/AdminRoleSpec.scala holding this text, word for
word, with its examples failing. Reword no line; make the examples pass in later commits.

Admin pages by role

When a guest opens an admin page
  the page answers 403
When a staff member opens an admin page
  the page opens
```

The rest of the part is unchanged.

| Block | Rule |
|---|---|
| `model` | for a part that adds to a bounded context, the domain shape: the model types, then its commands, events and queries; types only - enums and case classes with their fields, one `// path` line per file and no other comment; a signature only where the part is an API; paths checked against the tree - the architecture, whatever language the repo uses |
| `design` item | exactly one of `diagram` or `tree`, in the order a reader should meet them |
| `diagram` | when something flows across two or more pieces: `d2` source by [[d2-diagrams]] rules - names as labels, prose outside the canvas - and compiled before the part is written, `yq -r '.design[0].diagram' part.yaml \| d2 - - > /dev/null` |
| `tree` | when files are added, moved or removed: an indented tree (`├──`, `└──`) from the repo root, one `#` comment per leaf tagged like a diagram node - never a flat list of paths |
| `caption` | optional, at most three words: the visual's name, worth writing once a part has two |
| `tests` | one sentence, one thing to test, something a person can watch pass or fail - split a sentence joined by "and" |
| `spec` | a title line, a blank line, then groups: a line starting with "When", and under it one indented sentence per example; each sentence one thing to test, something a person can watch pass or fail; no code, no example name, no `$` |
| `work.lab.model`, `effort` | one of `opus` `sonnet` `haiku` `fable` and `low` `medium` `high` `xhigh` `max`; only the pick is written, never a reason for it, and the user adjusts it |
| `work.lab.prompt` | a `\|` block holding the whole prompt as sent, byte for byte, at most 14000 characters |

## Prompt rules

The agent sees **only a fresh clone of that one repo** - no host, no home directory, no plan
folder. The prompt carries everything:

| Must contain | Because |
|---|---|
| Repo facts and the requirements the part touches, from scoping.md's Findings and Requirements | the agent cannot re-derive them from the host |
| File-by-file spec | it is the whole scope it will ever see |
| The part's `tests`, each an automated test, or a manual test in the PR where the agent cannot run it | the list in the part is for the reader, the one in the prompt for the agent |
| The part's `spec` word for word under SPEC TEXT, with the instruction that the agent's first commit is the spec file holding this text with its examples failing, and that no line is reworded | the agent's spec is the one the user read |
| Must not: what the agent leaves alone | no key of the part holds it |
| Done when: a merged PR plus a fact someone can check | no key of the part holds it |
| Conventions, named by whatever the agent has: a skill, a doc page in the repo | it follows only what it can open |
| PR description outline: Problem / Solution / What to test manually | reviewer reads only the PR |

The prompt holds no path into the plan folder or the host: the agent cannot open it, so the
content is inlined. It is a `|` block, not a shell argument: quotes of either kind, backticks
and `$` are plain characters in it, and every line is indented under `prompt:`. A part spanning
repos is two parts.

## Manual and host-only work

Console clicks, `sudo` on a server, anything touching secrets - never an agent part. It gets its
own numbered file with `repo: host` and `work.manual` in place of `work.lab`: steps tagged
`[manual]` / `[host]` / `[check]`, no prompt, and no `model` or `tests` unless they help the
reader.

```yaml
title: Old sessions are signed out
repo: host
depends: [1]
why: People who logged in before the change keep a session with no role.
work:
  manual:
    steps:
      - "[host] set a new signing key in the service's environment and restart it"
      - "[check] a browser that was logged in lands on the login page"
```

## Dependencies

`depends` is the only place a dependency is written. Parts that share no files run in parallel.

## Anti-patterns

| Anti-pattern | Fix |
|---|---|
| Part so big its PR needs review in pieces | split further |
| An agent part with no `model` because "it has no data" | the types the change reads or writes, however small |
