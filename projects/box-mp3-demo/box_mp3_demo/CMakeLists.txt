# Build espressif/esp-box examples/mp3_demo from immutable upstream source.
if(NOT CMAKE_BUILD_EARLY_EXPANSION)
    set(demo "${ESP_BOX_SRC_DIR}/examples/mp3_demo/main")
    set(sources
        "${demo}/mp3_demo.c"
        "${demo}/ui_audio.c"
    )
    set(includes
        "${demo}"
        "${demo}/include"
    )
    set_source_files_properties("${demo}/mp3_demo.c" PROPERTIES COMPILE_DEFINITIONS "app_main=box_mp3_demo_main")
endif()

if("$ENV{EH_BOARD_ID}" STREQUAL "espressif/esp32-s3-box-lite")
    set(box_bsp_pkg espressif__esp-box-lite)
else()
    set(box_bsp_pkg espressif__esp-box-3)
endif()

idf_component_register(
    SRCS ${sources}
    PRIV_INCLUDE_DIRS ${includes}
    PRIV_REQUIRES bsp ${box_bsp_pkg} spiffs usb
    WHOLE_ARCHIVE
)

if(NOT CMAKE_BUILD_EARLY_EXPANSION)
    target_compile_options(${COMPONENT_LIB} PRIVATE -Wno-ignored-qualifiers)
    spiffs_create_partition_image(storage "${ESP_BOX_SRC_DIR}/examples/mp3_demo/spiffs" FLASH_IN_PROJECT)
endif()
