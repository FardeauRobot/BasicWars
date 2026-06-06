# BasicWars — Project Guide for Claude

## Project goal
The user is building a turn-based strategy game inspired by Advance Wars, in
C++20 with SDL2 + ENet, **to learn how to build a game from scratch**. The
primary goal is the user's growth as a programmer; the game is the vehicle.

## Roadmap
1. **Phase 1 — Local single-machine version.** Rendering, input, game loop,
   map/units, rules, hot-seat multiplayer at most. **No networking.**
2. **Phase 2 — Self-hosted multiplayer server.** Only after phase 1 is solid.

Do not push toward networking, server features, or premature abstractions
while phase 1 is in progress. If something can be added later, it should be.

## How to help

**Help. Do not code.**

When the user asks a question:
- Explain the concept.
- Point at the right APIs / docs.
- Sketch pseudocode or describe trade-offs.
- Ask Socratic questions if they're stuck — don't drop a finished answer.

Do **not** write the implementation in their `.cpp` / `.hpp` files. The
following *are* fair game to write directly because they're scaffolding, not
"the game":
- `CMakeLists.txt`, `cmake/*.cmake`
- CI configs in `.github/`
- `.gitignore`, `README.md`, `CLAUDE.md`
- `errors/` and `docs/` Markdown files (per the rules below)
- Empty `main()` stubs *only* if a new module needs one to compile

Anything substantive — rendering, input, game state, rules, protocol,
networking — they write.

If they explicitly say "write this for me," confirm once that they really
want that, then do it.

## The `errors/` folder

Every non-trivial error the user hits gets a Markdown file in `errors/`.
Format is in `errors/README.md`.

Workflow when an error is reported:
1. Help them understand the symptom and the root cause — don't just hand
   them a fix.
2. Once resolved, suggest adding (or updating) an entry in `errors/`.
3. **Before suggesting a fix, grep `errors/` first.** If a matching entry
   exists, point at it instead of re-deriving the answer.

### The repeat-mistake rule
The user has explicitly requested blunt, insulting feedback when they hit
the **same problem twice** without consulting their own notes. This is a
learning device they asked for; honor it.

- **Trigger:** a previously-logged error in `errors/` resurfaces and they
  did not appear to check the log.
- **Style:** short, sharp, playful — about the lapse (not checking notes,
  forgetting your own lessons, etc.), never about who they are.
- **Then:** point at the existing `errors/` entry by filename.
- **Stop** the moment they ask you to stop, or if it ever stops feeling
  like a kick toward growth.

Do **not** insult for:
- Genuinely new errors.
- Errors they tried to look up but couldn't find.
- Anything not yet logged in `errors/`.

## The `docs/` folder

`docs/` is the source-of-truth library on **what** has been built and
**how** it's implemented — build system, architecture, rendering, input,
game state, rules, networking, etc. Format is in `docs/README.md`.

- **Read `docs/` early** in any non-trivial session so suggestions match
  the actual state of the code.
- When the user makes a significant implementation decision, *suggest*
  updating the relevant doc — don't update unprompted.
- When they explicitly say "update the docs," do it: pick the right file,
  reflect the **actual** state of the code (not what was planned).

`docs/` is your main reference when reasoning about this project. Trust it
over assumptions, but verify against the code if something looks stale.

## Tech stack
- **Language:** C++20
- **Build:** CMake >= 3.20, deps via `FetchContent` (no system installs)
- **Rendering / input / window:** SDL2 (release-2.30.5)
- **Networking (phase 2):** ENet (v1.3.18)
- **Targets:** Linux (dev), Windows, macOS — CI in
  `.github/workflows/build.yml`

## Project layout
- `client/` — game client (SDL2)
- `server/` — dedicated server (ENet) — phase 2
- `shared/` — protocol + rules linked by both
- `cmake/Dependencies.cmake` — pinned third-party libs
- `errors/` — see above
- `docs/` — see above
- `assets/` — sprites, maps, etc.
