#include "mb_commander_protocol/envelope.h"
#include "mb_commander_protocol/midi.h"
#include "mb_commander_protocol/protocol.h"

#include <pb_decode.h>
#include <pb_encode.h>

#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static int g_failures = 0;

static void fail(const char *message) {
    fprintf(stderr, "FAIL %s\n", message);
    g_failures++;
}

static uint8_t *read_file(const char *name, size_t *length) {
    char path[512];
    snprintf(path, sizeof path, "%s/%s.bin", MB_VECTORS_DIR, name);
    FILE *file = fopen(path, "rb");
    if (file == NULL) {
        fprintf(stderr, "missing %s\n", path);
        return NULL;
    }
    if (fseek(file, 0, SEEK_END) != 0) {
        fclose(file);
        return NULL;
    }
    long size = ftell(file);
    if (size < 0 || fseek(file, 0, SEEK_SET) != 0) {
        fclose(file);
        return NULL;
    }
    uint8_t *buffer = malloc((size_t)size);
    if (buffer == NULL || fread(buffer, 1, (size_t)size, file) != (size_t)size) {
        free(buffer);
        fclose(file);
        return NULL;
    }
    fclose(file);
    *length = (size_t)size;
    return buffer;
}

static void expect_bytes(const char *name, const uint8_t *actual, size_t actual_len) {
    size_t expected_len = 0;
    uint8_t *expected = read_file(name, &expected_len);
    if (expected == NULL) {
        fail(name);
        return;
    }
    if (expected_len != actual_len || memcmp(expected, actual, actual_len) != 0) {
        fprintf(stderr, "FAIL %s length expected %zu got %zu\n", name, expected_len, actual_len);
        g_failures++;
    }
    free(expected);
}

static int encode_frame(const moonbase_commander_v1_CommanderMessage *message, uint8_t flags, uint16_t seq,
                        uint8_t *out, size_t cap, size_t *out_len) {
    uint8_t body[2048];
    pb_ostream_t stream = pb_ostream_from_buffer(body, sizeof body);
    if (!pb_encode(&stream, moonbase_commander_v1_CommanderMessage_fields, message)) {
        return 0;
    }
    return mb_envelope_encode(out, cap, out_len, flags, seq, body, (uint16_t)stream.bytes_written) == MB_OK;
}

static void set_text(char *dest, size_t cap, const char *text) {
    strncpy(dest, text, cap - 1);
    dest[cap - 1] = '\0';
}

static void check_crc(void) {
    const uint8_t *text = (const uint8_t *)"123456789";
    if (mb_crc16_ccitt(text, 9) != 0x29B1u) {
        fail("crc16");
    }
}

static void check_hello(void) {
    moonbase_commander_v1_CommanderMessage message = moonbase_commander_v1_CommanderMessage_init_zero;
    message.which_body = moonbase_commander_v1_CommanderMessage_hello_tag;
    message.body.hello.role = moonbase_commander_v1_Role_ROLE_CORE;
    message.body.hello.device_id.size = 4;
    message.body.hello.device_id.bytes[0] = 1;
    message.body.hello.device_id.bytes[1] = 2;
    message.body.hello.device_id.bytes[2] = 3;
    message.body.hello.device_id.bytes[3] = 4;
    message.body.hello.key_count = 3;
    message.body.hello.fw_version = 1;
    message.body.hello.link_mode = moonbase_commander_v1_LinkMode_LINK_MODE_USB_SERIAL;
    message.body.hello.protocol_version = 1;

    uint8_t frame[512];
    size_t length = 0;
    if (!encode_frame(&message, 0, 1, frame, sizeof frame, &length)) {
        fail("hello encode");
        return;
    }
    expect_bytes("hello_core", frame, length);
}

