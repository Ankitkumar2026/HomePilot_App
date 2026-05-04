#include "nvs_flash.h"
#include "freertos/FreeRTOS.h"
#include "freertos/task.h"

#include "wifi.h"
#include "server.h"
#include "led.h"

void app_main(void) {
    nvs_flash_init();

    led_init();
    wifi_init();

    vTaskDelay(pdMS_TO_TICKS(5000));

    start_server();
}