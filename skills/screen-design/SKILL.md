---
name: screen-design
description: A task-first design philosophy for any screen on any platform (web, mobile, tablet, desktop). Design for what people come to do, not for the data. Use when designing, building, redesigning or reviewing a screen, page, view or flow; when bootstrapping a project's DESIGN.md; when the user asks "how should this screen work", "design this page", "review this screen", or when about to show an entity as a table or list by default.
---

# Screen design: task first

A way of thinking about screens, not a component kit. It holds on a phone, a tablet, a desktop app or the web; each
concept says what it must achieve, and the platform decides the control that achieves it.

## The one rule

**Design for what people come to do, not for the data.** Before designing a screen, write down who opens it and the
first thing they need to know or do. Lead with that. A list of records is never the default answer to "show this
entity"; it is one view, for bulk work and power users.

## Files

| File | Read it when |
|---|---|
| `principles.md` | Always, before designing or reviewing a screen |
| `concepts.md` | Choosing how a screen answers its question (the recurring shapes: arrival answer, needs attention, act in context…) |
| `checklist.md` | Before calling a screen done, and in review mode |
| `template-design.md` | Bootstrapping a project's own `DESIGN.md` |

## The project's own design doc wins

Look for the project's design doc first (`DESIGN.md`, `docs/design*`, a design section in `CLAUDE.md`/`README`). It
holds the decisions this skill leaves open: brand, components, navigation, words, formats, and the screens already
built (its reference implementations). Where it decides something, follow it; this skill fills the gaps and supplies
the reasoning. If the project has none and will have more than a couple of screens, offer to bootstrap one.

## Modes

### 1. Design a screen

1. **Frame it** (in chat, short): who opens it, how often, on what device and in what situation (at a desk, walking
   between rooms, in front of a class), the question they arrive with, the one thing they most often do next. If
   these aren't known, ask; never invent a user's job.
2. **Write the arrival answer**: the one sentence the top of the screen must answer ("Where are we in the semester",
   "What needs me today", "Is this ready to publish").
3. **Pick the concepts** from `concepts.md` that serve it, and say why each earns its place. Fewer is better.
4. **Sketch the states**: first use (nothing yet), normal, lots, nothing needs doing, loading, failed, no access.
5. **Record it** in the project's design doc's screen catalogue: the screen, what it leads with, its state.
6. **Build in the project's own components**, then walk it through on real or realistic data on the target device(s)
   and run `checklist.md`.

### 2. Review a screen

Read the screen (code, screenshot or running app). For each principle, say whether it holds, with the evidence.
Name the arrival question and whether the first view answers it. Rank the findings by how much they cost the person
using it, each with a concrete change. Don't restyle; rethink what the screen leads with.

### 3. Bootstrap a design doc

Read the stack (UI library, theme, navigation, platforms), then fill `template-design.md` with the project's own
choices. Ask only for what the code can't tell you: who the users are, brand, language and tone, date and time
formats. Leave the screen catalogue empty except for screens that exist.

## Stance

- The person decides; the AI drafts. Product and domain rules come from the user, never invented.
- A screen is judged by how fast someone gets their answer or job done, not by how much it shows.
- When a request says "a page listing X", ask (or infer from the frame) what people do with X, and lead with that;
  keep the list as a view.
