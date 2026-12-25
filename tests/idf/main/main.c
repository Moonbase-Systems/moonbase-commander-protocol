#include "mb_commander_protocol/envelope.h"
#include "mb_commander_session/session.h"

#include <stdio.h>
#include <string.h>

static bool run(void) {
    static mb_secure_t app;
    static mb_secure_t device;
    static const uint8_t token[MB_SECURE_TOKEN_SIZE] = {1, 2, 3};
    static uint8_t frame[64];
    uint8_t app_hello[MB_SECURE_APP_HELLO_SIZE];
    uint8_t device_hello[MB_SECURE_DEVICE_HELLO_SIZE];
    uint8_t confirm[MB_SECURE_CONFIRM_SIZE];
    uint8_t key_id[MB_SECURE_KEY_ID_SIZE];
    uint8_t key[MB_SECURE_LONG_TERM_SIZE];
    uint8_t envelope[16];
    uint8_t opened[16];
    size_t length = 0;
    size_t frame_length = 0;
    mb_secure_request_t request;

    mb_secure_init(&app);
    mb_secure_init(&device);
    const bool ok =
        mb_envelope_encode(envelope, sizeof envelope, &length, 0, 1, token, 3) == MB_OK &&
        mb_secure_app_start(&app, MB_SECURE_AUTH_TOKEN, NULL, token, sizeof token, app_hello) == MB_SECURE_OK &&
        mb_secure_device_hello(&device, app_hello, sizeof app_hello, &request) == MB_SECURE_OK &&
        mb_secure_device_answer(&device, token, sizeof token, device_hello) == MB_SECURE_OK &&
        mb_secure_app_answer(&app, device_hello, sizeof device_hello, confirm) == MB_SECURE_OK &&
        mb_secure_device_confirm(&device, confirm, sizeof confirm, true, confirm) == MB_SECURE_OK &&
        mb_secure_app_finish(&app, confirm, sizeof confirm) == MB_SECURE_OK &&
        mb_secure_take_long_term(&device, key_id, key) == MB_SECURE_OK &&
        mb_secure_seal(&app, envelope, length, frame, sizeof frame, &frame_length) == MB_SECURE_OK &&
        mb_secure_open(&device, frame, frame_length, opened, sizeof opened, &length) == MB_SECURE_OK &&
        memcmp(opened, envelope, length) == 0 &&
        mb_secure_open(&device, frame, frame_length, opened, sizeof opened, &length) == MB_SECURE_ERR_REPLAY;
    mb_secure_close(&app);
    mb_secure_close(&device);
    return ok;
}

void app_main(void) {
    puts(run() ? "ok" : "FAIL");
}
