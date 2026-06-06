add_executable(basicwars_server
    src/main.cpp
)

target_link_libraries(basicwars_server
    PRIVATE
        basicwars_shared
        enet::enet
)

target_compile_features(basicwars_server PRIVATE cxx_std_20)

if(WIN32)
    target_link_libraries(basicwars_server PRIVATE ws2_32 winmm)
endif()
