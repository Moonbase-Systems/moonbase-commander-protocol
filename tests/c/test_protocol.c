#include "mb_commander_protocol/envelope.h"
#include "mb_commander_protocol/midi.h"
#include "mb_commander_protocol/protocol.h"
#include "mb_commander_protocol/stream.h"
#include "mb_commander_protocol/transfer.h"
#include "mb_commander_protocol/update.h"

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

static void check_crc(void) {
    const uint8_t *text = (const uint8_t *)"123456789";
    if (mb_crc16_ccitt(text, 9) != 0x29B1u) {
        fail("crc16");
    }
}

static moonbase_commander_v1_CommanderMessage g_message;
static moonbase_commander_v1_Profile g_profile;

/* Opens a vector and decodes its message into g_message. */
static bool open_message(const char *name, uint8_t **frame, const uint8_t **body, uint16_t *body_len, uint8_t *flags,
                         uint16_t *seq) {
    size_t length = 0;
    uint8_t version = 0;
    *frame = read_file(name, &length);
    if (*frame == NULL || mb_envelope_decode(*frame, length, &version, flags, seq, body, body_len) != MB_OK) {
        return false;
    }
    g_message = (moonbase_commander_v1_CommanderMessage)moonbase_commander_v1_CommanderMessage_init_zero;
    pb_istream_t stream = pb_istream_from_buffer(*body, *body_len);
    return pb_decode(&stream, moonbase_commander_v1_CommanderMessage_fields, &g_message);
}

/* nanopb must read every message that TypeScript wrote and give the same bytes back. */
static void check_messages(void) {
    FILE *list = fopen(MB_VECTORS_DIR "/messages.txt", "r");
    char name[64];
    int count = 0;
    if (list == NULL) {
        fail("messages.txt");
        return;
    }
    while (fscanf(list, "%63s", name) == 1) {
        static uint8_t body[MB_ENVELOPE_MAX_BODY];
        static uint8_t again[MB_STREAM_BUFFER_SIZE];
        uint8_t *frame = NULL;
        const uint8_t *in = NULL;
        uint16_t in_len = 0;
        uint8_t flags = 0;
        uint16_t seq = 0;
        size_t length = 0;
        count++;
        if (!open_message(name, &frame, &in, &in_len, &flags, &seq) || g_message.which_body == 0) {
            fail(name);
            free(frame);
            continue;
        }
        pb_ostream_t stream = pb_ostream_from_buffer(body, sizeof body);
        if (!pb_encode(&stream, moonbase_commander_v1_CommanderMessage_fields, &g_message) ||
            mb_envelope_encode(again, sizeof again, &length, flags, seq, body, (uint16_t)stream.bytes_written) != MB_OK ||
            length != (size_t)MB_ENVELOPE_HEADER_SIZE + in_len || memcmp(again, frame, length) != 0) {
            fail(name);
        }
        free(frame);
    }
    fclose(list);
    if (count < 40) {
        fail("too few messages");
    }
}

/* The bytes agree above; here a few fields are read by name. */
static void check_fields(void) {
    uint8_t *frame = NULL;
    const uint8_t *body = NULL;
    uint16_t len = 0;
    uint8_t flags = 0;
    uint16_t seq = 0;

    if (!open_message("encoder_turn", &frame, &body, &len, &flags, &seq) || g_message.body.encoder_event.delta != -3 ||
        g_message.body.encoder_event.control.module_uid.size != 8) {
        fail("encoder fields");
    }
    free(frame);
    if (!open_message("settings", &frame, &body, &len, &flags, &seq) || !g_message.body.settings.has_sounds ||
        g_message.body.settings.sounds || g_message.body.settings.has_deck_full_charge) {
        fail("settings fields");
    }
    free(frame);
    if (!open_message("settings_deck", &frame, &body, &len, &flags, &seq) ||
        g_message.body.settings.deck_idle != moonbase_commander_v1_DeckIdle_DECK_IDLE_DIM || !g_message.body.settings.has_deck_idle_minutes ||
        g_message.body.settings.deck_idle_minutes != 0 || !g_message.body.settings.has_deck_shows_time || g_message.body.settings.deck_shows_time ||
        !g_message.body.settings.deck_shows_speed) {
        fail("settings of the deck");
    }
    free(frame);
    if (!open_message("versions", &frame, &body, &len, &flags, &seq) || g_message.body.versions.modules_count != 2 ||
        g_message.body.versions.modules[0].build_commit != 0xa3f91c2b || g_message.body.versions.modules[1].fader_protocol != 0x0600) {
        fail("versions");
    }
    free(frame);
    if (!open_message("hello_unknown_field", &frame, &body, &len, &flags, &seq) ||
        g_message.which_body != moonbase_commander_v1_CommanderMessage_hello_tag ||
        strcmp(g_message.body.hello.name, "Commander") != 0) {
        fail("unknown field");
    }
    free(frame);
    if (!open_message("unknown_oneof", &frame, &body, &len, &flags, &seq) || g_message.which_body != 0) {
        fail("unknown oneof");
    }
    free(frame);
}

