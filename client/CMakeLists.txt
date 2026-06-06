add_executable(basicwars_client
    src/main.cpp
)

target_link_libraries(basicwars_client
    PRIVATE
        basicwars_shared
        SDL2::SDL2
        SDL2::SDL2main
        enet::enet
)

target_compile_features(basicwars_client PRIVATE cxx_std_20)

# Windows: ENet needs winsock; SDL2main wants /SUBSYSTEM:WINDOWS for a GUI app.
if(WIN32)
    target_link_libraries(basicwars_client PRIVATE ws2_32 winmm)
    set_target_properties(basicwars_client PROPERTIES WIN32_EXECUTABLE TRUE)
endif()