static void check_hello_ack(void) {
    moonbase_commander_v1_CommanderMessage message = moonbase_commander_v1_CommanderMessage_init_zero;
    message.which_body = moonbase_commander_v1_CommanderMessage_hello_ack_tag;
    message.body.hello_ack.protocol_version = 1;
    message.body.hello_ack.accepted = true;
    uint8_t frame[256];
    size_t length = 0;
    if (!encode_frame(&message, 0, 2, frame, sizeof frame, &length)) {
        fail("hello ack");
        return;
    }
    expect_bytes("hello_ack", frame, length);
}

static void check_key(void) {
    moonbase_commander_v1_CommanderMessage message = moonbase_commander_v1_CommanderMessage_init_zero;
    message.which_body = moonbase_commander_v1_CommanderMessage_key_event_tag;
    message.body.key_event.index = 1;
    message.body.key_event.down = true;
    uint8_t frame[256];
    size_t length = 0;
    if (!encode_frame(&message, 0, 3, frame, sizeof frame, &length)) {
        fail("key");
        return;
    }
    expect_bytes("key_down", frame, length);
}

static void check_encoder(void) {
    moonbase_commander_v1_CommanderMessage message = moonbase_commander_v1_CommanderMessage_init_zero;
    message.which_body = moonbase_commander_v1_CommanderMessage_encoder_event_tag;
    message.body.encoder_event.index = 0;
    message.body.encoder_event.which_motion = moonbase_commander_v1_EncoderEvent_value_tag;
    message.body.encoder_event.motion.value = 64;
    uint8_t frame[256];
    size_t length = 0;
    if (!encode_frame(&message, 0, 4, frame, sizeof frame, &length)) {
        fail("encoder");
        return;
    }
    expect_bytes("encoder_value", frame, length);
}

static void check_fader(void) {
    moonbase_commander_v1_CommanderMessage message = moonbase_commander_v1_CommanderMessage_init_zero;
    message.which_body = moonbase_commander_v1_CommanderMessage_fader_event_tag;
    message.body.fader_event.index = 0;
    message.body.fader_event.position = 8192;
    message.body.fader_event.touch = true;
    uint8_t frame[256];
    size_t length = 0;
    if (!encode_frame(&message, 0, 5, frame, sizeof frame, &length)) {
        fail("fader");
        return;
    }
    expect_bytes("fader_touch", frame, length);
}

static void check_power(void) {
    moonbase_commander_v1_CommanderMessage message = moonbase_commander_v1_CommanderMessage_init_zero;
    message.which_body = moonbase_commander_v1_CommanderMessage_power_verdict_tag;
    message.body.power_verdict.state = moonbase_commander_v1_PowerState_POWER_STATE_LIMITED;
    message.body.power_verdict.port = moonbase_commander_v1_PortKind_PORT_KIND_DATA;
    message.body.power_verdict.has_contract = true;
    message.body.power_verdict.contract.millivolts = 5000;
    message.body.power_verdict.contract.milliamps = 1500;
    uint8_t frame[256];
    size_t length = 0;
    if (!encode_frame(&message, 0, 6, frame, sizeof frame, &length)) {
        fail("power");
        return;
    }
    expect_bytes("power_limited", frame, length);
}

static void check_battery(void) {
    moonbase_commander_v1_CommanderMessage message = moonbase_commander_v1_CommanderMessage_init_zero;
    message.which_body = moonbase_commander_v1_CommanderMessage_battery_status_tag;
    message.body.battery_status.percent = 80;
    message.body.battery_status.state = moonbase_commander_v1_BatteryState_BATTERY_STATE_DISCHARGING;
    message.body.battery_status.eta_minutes = 90;
    message.body.battery_status.charge_speed = moonbase_commander_v1_ChargeSpeed_CHARGE_SPEED_NORMAL;
    uint8_t frame[256];
    size_t length = 0;
    if (!encode_frame(&message, 0, 7, frame, sizeof frame, &length)) {
        fail("battery");
        return;
    }
    expect_bytes("battery", frame, length);
}

