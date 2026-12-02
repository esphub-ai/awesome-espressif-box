include(FetchContent)

FetchContent_Declare(esp_box_src
    URL https://codeload.github.com/espressif/esp-box/tar.gz/aae1b7a6d193d968cf53e42f291a60c4ca1c622c
    URL_HASH SHA256=a330eb9588544ad8a4497ad45eaa328ef25a66608ac75deab7787c7b74dbfc43
    PATCH_COMMAND git apply --no-index --whitespace=nowarn "${EH_PROJECT_DIR}/esphub.patch"
)
FetchContent_GetProperties(esp_box_src)
if(NOT esp_box_src_POPULATED)
    FetchContent_Populate(esp_box_src)
endif()

set(ESP_BOX_SRC_DIR "${esp_box_src_SOURCE_DIR}" CACHE PATH "Upstream espressif/esp-box source directory" FORCE)
list(APPEND EXTRA_COMPONENT_DIRS "${ESP_BOX_SRC_DIR}/components")

if(EH_BOARD_ID STREQUAL "espressif/esp32-s3-box-lite")
    set(_box_bsp_yaml "  espressif/esp-box-lite:\n    version: \"2.0.*\"\n    require: \"no\"\n")
else()
    set(_box_bsp_yaml "  espressif/esp-box-3:\n    version: \"1.1.*\"\n    require: \"no\"\n")
endif()
file(WRITE "${ESP_BOX_SRC_DIR}/components/bsp/idf_component.yml"
    "dependencies:\n  esp_codec_dev:\n    public: true\n    version: \"1.1.0\"\n  espressif/button:\n    version: \"^3.5.0\"\n${_box_bsp_yaml}")

# esp-sr 1.4.* references ${PROJECT_DIR}/sdkconfig instead of ${SDKCONFIG} when building srmodels.bin.
if(DEFINED SDKCONFIG AND NOT EXISTS "${CMAKE_SOURCE_DIR}/sdkconfig")
    file(CREATE_LINK "${SDKCONFIG}" "${CMAKE_SOURCE_DIR}/sdkconfig" SYMBOLIC)
endif()