static void check_raw(void) {
    const uint8_t payload[] = {0xAA, 0xBB};
    uint8_t body[16];
    uint8_t frame[64];
    size_t body_len = 0;
    size_t length = 0;
    size_t expected_len = 0;
    uint8_t *expected = read_file("raw_chunk", &expected_len);
    if (expected == NULL || mb_raw_body_encode(body, sizeof body, &body_len, 5, 0x100, payload, 2) != MB_OK ||
        mb_envelope_encode(frame, sizeof frame, &length, MB_FLAG_RAW, 100, body, (uint16_t)body_len) != MB_OK ||
        length != expected_len || memcmp(frame, expected, length) != 0) {
        fail("raw encode");
    }
    free(expected);

    uint16_t id = 0;
    uint32_t offset = 0;
    const uint8_t *data = NULL;
    uint16_t data_len = 0;
    if (mb_raw_body_decode(body, (uint16_t)body_len, &id, &offset, &data, &data_len) != MB_OK || id != 5 ||
        offset != 0x100 || data_len != 2 || data[1] != 0xBB) {
        fail("raw decode");
    }
    body[2] = 1;
    if (mb_raw_body_decode(body, (uint16_t)body_len, &id, &offset, &data, &data_len) != MB_ERR_BAD_LENGTH ||
        mb_raw_body_decode(body, 7, &id, &offset, &data, &data_len) != MB_ERR_BAD_LENGTH) {
        fail("raw rejects");
    }
}

static mb_status_t decode_status(const uint8_t *frame, size_t length) {
    uint8_t version = 0;
    uint8_t flags = 0;
    uint16_t seq = 0;
    const uint8_t *body = NULL;
    uint16_t body_len = 0;
    return mb_envelope_decode(frame, length, &version, &flags, &seq, &body, &body_len);
}

static void check_rejects(void) {
    size_t length = 0;
    uint8_t *bad = read_file("bad_crc", &length);
    if (bad == NULL || decode_status(bad, length) != MB_ERR_BAD_CRC) {
        fail("bad crc");
    }
    free(bad);
    uint8_t *truncated = read_file("truncated", &length);
    if (truncated == NULL || decode_status(truncated, length) != MB_ERR_TRUNCATED) {
        fail("truncated");
    }
    free(truncated);
    const uint8_t reserved[8] = {1, 0x02, 0, 0, 0, 0, 0, 0};
    if (decode_status(reserved, sizeof reserved) != MB_ERR_BAD_VERSION) {
        fail("reserved flag");
    }
}

typedef struct {
    uint16_t seqs[8];
    size_t count;
} frames_t;

static void collect(void *context, uint8_t flags, uint16_t seq, const uint8_t *body, uint16_t body_len) {
    frames_t *frames = context;
    (void)flags;
    (void)body;
    (void)body_len;
    if (frames->count < 8) {
        frames->seqs[frames->count] = seq;
    }
    frames->count++;
}

static void check_stream(void) {
    static uint8_t buffer[MB_STREAM_BUFFER_SIZE];
    const size_t sizes[] = {1, 2, 7, 64, 100000};
    size_t length = 0;
    uint8_t *bytes = read_file("stream", &length);
    if (bytes == NULL) {
        fail("stream file");
        return;
    }
    for (size_t i = 0; i < sizeof sizes / sizeof sizes[0]; i++) {
        mb_stream_t stream;
        frames_t frames = {0};
        mb_stream_init(&stream, buffer);
        for (size_t at = 0; at < length; at += sizes[i]) {
            const size_t left = length - at;
            mb_stream_push(&stream, bytes + at, left < sizes[i] ? left : sizes[i], collect, &frames);
        }
        mb_stream_idle(&stream, collect, &frames);
        if (stream.used != 0 || frames.count != 2 || frames.seqs[0] != 4 || frames.seqs[1] != 6 || stream.bad_crc == 0) {
            fail("stream frames");
        }
    }
    free(bytes);
}

