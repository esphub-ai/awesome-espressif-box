# awesome-espressif-box

EspHub projects and firmware examples for Espressif ESP-BOX series.

## On EspHub

[EspHub](https://esphub.ai) gives coding agents such as Claude Code, Codex, and Cursor MCP tools to build, wirelessly OTA-flash, roll back, and remotely access ESP32 boards. The projects in this repository are published to the EspHub catalog and can be installed over the air.

- **Board pages:** [Espressif ESP32-S3-BOX-3](https://esphub.ai/boards/espressif/esp32-s3-box-3) · [Espressif ESP32-S3-BOX-Lite](https://esphub.ai/boards/espressif/esp32-s3-box-lite)
- **Project pages:** [ESP-BSP LVGL Demo](https://esphub.ai/projects/esp-bsp-lvgl-demo) · [ESP32-S3-BOX-3 USB UVC Camera Display](https://esphub.ai/projects/esp32-s3-box-3-usb-uvc-camera-display) · [ESP-BOX Factory Demo](https://esphub.ai/projects/esp-box-factory-demo) · [ESP-BOX Image Display](https://esphub.ai/projects/esp-box-image-display) · [ESP-BOX MP3 Audio Player](https://esphub.ai/projects/esp-box-mp3-audio-player) · [Claude Desktop Buddy](https://esphub.ai/projects/claude-desktop-buddy)
- **Compare:** [ESP32-S3 boards with display](https://esphub.ai/boards/best/esp32-s3-display) · [ESP32 boards for voice & AI assistants](https://esphub.ai/boards/best/esp32-voice-ai)
- **Browse:** [All Espressif boards](https://esphub.ai/boards/espressif) · [All ESP32 boards](https://esphub.ai/boards) · [All projects](https://esphub.ai/projects)

## Supported Boards

- `espressif/esp32-s3-box-3`
- `espressif/esp32-s3-box-lite`

## Projects

8 projects (12 board targets):

| Slug | Name | Boards |
| --- | --- | --- |
| `box-3-lvgl-demos` | ESP32-S3-BOX-3 LVGL Demo | `espressif/esp32-s3-box-3` |
| `box-3-usb-camera` | ESP32-S3-BOX-3 USB UVC Camera Display | `espressif/esp32-s3-box-3` |
| `box-factory-demo` | ESP-BOX Factory Demo | `espressif/esp32-s3-box-3`, `espressif/esp32-s3-box-lite` |
| `box-image-display` | ESP-BOX Image Display | `espressif/esp32-s3-box-3`, `espressif/esp32-s3-box-lite` |
| `box-lite-lvgl-demos` | ESP32-S3-BOX-Lite LVGL Demo | `espressif/esp32-s3-box-lite` |
| `box-mp3-demo` | ESP-BOX MP3 Audio Player | `espressif/esp32-s3-box-3`, `espressif/esp32-s3-box-lite` |
| `claude-desktop-buddy` | Claude Desktop Buddy | `espressif/esp32-s3-box-3` |
| `xiaozhi` | XiaoZhi AI Voice Assistant | `espressif/esp32-s3-box-3`, `espressif/esp32-s3-box-lite` |

## Return to EspHub Bootloader

Hold the listed button while powering on the board. Keep it pressed until the application samples it at startup.

| Board | Button |
|---|---|
| `espressif/esp32-s3-box-lite` | ENTER |

For an in-app **Return to EspHub Bootloader** action, include `eh_agent.h` and call `eh_enter_bootloader()` after `eh_agent_start()` succeeds. The device restarts on success. If the call returns an error, report it in the application.
