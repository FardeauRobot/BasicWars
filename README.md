# BasicWars

A cross-platform turn-based strategy game inspired by Advance Wars, written in
C++20 with a dedicated multiplayer server.

## Tech stack

| Layer        | Library                | Why                                              |
| ------------ | ---------------------- | ------------------------------------------------ |
| Build        | CMake (>= 3.20)        | Cross-platform, IDE-agnostic                     |
| Rendering    | SDL2                   | Windowing + 2D rendering on Win / macOS / Linux  |
| Networking   | ENet                   | Reliable-UDP, perfect for turn-based             |
| Language     | C++20                  | Modern features, `std::filesystem`, concepts     |

Dependencies are pulled automatically via CMake `FetchContent` — no system
install required.

## Project layout

```
BasicWars/
├── CMakeLists.txt          # root build
├── cmake/
│   └── Dependencies.cmake  # FetchContent for SDL2 + ENet
├── shared/                 # protocol + game rules (linked by client & server)
│   ├── include/basicwars/
│   └── src/
├── client/                 # SDL2 game client
│   └── src/main.cpp
├── server/                 # headless authoritative server
│   └── src/main.cpp
└── .github/workflows/      # CI: builds on ubuntu, macos, windows
```

## Build

```sh
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build --parallel
```

Binaries land in `build/bin/`.

### Options

| Option                     | Default | Purpose                          |
| -------------------------- | ------- | -------------------------------- |
| `BASICWARS_BUILD_CLIENT`   | `ON`    | Build the game client            |
| `BASICWARS_BUILD_SERVER`   | `ON`    | Build the dedicated server       |

Headless server-only build:

```sh
cmake -S . -B build -DBASICWARS_BUILD_CLIENT=OFF
```

## Platform notes

- **Linux**: install X11/Wayland/audio dev packages (see `.github/workflows/build.yml`).
- **macOS**: Xcode command-line tools (`xcode-select --install`).
- **Windows**: Visual Studio 2022 with the C++ workload, or MSYS2/MinGW.
