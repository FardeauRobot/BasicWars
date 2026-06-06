include(FetchContent)

set(FETCHCONTENT_QUIET OFF)

# SDL2 — windowing, input, 2D rendering. Cross-platform.
if(BASICWARS_BUILD_CLIENT)
    set(SDL_SHARED OFF CACHE BOOL "" FORCE)
    set(SDL_STATIC ON  CACHE BOOL "" FORCE)
    set(SDL_TEST   OFF CACHE BOOL "" FORCE)

    FetchContent_Declare(
        SDL2
        GIT_REPOSITORY https://github.com/libsdl-org/SDL.git
        GIT_TAG        release-2.30.5
        GIT_SHALLOW    TRUE
    )
    FetchContent_MakeAvailable(SDL2)
endif()

# ENet — lightweight reliable-UDP networking. Ideal for turn-based games.
set(ENET_STATIC ON CACHE BOOL "" FORCE)
FetchContent_Declare(
    enet
    GIT_REPOSITORY https://github.com/lsalzman/enet.git
    GIT_TAG        v1.3.18
    GIT_SHALLOW    TRUE
)
FetchContent_MakeAvailable(enet)

# enet's CMakeLists doesn't define a modern target alias; wrap it.
if(NOT TARGET enet::enet)
    add_library(enet::enet ALIAS enet)
endif()
