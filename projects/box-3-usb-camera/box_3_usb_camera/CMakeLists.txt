# Build espressif/esp-box examples/usb_camera_lcd_display from immutable upstream source.
if(NOT CMAKE_BUILD_EARLY_EXPANSION)
    set(demo "${ESP_BOX_SRC_DIR}/examples/usb_camera_lcd_display/main")
    set(src_file "${demo}/main.c")
    set_source_files_properties("${src_file}" PROPERTIES COMPILE_DEFINITIONS "app_main=box_3_usb_camera_main")
endif()

idf_component_register(
    SRCS "${src_file}"
    PRIV_INCLUDE_DIRS "${demo}"
    PRIV_REQUIRES bsp espressif__esp-box-3 espressif__button esp_jpeg nvs_flash esp_timer
    WHOLE_ARCHIVE
)
