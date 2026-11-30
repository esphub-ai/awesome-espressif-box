# awesome-espressif-box

EspHub projects and firmware examples for Espressif ESP-BOX series.

## Supported Boards

- `espressif/esp32-s3-box-3`
- `espressif/esp32-s3-box-lite`

## Projects

| Slug | Name | Boards |
| --- | --- | --- |
| `box-3-lvgl-demos` | ESP32-S3-BOX-3 LVGL Demo | `espressif/esp32-s3-box-3` |
| `box-lite-lvgl-demos` | ESP32-S3-BOX-Lite LVGL Demo | `espressif/esp32-s3-box-lite` |

## Return to EspHub Bootloader

Hold the listed button while powering on the board. Keep it pressed until the application samples it at startup.

| Board | Button |
|---|---|
| `espressif/esp32-s3-box-lite` | ENTER |

For an in-app **Return to EspHub Bootloader** action, include `eh_agent.h` and call `eh_enter_bootloader()` after `eh_agent_start()` succeeds. The device restarts on success. If the call returns an error, report it in the application.