static void check_face(void) {
    moonbase_commander_v1_CommanderMessage message = moonbase_commander_v1_CommanderMessage_init_zero;
    message.which_body = moonbase_commander_v1_CommanderMessage_key_face_tag;
    message.body.key_face.index = 1;
    message.body.key_face.state = moonbase_commander_v1_KeyUiState_KEY_UI_STATE_ACTIVE;
    message.body.key_face.icon_id = 4;
    set_text(message.body.key_face.label, sizeof message.body.key_face.label, "Scena");
    uint8_t frame[256];
    size_t length = 0;
    if (!encode_frame(&message, 0, 8, frame, sizeof frame, &length)) {
        fail("face");
        return;
    }
    expect_bytes("key_face", frame, length);
}

static void check_widgets(void) {
    moonbase_commander_v1_CommanderMessage message = moonbase_commander_v1_CommanderMessage_init_zero;
    message.which_body = moonbase_commander_v1_CommanderMessage_screen_widgets_tag;
    set_text(message.body.screen_widgets.active_scene, sizeof message.body.screen_widgets.active_scene, "Wywiad");
    set_text(message.body.screen_widgets.next_scene, sizeof message.body.screen_widgets.next_scene, "Plansza");
    message.body.screen_widgets.transport = moonbase_commander_v1_TransportState_TRANSPORT_STATE_LIVE;
    message.body.screen_widgets.levels_count = 1;
    message.body.screen_widgets.levels[0].channel = 0;
    message.body.screen_widgets.levels[0].level = 96;
    message.body.screen_widgets.director = moonbase_commander_v1_DirectorMode_DIRECTOR_MODE_AUTO;
    set_text(message.body.screen_widgets.profile_name, sizeof message.body.screen_widgets.profile_name, "Studio");
    message.body.screen_widgets.has_power = true;
    message.body.screen_widgets.power.state = moonbase_commander_v1_PowerState_POWER_STATE_FULL;
    message.body.screen_widgets.power.port = moonbase_commander_v1_PortKind_PORT_KIND_PD;
    message.body.screen_widgets.power.has_contract = true;
    message.body.screen_widgets.power.contract.millivolts = 20000;
    message.body.screen_widgets.power.contract.milliamps = 3000;
    message.body.screen_widgets.has_battery = true;
    message.body.screen_widgets.battery.percent = 100;
    message.body.screen_widgets.battery.state = moonbase_commander_v1_BatteryState_BATTERY_STATE_FULL;
    message.body.screen_widgets.battery.charge_speed = moonbase_commander_v1_ChargeSpeed_CHARGE_SPEED_FAST;
    message.body.screen_widgets.link = moonbase_commander_v1_LinkMode_LINK_MODE_USB_SERIAL;
    message.body.screen_widgets.battery_present = true;
    uint8_t frame[1024];
    size_t length = 0;
    if (!encode_frame(&message, 0, 9, frame, sizeof frame, &length)) {
        fail("widgets");
        return;
    }
    expect_bytes("screen_widgets", frame, length);
}

static void check_profile(void) {
    moonbase_commander_v1_CommanderMessage message = moonbase_commander_v1_CommanderMessage_init_zero;
    message.which_body = moonbase_commander_v1_CommanderMessage_profile_store_tag;
    message.body.profile_store.has_profile = true;
    message.body.profile_store.profile.id = 2;
    set_text(message.body.profile_store.profile.name, sizeof message.body.profile_store.profile.name, "Nagranie");
    message.body.profile_store.profile.mappings_count = 1;
    message.body.profile_store.profile.mappings[0].control_id = 1;
    message.body.profile_store.profile.mappings[0].action = moonbase_commander_v1_Action_ACTION_RECALL_SCENE;
    message.body.profile_store.profile.mappings[0].parameter = 3;
    uint8_t frame[512];
    size_t length = 0;
    if (!encode_frame(&message, 0, 10, frame, sizeof frame, &length)) {
        fail("profile");
        return;
    }
    expect_bytes("profile_store", frame, length);
}

