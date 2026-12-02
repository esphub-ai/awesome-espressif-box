// SPDX-License-Identifier: Apache-2.0
#include "eh_agent.h"

extern void box_3_usb_camera_main(void);

void app_main(void)
{
    ESP_ERROR_CHECK(eh_agent_start());
    ESP_ERROR_CHECK(eh_manage_wifi());
    box_3_usb_camera_main();
}
