# Build espressif/esp-desktop-buddy examples/esp_box_3_demo from immutable upstream source.
if(NOT CMAKE_BUILD_EARLY_EXPANSION)
    set(demo "${ESP_DESKTOP_BUDDY_SRC_DIR}/examples/esp_box_3_demo/main")
    set(srcs
        "${demo}/app_main.c"
        "${demo}/app_commands.c"
        "${demo}/ui.c"
        "${demo}/charpack_console.c"
    )
    set_source_files_properties("${demo}/app_main.c" PROPERTIES COMPILE_DEFINITIONS "app_main=claude_buddy_box_main")
endif()

idf_component_register(
    SRCS ${srcs}
    PRIV_INCLUDE_DIRS "${demo}"
    PRIV_REQUIRES
        esp_desktop_buddy
        esp_desktop_buddy_transport_ble
        esp_desktop_buddy_folder_push
        example_console
        example_app_helpers
        example_status
        example_charpack
        espressif__cjson
        espressif__esp-box-3
        fatfs
        wear_levelling
    WHOLE_ARCHIVE
)
