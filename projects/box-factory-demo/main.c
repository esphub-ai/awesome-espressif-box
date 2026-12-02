// SPDX-License-Identifier: Unlicense OR CC0-1.0
#include "eh_agent.h"

extern void box_factory_demo_main(void);

void app_main(void)
{
    ESP_ERROR_CHECK(eh_agent_start());
    box_factory_demo_main();
}