static void check_asset_and_firmware(void) {
    moonbase_commander_v1_CommanderMessage asset = moonbase_commander_v1_CommanderMessage_init_zero;
    asset.which_body = moonbase_commander_v1_CommanderMessage_asset_begin_tag;
    asset.body.asset_begin.asset_id = 7;
    asset.body.asset_begin.total_length = 1200;
    asset.body.asset_begin.crc32 = 0x11223344u;
    set_text(asset.body.asset_begin.name, sizeof asset.body.asset_begin.name, "icon");
    uint8_t frame[256];
    size_t length = 0;
    if (!encode_frame(&asset, 0, 11, frame, sizeof frame, &length)) {
        fail("asset");
        return;
    }
    expect_bytes("asset_begin", frame, length);

    moonbase_commander_v1_CommanderMessage firmware = moonbase_commander_v1_CommanderMessage_init_zero;
    firmware.which_body = moonbase_commander_v1_CommanderMessage_firmware_update_begin_tag;
    firmware.body.firmware_update_begin.total_length = 65536;
    firmware.body.firmware_update_begin.crc32 = 0x89ABCDEFu;
    firmware.body.firmware_update_begin.fw_version = 0x00010002u;
    if (!encode_frame(&firmware, 0, 12, frame, sizeof frame, &length)) {
        fail("firmware");
        return;
    }
    expect_bytes("firmware_begin", frame, length);
}

static void check_error_message(void) {
    moonbase_commander_v1_CommanderMessage message = moonbase_commander_v1_CommanderMessage_init_zero;
    message.which_body = moonbase_commander_v1_CommanderMessage_error_tag;
    message.body.error.code = moonbase_commander_v1_ErrorCode_ERROR_CODE_BAD_CRC;
    uint8_t frame[256];
    size_t length = 0;
    if (!encode_frame(&message, 0, 13, frame, sizeof frame, &length)) {
        fail("error message");
        return;
    }
    expect_bytes("error_bad_crc", frame, length);
}

static void check_raw(void) {
    uint8_t payload[] = {0xAA, 0xBB};
    uint8_t body[16];
    size_t body_len = 0;
    if (mb_raw_body_encode(body, sizeof body, &body_len, 0x100, payload, 2) != MB_OK) {
        fail("raw body");
        return;
    }
    uint8_t frame[64];
    size_t length = 0;
    if (mb_envelope_encode(frame, sizeof frame, &length, MB_FLAG_RAW, 14, body, (uint16_t)body_len) != MB_OK) {
        fail("raw envelope");
        return;
    }
    expect_bytes("raw_chunk", frame, length);

    uint8_t version = 0;
    uint8_t flags = 0;
    uint16_t seq = 0;
    const uint8_t *decoded = NULL;
    uint16_t decoded_len = 0;
    if (mb_envelope_decode(frame, length, &version, &flags, &seq, &decoded, &decoded_len) != MB_OK) {
        fail("raw decode");
        return;
    }
    uint32_t offset = 0;
    const uint8_t *data = NULL;
    uint16_t data_len = 0;
    if (mb_raw_body_decode(decoded, decoded_len, &offset, &data, &data_len) != MB_OK || offset != 0x100 || data_len != 2) {
        fail("raw fields");
    }
}

static void check_rejects(void) {
    size_t length = 0;
    uint8_t *bad = read_file("bad_crc", &length);
    uint8_t version = 0;
    uint8_t flags = 0;
    uint16_t seq = 0;
    const uint8_t *body = NULL;
    uint16_t body_len = 0;
    if (bad == NULL || mb_envelope_decode(bad, length, &version, &flags, &seq, &body, &body_len) != MB_ERR_BAD_CRC) {
        fail("bad crc");
    }
    free(bad);

    uint8_t *truncated = read_file("truncated", &length);
    if (truncated == NULL ||
        mb_envelope_decode(truncated, length, &version, &flags, &seq, &body, &body_len) != MB_ERR_TRUNCATED) {
        fail("truncated");
    }
    free(truncated);

    uint8_t reserved[8] = {1, 0x02, 0, 0, 0, 0, 0, 0};
    if (mb_envelope_decode(reserved, sizeof reserved, &version, &flags, &seq, &body, &body_len) != MB_ERR_BAD_VERSION) {
        fail("reserved flag");
    }
}

