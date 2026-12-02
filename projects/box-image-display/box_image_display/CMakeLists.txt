# Build espressif/esp-box examples/image_display from immutable upstream source.
if(NOT CMAKE_BUILD_EARLY_EXPANSION)
    set(demo "${ESP_BOX_SRC_DIR}/examples/image_display/main")
    set(src_file "${demo}/image_display.c")
    set_source_files_properties("${src_file}" PROPERTIES COMPILE_DEFINITIONS "app_main=box_image_display_main")
endif()

if("$ENV{EH_BOARD_ID}" STREQUAL "espressif/esp32-s3-box-lite")
    set(box_bsp_pkg espressif__esp-box-lite)
else()
    set(box_bsp_pkg espressif__esp-box-3)
endif()

idf_component_register(
    SRCS "${src_file}"
    PRIV_INCLUDE_DIRS "${demo}"
    PRIV_REQUIRES bsp ${box_bsp_pkg} spiffs
    WHOLE_ARCHIVE
)

if(NOT CMAKE_BUILD_EARLY_EXPANSION)
    spiffs_create_partition_image(storage "${ESP_BOX_SRC_DIR}/examples/image_display/spiffs" FLASH_IN_PROJECT)
endif()