/* The profile goes through a transfer in parts, then nanopb reads it. */
static void check_transfer(void) {
    const uint8_t *text = (const uint8_t *)"123456789";
    if (mb_crc32(0, text, 9) != 0xCBF43926u || mb_crc32(mb_crc32(0, text, 4), text + 4, 5) != 0xCBF43926u) {
        fail("crc32");
    }

    uint8_t *frame = NULL;
    const uint8_t *body = NULL;
    uint16_t len = 0;
    uint8_t flags = 0;
    uint16_t seq = 0;
    size_t length = 0;
    uint8_t *content = read_file("profile_content", &length);
    if (content == NULL || !open_message("transfer_profile", &frame, &body, &len, &flags, &seq)) {
        fail("transfer files");
        free(content);
        free(frame);
        return;
    }
    const moonbase_commander_v1_TransferBegin *begin = &g_message.body.transfer_begin;
    mb_transfer_t transfer;
    mb_transfer_begin(&transfer, (uint16_t)begin->transfer_id, begin->total_length, begin->crc32);
    if (begin->total_length != length || mb_transfer_part(&transfer, 5, 0, content, 10) != MB_TRANSFER_UNKNOWN ||
        mb_transfer_part(&transfer, 6, 0, content, 100) != MB_TRANSFER_ACCEPTED ||
        mb_transfer_part(&transfer, 6, 0, content, 100) != MB_TRANSFER_DUPLICATE ||
        mb_transfer_part(&transfer, 6, 150, content + 150, 10) != MB_TRANSFER_GAP || transfer.received != 100 ||
        mb_transfer_part(&transfer, 6, 100, content + 100, (uint16_t)(length - 100)) != MB_TRANSFER_ACCEPTED ||
        mb_transfer_finish(&transfer) != MB_OK) {
        fail("transfer");
    }
    pb_istream_t stream = pb_istream_from_buffer(content, length);
    if (!pb_decode(&stream, moonbase_commander_v1_Profile_fields, &g_profile) || g_profile.mappings_count != 4 ||
        g_profile.faces_count != 2 || g_profile.faces[0].refresh_ms != 1000 ||
        strcmp(g_profile.mappings[2].label, "Pr\xC3\xB3g") != 0 || g_profile.mappings[2].range.min != -600) {
        fail("profile content");
    }

    mb_transfer_begin(&transfer, 1, 4, 0);
    if (mb_transfer_part(&transfer, 1, 0, content, 3) != MB_TRANSFER_ACCEPTED ||
        mb_transfer_finish(&transfer) != MB_ERR_TRUNCATED) {
        fail("short transfer");
    }
    mb_transfer_begin(&transfer, 1, 4, 0);
    if (mb_transfer_part(&transfer, 1, 0, content, 4) != MB_TRANSFER_ACCEPTED ||
        mb_transfer_finish(&transfer) != MB_ERR_BAD_CRC) {
        fail("damaged transfer");
    }
    mb_transfer_begin(&transfer, 1, 4, 0);
    if (mb_transfer_part(&transfer, 1, 0, content, 5) != MB_TRANSFER_TOO_LONG ||
        mb_transfer_part(&transfer, 1, 0, content, 4) != MB_TRANSFER_UNKNOWN) {
        fail("long transfer");
    }
    free(content);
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
    for (uint8_t index = 0; index <= MB_MIDI_CORE_KEY_MAX; index++) {
        if (!mb_midi_map_core_key(index, false, &event) || event.kind != MB_MIDI_NOTE_OFF || event.value != 0 ||
            event.number != (uint8_t)(45 + index) || !mb_midi_map_core_key(index, true, &event) || event.value != 127) {
            fail("midi core key");
            return;
        }
    }
    if (mb_midi_map_core_key(8, true, &event)) {
        fail("midi core key range");
    }
    for (uint8_t index = 0; index <= MB_MIDI_ENCODER_DECK_KEY_MAX; index++) {
        if (!mb_midi_map_encoder_deck_key(index, false, &event) || event.kind != MB_MIDI_NOTE_OFF || event.number != (uint8_t)(53 + index) ||
            !mb_midi_map_encoder_deck_key(index, true, &event) || event.kind != MB_MIDI_NOTE_ON || event.value != 127) {
            fail("midi encoder deck key");
            return;
        }
    }
    if (mb_midi_map_encoder_deck_key(3, true, &event)) {
        fail("midi encoder deck key range");
    }
    for (int kind = _moonbase_commander_v1_ActionKind_MIN; kind <= _moonbase_commander_v1_ActionKind_MAX; kind++) {
        /* the group of protocol.proto that the device does itself; a new action in it has to be added */
        if (mb_midi_is_device_action(kind) != (kind >= moonbase_commander_v1_ActionKind_ACTION_KIND_PROFILE)) {
            fail("midi device action");
        }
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

static void check_update(void) {
    size_t length;
    uint8_t *set = read_file("update/set", &length), header[MB_UPDATE_HEADER_SIZE];
    if (set == NULL) {
        fail("update file");
        return;
    }
    mb_update_header(header, moonbase_commander_v1_ModuleType_MODULE_TYPE_STRIP_MASTER, 0x000300, 300, 0x000200);
    const size_t second = MB_UPDATE_HEADER_SIZE + MB_UPDATE_SIGNATURE_SIZE + 300;
    if (length <= second + MB_UPDATE_HEADER_SIZE + MB_UPDATE_SIGNATURE_SIZE + 1000 || memcmp(set, header, sizeof header) != 0) {
        fail("update header");
    }
    mb_update_header(header, moonbase_commander_v1_ModuleType_MODULE_TYPE_CORE, 0x010200, 1000, 0x010000);
    if (memcmp(set + second, header, sizeof header) != 0) {
        fail("second update header");
    }
    free(set);
}

int main(void) {
    check_crc();
    check_messages();
    check_fields();
    check_raw();
    check_rejects();
    check_stream();
    check_transfer();
    check_midi();
    check_update();
    if (g_failures != 0) {
        fprintf(stderr, "%d failure(s)\n", g_failures);
        return 1;
    }
    puts("ok");
    return 0;
}
