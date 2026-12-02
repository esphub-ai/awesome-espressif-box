// SPDX-License-Identifier: CC0-1.0
#include "eh_agent.h"

extern void box_mp3_demo_main(void);

void app_main(void)
{
    ESP_ERROR_CHECK(eh_agent_start());
    ESP_ERROR_CHECK(eh_manage_wifi());
    box_mp3_demo_main();
}
