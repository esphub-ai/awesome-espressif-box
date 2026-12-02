# Build espressif/esp-box examples/factory_demo from immutable upstream source.
if(NOT CMAKE_BUILD_EARLY_EXPANSION)
    set(demo "${ESP_BOX_SRC_DIR}/examples/factory_demo/main")
    file(GLOB_RECURSE demo_sources
        "${demo}/*.c"
    )
    set(includes
        "${demo}"
        "${demo}/gui"
        "${demo}/app"
        "${demo}/rmaker"
    )
    set_source_files_properties("${demo}/main.c" PROPERTIES COMPILE_DEFINITIONS "app_main=box_factory_demo_main")
endif()

if("$ENV{EH_BOARD_ID}" STREQUAL "espressif/esp32-s3-box-lite")
    set(box_bsp_pkg espressif__esp-box-lite)
else()
    set(box_bsp_pkg espressif__esp-box-3)
endif()

idf_component_register(
    SRCS ${demo_sources}
    PRIV_INCLUDE_DIRS ${includes}
    PRIV_REQUIRES
        eh_agent
        bsp
        ${box_bsp_pkg}
        espressif__button
        espressif__rmaker_common
        driver
        fatfs
        sdmmc
        vfs
        json
        unity
        spiffs
        nvs_flash
        esp_wifi
        esp_netif
        esp_event
        bt
        wifi_provisioning
        app_update
        esp_timer
        lwip
    WHOLE_ARCHIVE
)

if(NOT CMAKE_BUILD_EARLY_EXPANSION)
    target_compile_options(${COMPONENT_LIB} PRIVATE
        -Wno-format
        -Wno-ignored-qualifiers
        -Wno-deprecated-declarations
        -Wno-unused-but-set-variable
        -DLV_LVGL_H_INCLUDE_SIMPLE
    )
    target_compile_definitions(${COMPONENT_LIB} PRIVATE "RMAKER_DEMO_PROJECT_NAME=\"${CMAKE_PROJECT_NAME}\"")
    spiffs_create_partition_image(storage "${ESP_BOX_SRC_DIR}/examples/factory_demo/spiffs" FLASH_IN_PROJECT)
endif()
