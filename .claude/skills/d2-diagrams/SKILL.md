---
name: d2-diagrams
description: Use when drawing, rendering or reworking a diagram with d2 (flow, architecture, plan visualisation) - "zrób diagram d2", "użyj d2", "narysuj przepływ", "zwizualizuj plan", "przerób diagram". A compiled d2 diagram in a dark sketch theme, rendered to SVG. Not for diagrams drawn without d2.
---

# d2 Diagrams

d2 v0.7.1. **Compile every diagram before it reaches the user, as
the reader receives it**: the fence is extracted from the message the way markdown closes it
and that text goes through d2; one that fails is never pasted. For a docs page render the SVG,
then **open the HTML wrapper**, not the bare SVG.

A fence whose source holds a code fence - a prompt node with a `|md` block - **opens with four
backticks**, or the inner three close it in markdown and the reader gets half the source. A
closing fence may be indented up to three spaces, so the indent inside `|md` does not save it.

## Render command

```bash
d2 --layout elk --theme 200 --sketch --pad 30 plan.d2 plan.svg
```

ELK layout, theme 200 (dark), sketch mode. SVG only: PNG export needs Playwright.

## Opening the SVG on a desktop

Only for a rendered file opened from a terminal in a browser: `style.fill` on the root paints
the diagram box, the white around it is the page, and no d2 flag changes that. Copy
`wrapper.html` from this skill's directory beside the SVG, set its title, file name and
`max-width` to the SVG's own width so it never upscales, and open that. A page that draws a
`d2` fence on its own dark background needs none of this.

## Content rules

- **English only** in the diagram, whatever the conversation language.
- **A label is a name** - a file, a skill, a stage, a prompt - never a sentence. Description,
  rationale and state go in the text above or below the diagram; a name and its description
  never share a node, and an edge label is one or two words.
- **Relative paths only** - repo name on the first label line, path relative to the repo
  (`compose/app.yml`, not `D:/work/app/compose/app.yml`).
- **One node per file / artifact**, tagged `[new]` / `[edit]` / `[write]`.
- Drop metadata that does not carry the flow: host paths, full endpoint lists, parser
  internals, doc-update nodes.

## Layout rules

- `direction: down`. For a near-linear graph `direction: right` goes extremely flat
  (measured 7:1) and text becomes unreadable once fitted to window width.
- Target roughly 1:1.3 W:H. Check after every render:
  `grep -oE 'width="[0-9]+" height="[0-9]+"' plan.svg | head -1`
- Height comes from **rank count**, so flatten: fan siblings out of one node instead of
  chaining them, and merge steps that add a rank without adding meaning.
- Skip container frames that only repeat a label already on their children.
- `|md ... |` blocks blow the width up, with two exceptions: a prompt node holding one code
  fence, and a cell of a `grid-columns` diagram, where the column bounds the width.
- ELK ignores `direction` inside a container. A stage table with no edges is a
  `grid-columns: 3` diagram, one row per stage; a chain of stages is one diagram per stage,
  and the artifacts they produce get a diagram of their own.

## Syntax gotchas

- `$VAR` / `${VAR}` in a label is parsed as a substitution (`substitutions must begin on {`).
  Avoid `$` in labels - write `env OUTPUT_DIR` instead of `$OUTPUT_DIR`.
- `link` is a reserved keyword - it cannot be a node id (same for `style`, `shape`, `near`).
- On edges and md-only containers use `style: {stroke-dash: 4}`, not `style.stroke-dash: 4`.
- A node cannot take its label and an edge in one statement (`a: "x" -> b` fails with
  `unexpected text after double quoted string`): declare the nodes, then the edges.

## Node kinds

One `classes` block per diagram, one class per kind, and every node names its kind. No
legend on the canvas: d2's own draws a white box with unthemed text and cuts labels longer
than a word, so the kinds table below is the legend, in the text around the diagram.

````d2
classes: {
  artifact: {shape: page; style: {fill: "#2c3138"; stroke: "#82b366"; font-color: "#e6e6e6"}}
  durable: {shape: page; style: {fill: "#2c3138"; stroke: "#6c8ebf"; font-color: "#e6e6e6"}}
  transient: {shape: page; style: {fill: "#2c3138"; stroke: "#aeb4bd"; font-color: "#aeb4bd"; stroke-dash: 4}}
  skill: {shape: step; style: {fill: "#15171a"; stroke: "#ffcf7a"; font-color: "#ffcf7a"}}
  prompt: {style: {fill: "#15171a"; stroke: "#ffcf7a"; font-color: "#e6e6e6"; border-radius: 4}}
  block: {style: {fill: "#2c3138"; stroke: "#aeb4bd"; font-color: "#e6e6e6"}}
  loop: {style: {stroke-dash: 4; stroke: "#aeb4bd"}}
}
plan: "plan.md" {class: artifact}
ask: |md
  **prompt**
  ```
  ready: dispatch
  ```
| {class: prompt}
````

| Kind | Shape | Colour | Used for |
|---|---|---|---|
| artifact | page | green stroke | a file in a plan folder or a store |
| durable | page | blue stroke | a file in a repo, a PR |
| transient | page, dashed | muted | a conversation, a session |
| skill | step | yellow | the skill a prompt triggers |
| prompt | md block, one code fence titled `prompt` | yellow stroke | the fixed sentence the user says |
| block | container | fill | a refinement stage, its children the blocks refined |

Yellow means "the user triggers it", green "a file the agent writes", blue "outlives the plan".

## Palette

`#15171a` background, `#2c3138` fill, `#e6e6e6` text, `#aeb4bd` muted, `#ffcf7a` accent,
`#82b366` output/success, `#6c8ebf` config/links, `#e06c75` error.
