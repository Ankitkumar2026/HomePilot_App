#include "server.h"
#include "esp_http_server.h"
#include "auth.h"
#include "led.h"
#include <string.h>
#include <stdlib.h>

int check_auth(httpd_req_t *req) {
    char buf[100];
    if (httpd_req_get_hdr_value_str(req, "Authorization", buf, sizeof(buf)) == ESP_OK) {
        return strcmp(buf, AUTH_TOKEN) == 0;
    }
    return 0;
}

esp_err_t toggle_handler(httpd_req_t *req) {
    if (!check_auth(req)) return httpd_resp_send(req, "Unauthorized", -1);

    led_toggle();
    httpd_resp_send(req, "OK", -1);
    return ESP_OK;
}

esp_err_t status_handler(httpd_req_t *req) {
    char resp[50];
    sprintf(resp, "{ \"brightness\": %d }", get_state());

    httpd_resp_set_type(req, "application/json");
    httpd_resp_send(req, resp, -1);
    return ESP_OK;
}

esp_err_t brightness_handler(httpd_req_t *req) {
    if (!check_auth(req)) return httpd_resp_send(req, "Unauthorized", -1);

    char buf[50], val[10];
    if (httpd_req_get_url_query_str(req, buf, sizeof(buf)) == ESP_OK) {
        if (httpd_query_key_value(buf, "val", val, sizeof(val)) == ESP_OK) {
            set_brightness(atoi(val));
        }
    }

    httpd_resp_send(req, "OK", -1);
    return ESP_OK;
}

void start_server() {
    httpd_config_t config = HTTPD_DEFAULT_CONFIG();
    httpd_handle_t server = NULL;

    httpd_start(&server, &config);

    httpd_uri_t toggle = { .uri="/toggle", .method=HTTP_GET, .handler=toggle_handler };
    httpd_uri_t status = { .uri="/status", .method=HTTP_GET, .handler=status_handler };
    httpd_uri_t bright = { .uri="/brightness", .method=HTTP_GET, .handler=brightness_handler };

    httpd_register_uri_handler(server, &toggle);
    httpd_register_uri_handler(server, &status);
    httpd_register_uri_handler(server, &bright);
}