static void check_unknown(void) {
    size_t length = 0;
    uint8_t *frame = read_file("hello_unknown_field", &length);
    uint8_t version = 0;
    uint8_t flags = 0;
    uint16_t seq = 0;
    const uint8_t *body = NULL;
    uint16_t body_len = 0;
    if (frame == NULL || mb_envelope_decode(frame, length, &version, &flags, &seq, &body, &body_len) != MB_OK) {
        fail("unknown field envelope");
        free(frame);
        return;
    }
    moonbase_commander_v1_CommanderMessage message = moonbase_commander_v1_CommanderMessage_init_zero;
    pb_istream_t stream = pb_istream_from_buffer(body, body_len);
    if (!pb_decode(&stream, moonbase_commander_v1_CommanderMessage_fields, &message) ||
        message.which_body != moonbase_commander_v1_CommanderMessage_hello_tag ||
        message.body.hello.role != moonbase_commander_v1_Role_ROLE_CORE || message.body.hello.key_count != 3) {
        fail("unknown field kept");
    }
    free(frame);

    frame = read_file("unknown_oneof", &length);
    if (frame == NULL || mb_envelope_decode(frame, length, &version, &flags, &seq, &body, &body_len) != MB_OK) {
        fail("unknown oneof envelope");
        free(frame);
        return;
    }
    message = (moonbase_commander_v1_CommanderMessage)moonbase_commander_v1_CommanderMessage_init_zero;
    stream = pb_istream_from_buffer(body, body_len);
    if (!pb_decode(&stream, moonbase_commander_v1_CommanderMessage_fields, &message) || message.which_body != 0) {
        fail("unknown oneof");
    }
    free(frame);
}

static void check_midi(void) {
    mb_midi_event_t event;
    for (uint8_t index = 0; index <= MB_MIDI_KEY_MAX; index++) {
        if (!mb_midi_map_key(index, true, &event) || event.kind != MB_MIDI_NOTE_ON ||
            event.number != (uint8_t)(MB_MIDI_KEY_NOTE_BASE + index) || event.value != 127) {
            fail("midi key");
            return;
        }
    }
    if (mb_midi_map_key(9, true, &event)) {
        fail("midi key range");
    }
    for (uint8_t index = 0; index <= MB_MIDI_ENCODER_MAX; index++) {
        if (!mb_midi_map_encoder(index, 10, &event) || event.number != (uint8_t)(MB_MIDI_ENCODER_CC_BASE + index)) {
            fail("midi encoder");
            return;
        }
    }
    if (mb_midi_map_encoder(16, 1, &event) || mb_midi_map_encoder(0, 128, &event)) {
        fail("midi encoder range");
    }
    for (uint8_t index = 0; index <= MB_MIDI_FADER_MAX; index++) {
        if (!mb_midi_map_fader(index, 16383, &event) || event.kind != MB_MIDI_CC ||
            event.number != (uint8_t)(MB_MIDI_FADER_CC_BASE + index) || event.value != 127) {
            fail("midi fader");
            return;
        }
    }
    if (!mb_midi_map_fader(0, 127, &event) || event.value != 0 || mb_midi_map_fader(8, 0, &event)) {
        fail("midi fader edges");
    }
}

int main(void) {
    check_crc();
    check_hello();
    check_hello_ack();
    check_key();
    check_encoder();
    check_fader();
    check_power();
    check_battery();
    check_face();
    check_widgets();
    check_profile();
    check_asset_and_firmware();
    check_error_message();
    check_raw();
    check_rejects();
    check_unknown();
    check_midi();
    if (g_failures != 0) {
        fprintf(stderr, "%d failure(s)\n", g_failures);
        return 1;
    }
    puts("ok");
    return 0;
}
