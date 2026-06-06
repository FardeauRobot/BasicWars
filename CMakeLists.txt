cmake_minimum_required(VERSION 3.20)
project(BasicWars
    VERSION 0.1.0
    DESCRIPTION "An Advance Wars-like turn-based strategy game"
    LANGUAGES CXX
)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

if(NOT CMAKE_BUILD_TYPE AND NOT CMAKE_CONFIGURATION_TYPES)
    set(CMAKE_BUILD_TYPE Release CACHE STRING "Build type" FORCE)
endif()

set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/bin)
set(CMAKE_LIBRARY_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/lib)
set(CMAKE_ARCHIVE_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/lib)

if(MSVC)
    add_compile_options(/W4 /permissive-)
else()
    add_compile_options(-Wall -Wextra -Wpedantic)
endif()

option(BASICWARS_BUILD_CLIENT "Build the game client" ON)
option(BASICWARS_BUILD_SERVER "Build the dedicated server" ON)

include(cmake/Dependencies.cmake)

add_subdirectory(shared)

if(BASICWARS_BUILD_CLIENT)
    add_subdirectory(client)
endif()

if(BASICWARS_BUILD_SERVER)
    add_subdirectory(server)
endif()
