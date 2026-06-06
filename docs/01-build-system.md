---
title: Build system
updated: 2026-06-06
status: in-progress
---

# Build system

## What it does
Turns the C++ source in `client/`, `server/`, and `shared/` into native
binaries for Linux, macOS, and Windows from a single command, without
requiring any system-wide library installs. Third-party dependencies
(SDL2, ENet) are fetched and built from source at configure time.

## How it's implemented

### CMake is a generator, not a builder
CMake reads `CMakeLists.txt` and produces native build files for whatever
build system the host has — Makefiles on Linux by default, Ninja if it's
installed, Visual Studio solutions on Windows, Xcode projects on macOS.
The actual compilation is then done by that underlying tool. This is why
the same `CMakeLists.txt` works everywhere: CMake adapts the output to
the platform.

### The two-stage workflow

```sh
cmake -S . -B build && cmake --build build --parallel
```

1. **Configure** — `cmake -S . -B build`
   - `-S .` — source dir (where the root `CMakeLists.txt` lives).
   - `-B build` — put generated files in `./build/` (an
     **out-of-source build**: the source tree stays clean and
     `rm -rf build` resets everything).
   - On the **first** configure, all `FetchContent_Declare` calls in
     `cmake/Dependencies.cmake` run — `git clone`s SDL2 and ENet into
     `build/_deps/`. Slow the first time, fast after.

2. **Build** — `cmake --build build --parallel`
   - `--build build` — invoke the build tool generated into `build/`.
   - `--parallel` — use all CPU cores. Equivalent to `make -j$(nproc)`
     but works the same way on every platform.

The `&&` shell-level AND prevents the build from running when configure
fails. Reconfigure is only needed when `CMakeLists.txt` itself changes
(adding a source file, changing a flag); editing `.cpp` / `.hpp` files
only requires the build step.

### Dependency pinning — `cmake/Dependencies.cmake`
Both libraries are pinned to specific tags and built statically:

| Library | Tag             | Why static                                   |
| ------- | --------------- | -------------------------------------------- |
| SDL2    | `release-2.30.5`| Avoid shipping `SDL2.dll` / `.dylib` / `.so` |
| ENet    | `v1.3.18`       | Same — single self-contained executable      |

Static linking means the produced binaries don't need their dependency
libraries installed on the user's machine. The trade-off is binary size
and longer link times.

### Module layout
Each module has its own `CMakeLists.txt` so it can be built (or skipped)
independently.

| Module    | Output                  | Links                              |
| --------- | ----------------------- | ---------------------------------- |
| `shared/` | `basicwars_shared` (static lib) | (none)                     |
| `client/` | `basicwars_client` (exe)        | `shared`, `SDL2`, `ENet`   |
| `server/` | `basicwars_server` (exe)        | `shared`, `ENet`           |

The root `CMakeLists.txt` sets C++20, the warning flags
(`-Wall -Wextra -Wpedantic` / `/W4 /permissive-`), the default Release
build type, and exposes two toggles:

| Option                     | Default | Effect                       |
| -------------------------- | ------- | ---------------------------- |
| `BASICWARS_BUILD_CLIENT`   | `ON`    | Build the SDL2 client target |
| `BASICWARS_BUILD_SERVER`   | `ON`    | Build the dedicated server   |

A headless server-only build (e.g. on a VPS where SDL2's X11 deps would
be a pain to install) is:

```sh
cmake -S . -B build -DBASICWARS_BUILD_CLIENT=OFF
```

### Platform-specific glue
- **Windows**: client/server both link `ws2_32` and `winmm` (ENet needs
  winsock; SDL2 wants timers). Client is marked `WIN32_EXECUTABLE` so it
  uses the GUI subsystem instead of opening a console window.
- **Linux**: SDL2 needs a slate of X11 / Wayland / audio dev packages;
  the list is in `.github/workflows/build.yml`.
- **macOS**: Xcode command-line tools provide everything.

### CI
`.github/workflows/build.yml` runs the same two-step build on
`ubuntu-latest`, `macos-latest`, and `windows-latest` on every push and
PR to `main`. Build artifacts are uploaded per-OS. This is the safety
net for cross-platform breakage — if a change compiles locally but
breaks on another OS, CI catches it before merge.

### Mental model

```
CMakeLists.txt + cmake/Dependencies.cmake
                │
                │  cmake -S . -B build       (configure: once per CMakeLists change)
                ▼
        build/Makefile  +  build/_deps/{SDL,enet}
                │
                │  cmake --build build --parallel   (build: every code change)
                ▼
        build/bin/basicwars_client
        build/bin/basicwars_server
```

## Open questions / TODO
- First successful local build not yet verified — log any failures in
  `errors/`.
- Generator selection isn't forced; on Linux this means GNU Make. If
  Ninja is installed it's noticeably faster; could add a `-G Ninja` to
  the documented invocation.
- macOS code signing / notarization not addressed — users will see
  Gatekeeper warnings.
- Linux distribution packaging (AppImage / Flatpak) not addressed.
- No `clang-tidy` / `clang-format` integration yet.
- No test target (`ctest`) wired up yet.
