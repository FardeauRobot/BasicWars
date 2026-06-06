# Docs — implementation library

Living notes on **what** has been built and **how**. Read these to
understand the current state of the project before reasoning about
changes.

## File layout

One Markdown file per topic / subsystem. Prefix with a two-digit number
to suggest reading order. Suggested starting set (create as the project
grows — don't pre-create empty stubs):

- `00-overview.md` — high-level architecture, current phase, what runs today
- `01-build-system.md` — CMake structure, FetchContent, CI
- `02-rendering.md` — SDL2 setup, sprite pipeline, camera
- `03-input.md` — event loop, key bindings, mouse handling
- `04-game-state.md` — map / units / turns data model
- `05-rules.md` — movement, combat, fog of war, victory conditions
- `06-networking.md` — protocol, message types, sync model *(phase 2)*
- `07-server.md` — server architecture, persistence *(phase 2)*

Add more files as new subsystems appear (AI, UI/HUD, audio, save files…).

## File format

```markdown
---
title: <topic>
updated: YYYY-MM-DD
status: stub | in-progress | stable
---

# <topic>

## What it does
One paragraph: what this subsystem is responsible for.

## How it's implemented
Key files, key types/functions, why it's shaped that way. Link to source
with relative paths, e.g. `client/src/Renderer.cpp`.

## Open questions / TODO
What's incomplete, undecided, or known-bad.
```

## When to update
- After making a significant implementation decision.
- After refactoring a subsystem.
- When Claude asks "should I update the docs?" and you say yes.
- When you ask Claude to "update the docs."

## How Claude uses this folder

Per `CLAUDE.md`, this is Claude's main reference for the state of the
project. Keep it honest — if a doc lies about how the code works, every
suggestion built on it will be wrong.
