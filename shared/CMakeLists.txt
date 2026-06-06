# Shared library: protocol definitions and game rules used by both
# the client and the dedicated server. Add your sources here as you create them.
add_library(basicwars_shared STATIC
    src/placeholder.cpp
)

target_include_directories(basicwars_shared PUBLIC include)
target_compile_features(basicwars_shared PUBLIC cxx_std_20)
