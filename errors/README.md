# Errors log

A running log of problems encountered while building BasicWars, what caused
them, and what fixed them. Two purposes:

1. Build the habit of writing lessons down.
2. Never solve the same problem twice without remembering you already did.

## File naming

One file per distinct error. Name them `NNN-short-slug.md`, where `NNN` is
a zero-padded sequence number, e.g.:

- `001-cmake-fetchcontent-missing.md`
- `002-sdl2-undefined-reference-main.md`

Sequence makes them sort chronologically in a directory listing.

## File format

Each file:

```markdown
---
date: YYYY-MM-DD
tags: [cmake, linker, sdl2]
status: solved | open
---

# <short title of the error>

## Symptom
What you actually saw — compiler output, runtime behavior, screenshot path,
whatever lets future-you recognize it again.

## Cause
The root cause once understood. Not the workaround — the *reason* it
happened.

## Fix
What resolved it. Commands, diffs, links.

## Lesson
What you'll do differently next time. The concept, mental model, or habit
this error revealed was missing.
```

## Useful tags
`build`, `cmake`, `fetchcontent`, `linker`, `compiler`, `cxx20`, `sdl2`,
`enet`, `rendering`, `input`, `gameplay`, `game-loop`, `networking`,
`protocol`, `serialization`, `cross-platform`, `windows`, `macos`, `linux`,
`debugging`, `tooling`.

## How Claude uses this folder

Per `CLAUDE.md`, Claude must grep this folder before suggesting a fix. If
you hit a problem already logged here and you didn't check first, expect
to be teased about it — that's the deal you signed up for.
