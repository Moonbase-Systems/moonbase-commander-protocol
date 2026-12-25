#include "mb_commander_protocol/envelope.h"
#include "mb_commander_session/session.h"

/* For the count of the keys that are left. */
#define MBEDTLS_ALLOW_PRIVATE_ACCESS
#include <psa/crypto.h>

#include <stdio.h>
#include <stdlib.h>
#include <string.h>

_Static_assert(MB_SECURE_ENVELOPE_MIN == MB_ENVELOPE_HEADER_SIZE, "smallest envelope");
_Static_assert(MB_SECURE_ENVELOPE_MAX == MB_ENVELOPE_HEADER_SIZE + MB_ENVELOPE_MAX_BODY, "largest envelope");

static int g_failures = 0;

#define CHECK(condition, message)                                                                                      \
    do {                                                                                                               \
        if (!(condition)) {                                                                                            \
            fprintf(stderr, "FAIL %s (%s:%d)\n", (message), __FILE__, __LINE__);                                       \
            g_failures++;                                                                                              \
        }                                                                                                              \
    } while (0)

typedef struct {
    uint8_t bytes[8192];
    size_t length;
} blob_t;

static blob_t load(const char *name) {
    static blob_t blob;
    char path[512];
    memset(&blob, 0, sizeof blob);
    snprintf(path, sizeof path, "%s/%s.bin", MB_VECTORS_DIR, name);
    FILE *file = fopen(path, "rb");
    if (file == NULL) {
        fprintf(stderr, "missing %s\n", path);
        exit(1);
    }
    blob.length = fread(blob.bytes, 1, sizeof blob.bytes, file);
    fclose(file);
    return blob;
}

static blob_t load_part(const char *handshake, const char *part) {
    char name[128];
    snprintf(name, sizeof name, "session/%s_%s", handshake, part);
    return load(name);
}

static void use_private_key(mb_secure_t *session, const char *handshake, const char *part) {
    const blob_t bytes = load_part(handshake, part);
    psa_key_id_t key = 0;
    psa_key_attributes_t attributes = PSA_KEY_ATTRIBUTES_INIT;
    psa_set_key_type(&attributes, PSA_KEY_TYPE_ECC_KEY_PAIR(PSA_ECC_FAMILY_SECP_R1));
    psa_set_key_usage_flags(&attributes, PSA_KEY_USAGE_DERIVE);
    psa_set_key_algorithm(&attributes, PSA_ALG_ECDH);
    CHECK(psa_import_key(&attributes, bytes.bytes, bytes.length, &key) == PSA_SUCCESS, "test key");
    session->private_key = key;
}

typedef struct {
    mb_secure_t app;
    mb_secure_t device;
} pair_t;

static void close_pair(pair_t *pair) {
    mb_secure_close(&pair->app);
    mb_secure_close(&pair->device);
}

/* The handshake of the vectors: every message has the same bytes as in TypeScript. */
static void open_vector(pair_t *pair, const char *name, mb_secure_auth_t auth) {
    static const uint8_t no_id[MB_SECURE_KEY_ID_SIZE] = {0};
    uint8_t app_hello[MB_SECURE_APP_HELLO_SIZE];
    uint8_t device_hello[MB_SECURE_DEVICE_HELLO_SIZE];
    uint8_t confirm[MB_SECURE_CONFIRM_SIZE];
    mb_secure_request_t request;
    const blob_t secret = load_part(name, "secret");
    const blob_t id = load("session/token_long_term_id");
    const uint8_t *key_id = auth == MB_SECURE_AUTH_LONG_TERM ? id.bytes : NULL;
    blob_t expected;

    mb_secure_init(&pair->app);
    mb_secure_init(&pair->device);
    use_private_key(&pair->app, name, "app_private");
    use_private_key(&pair->device, name, "device_private");

    CHECK(mb_secure_app_start(&pair->app, auth, key_id, secret.bytes, secret.length, app_hello) == MB_SECURE_OK, name);
    expected = load_part(name, "app_hello");
    CHECK(expected.length == sizeof app_hello && memcmp(app_hello, expected.bytes, sizeof app_hello) == 0, name);

    CHECK(mb_secure_device_hello(&pair->device, app_hello, sizeof app_hello, &request) == MB_SECURE_OK, name);
    CHECK(request.auth == auth && memcmp(request.key_id, key_id != NULL ? key_id : no_id, sizeof no_id) == 0, name);
    CHECK(mb_secure_device_answer(&pair->device, secret.bytes, secret.length, device_hello) == MB_SECURE_OK, name);
    expected = load_part(name, "device_hello");
    CHECK(expected.length == sizeof device_hello && memcmp(device_hello, expected.bytes, sizeof device_hello) == 0,
          name);

    CHECK(mb_secure_app_answer(&pair->app, device_hello, sizeof device_hello, confirm) == MB_SECURE_OK, name);
    expected = load_part(name, "app_confirm");
    CHECK(expected.length == sizeof confirm && memcmp(confirm, expected.bytes, sizeof confirm) == 0, name);

    CHECK(!mb_secure_is_open(&pair->app) && !mb_secure_is_open(&pair->device), name);
    CHECK(mb_secure_device_confirm(&pair->device, confirm, sizeof confirm, true, confirm) == MB_SECURE_OK, name);
    expected = load_part(name, "device_confirm");
    CHECK(expected.length == sizeof confirm && memcmp(confirm, expected.bytes, sizeof confirm) == 0, name);
    CHECK(mb_secure_app_finish(&pair->app, confirm, sizeof confirm) == MB_SECURE_OK, name);
    CHECK(mb_secure_is_open(&pair->app) && mb_secure_is_open(&pair->device), name);
}

static void check_handshakes(void) {
    pair_t pair;
    uint8_t id[MB_SECURE_KEY_ID_SIZE];
    uint8_t key[MB_SECURE_LONG_TERM_SIZE];

    open_vector(&pair, "token", MB_SECURE_AUTH_TOKEN);
    const blob_t expected_key = load("session/token_long_term_key");
    const blob_t expected_id = load("session/token_long_term_id");
    mb_secure_t *const sides[] = {&pair.app, &pair.device};
    for (size_t i = 0; i < 2; i++) {
        CHECK(mb_secure_take_long_term(sides[i], id, key) == MB_SECURE_OK, "long-term key");
        CHECK(memcmp(key, expected_key.bytes, sizeof key) == 0 && memcmp(id, expected_id.bytes, sizeof id) == 0,
              "long-term key bytes");
        CHECK(mb_secure_take_long_term(sides[i], id, key) == MB_SECURE_ERR_STATE, "long-term key only once");
    }
    close_pair(&pair);

    open_vector(&pair, "long_term", MB_SECURE_AUTH_LONG_TERM);
    CHECK(mb_secure_take_long_term(&pair.app, id, key) == MB_SECURE_ERR_STATE, "no new long-term key");
    close_pair(&pair);
    open_vector(&pair, "qr", MB_SECURE_AUTH_QR);
    close_pair(&pair);
}

static mb_secure_status_t status_named(const char *name) {
    if (strcmp(name, "ok") == 0) {
        return MB_SECURE_OK;
    }
    if (strcmp(name, "replay") == 0) {
        return MB_SECURE_ERR_REPLAY;
    }
    return strcmp(name, "tag") == 0 ? MB_SECURE_ERR_TAG : MB_SECURE_ERR_FORMAT;
}

/* frames.txt: receiver, frame, result, envelope. Good frames are also made again by the other side. */
static void check_frames(void) {
    pair_t pair;
    char to[16];
    char frame_name[64];
    char result[16];
    char envelope_name[64];
    int count = 0;
    open_vector(&pair, "token", MB_SECURE_AUTH_TOKEN);
    FILE *list = fopen(MB_VECTORS_DIR "/session/frames.txt", "r");
    if (list == NULL) {
        CHECK(false, "frames.txt");
        return;
    }
    while (fscanf(list, "%15s %63s %15s %63s", to, frame_name, result, envelope_name) == 4) {
        static uint8_t out[MB_SECURE_FRAME_MAX];
        size_t length = 0;
        char path[96];
        snprintf(path, sizeof path, "session/%s", frame_name);
        const blob_t frame = load(path);
        const bool to_device = strcmp(to, "device") == 0;
        mb_secure_t *receiver = to_device ? &pair.device : &pair.app;
        mb_secure_t *sender = to_device ? &pair.app : &pair.device;
        const mb_secure_status_t expected = status_named(result);
        CHECK(mb_secure_open(receiver, frame.bytes, frame.length, out, sizeof out, &length) == expected, frame_name);
        if (expected == MB_SECURE_OK) {
            const blob_t envelope = load(envelope_name);
            CHECK(length == envelope.length && memcmp(out, envelope.bytes, length) == 0, frame_name);
            sender->tx_next = 0;
            for (int i = 8; i >= 1; i--) {
                sender->tx_next = (sender->tx_next << 8) | frame.bytes[i];
            }
            CHECK(mb_secure_seal(sender, envelope.bytes, envelope.length, out, sizeof out, &length) == MB_SECURE_OK &&
                      length == frame.length && memcmp(out, frame.bytes, length) == 0,
                  frame_name);
        }
        count++;
    }
    fclose(list);
    CHECK(count >= 20, "too few frames");
    close_pair(&pair);
}

/* Fresh keys, up to the confirmation of the app. */
static void meet(pair_t *pair, const uint8_t *app_token, const uint8_t *device_token,
                 uint8_t confirm[MB_SECURE_CONFIRM_SIZE]) {
    uint8_t app_hello[MB_SECURE_APP_HELLO_SIZE];
    uint8_t device_hello[MB_SECURE_DEVICE_HELLO_SIZE];
    mb_secure_request_t request;
    mb_secure_init(&pair->app);
    mb_secure_init(&pair->device);
    CHECK(mb_secure_app_start(&pair->app, MB_SECURE_AUTH_TOKEN, NULL, app_token, 16, app_hello) == MB_SECURE_OK &&
              mb_secure_device_hello(&pair->device, app_hello, sizeof app_hello, &request) == MB_SECURE_OK &&
              mb_secure_device_answer(&pair->device, device_token, device_token != NULL ? 16 : 0, device_hello) ==
                  MB_SECURE_OK &&
              mb_secure_app_answer(&pair->app, device_hello, sizeof device_hello, confirm) == MB_SECURE_OK,
          "handshake");
}

static void connect(pair_t *pair) {
    const blob_t token = load("session/token_secret");
    uint8_t confirm[MB_SECURE_CONFIRM_SIZE];
    meet(pair, token.bytes, token.bytes, confirm);
    CHECK(mb_secure_device_confirm(&pair->device, confirm, sizeof confirm, true, confirm) == MB_SECURE_OK &&
              mb_secure_app_finish(&pair->app, confirm, sizeof confirm) == MB_SECURE_OK,
          "connect");
}

static bool is_wiped(const mb_secure_t *session) {
    static const mb_secure_t zero;
    return memcmp(session, &zero, sizeof zero) == 0;
}

static void check_wrong_secrets(void) {
    const blob_t token = load("session/token_secret");
    uint8_t wrong[16];
    uint8_t confirm[MB_SECURE_CONFIRM_SIZE];
    uint8_t out[MB_SECURE_CONFIRM_SIZE] = {0};
    static const uint8_t untouched[MB_SECURE_CONFIRM_SIZE] = {0};
    pair_t pair;
    memcpy(wrong, token.bytes, sizeof wrong);
    wrong[15] ^= 1;

    meet(&pair, wrong, token.bytes, confirm);
    CHECK(mb_secure_device_confirm(&pair.device, confirm, sizeof confirm, true, out) == MB_SECURE_ERR_CONFIRM,
          "wrong token");
    CHECK(is_wiped(&pair.device) && memcmp(out, untouched, sizeof out) == 0, "nothing left after a wrong token");
    CHECK(mb_secure_device_confirm(&pair.device, confirm, sizeof confirm, true, out) == MB_SECURE_ERR_STATE,
          "one try only");
    close_pair(&pair);

    meet(&pair, token.bytes, NULL, confirm);
    CHECK(mb_secure_device_confirm(&pair.device, confirm, sizeof confirm, true, out) == MB_SECURE_ERR_CONFIRM,
          "no token on the device");
    close_pair(&pair);

    meet(&pair, token.bytes, token.bytes, confirm);
    CHECK(mb_secure_device_confirm(&pair.device, confirm, sizeof confirm, false, out) == MB_SECURE_ERR_CONFIRM,
          "token expired in the meantime");
    close_pair(&pair);

    /* the confirmation of the app sent back as the one of the device */
    meet(&pair, token.bytes, token.bytes, confirm);
    confirm[0] = 0x23;
    CHECK(mb_secure_app_finish(&pair.app, confirm, sizeof confirm) == MB_SECURE_ERR_CONFIRM, "reflected");
    CHECK(is_wiped(&pair.app), "nothing left after a reflected confirmation");
    close_pair(&pair);

    /* made with a wrong token by the other library */
    mb_secure_request_t request;
    uint8_t hello[MB_SECURE_DEVICE_HELLO_SIZE];
    const blob_t app_hello = load("session/token_app_hello");
    const blob_t bad = load("session/token_app_confirm_wrong_token");
    mb_secure_init(&pair.device);
    use_private_key(&pair.device, "token", "device_private");
    CHECK(mb_secure_device_hello(&pair.device, app_hello.bytes, app_hello.length, &request) == MB_SECURE_OK &&
              mb_secure_device_answer(&pair.device, token.bytes, 16, hello) == MB_SECURE_OK &&
              mb_secure_device_confirm(&pair.device, bad.bytes, bad.length, true, out) == MB_SECURE_ERR_CONFIRM,
          "wrong token of the vector");
    mb_secure_close(&pair.device);
}

static mb_secure_status_t hello_status(const uint8_t *message, size_t length) {
    mb_secure_t device;
    mb_secure_request_t request;
    uint8_t out[MB_SECURE_DEVICE_HELLO_SIZE];
    const blob_t token = load("session/token_secret");
    mb_secure_init(&device);
    mb_secure_status_t status = mb_secure_device_hello(&device, message, length, &request);
    if (status == MB_SECURE_OK && request.auth == MB_SECURE_AUTH_TOKEN) {
        status = mb_secure_device_answer(&device, token.bytes, 16, out);
    }
    mb_secure_close(&device);
    return status;
}

static void check_bad_messages(void) {
    blob_t hello = load("session/token_app_hello");
    CHECK(hello_status(hello.bytes, hello.length) == MB_SECURE_OK, "good hello");
    for (size_t length = 0; length < hello.length; length++) {
        CHECK(hello_status(hello.bytes, length) == MB_SECURE_ERR_FORMAT, "cut hello");
    }
    CHECK(hello_status(hello.bytes, hello.length + 1) == MB_SECURE_ERR_FORMAT, "long hello");
    static const struct {
        size_t at;
        uint8_t value;
        mb_secure_status_t status;
        const char *name;
    } changes[] = {
        {0, 0x01, MB_SECURE_ERR_FORMAT, "type"},      {1, 2, MB_SECURE_ERR_VERSION, "version"},
        {2, 0, MB_SECURE_ERR_FORMAT, "auth 0"},       {2, 4, MB_SECURE_ERR_FORMAT, "auth 4"},
        {5, 1, MB_SECURE_ERR_FORMAT, "id of a token"}, {11, 2, MB_SECURE_ERR_FORMAT, "compressed point"},
    };
    for (size_t i = 0; i < sizeof changes / sizeof changes[0]; i++) {
        blob_t bad = hello;
        bad.bytes[changes[i].at] = changes[i].value;
        CHECK(hello_status(bad.bytes, bad.length) == changes[i].status, changes[i].name);
    }
    hello.bytes[hello.length - 1] ^= 1;
    CHECK(hello_status(hello.bytes, hello.length) == MB_SECURE_ERR_FORMAT, "point off the curve");
    memset(hello.bytes + 12, 0, 64);
    CHECK(hello_status(hello.bytes, hello.length) == MB_SECURE_ERR_FORMAT, "zero point");

    /* a changed hello of the device, and calls in the wrong order */
    const blob_t token = load("session/token_secret");
    pair_t pair;
    uint8_t app_hello[MB_SECURE_APP_HELLO_SIZE];
    uint8_t device_hello[MB_SECURE_DEVICE_HELLO_SIZE];
    uint8_t confirm[MB_SECURE_CONFIRM_SIZE] = {0};
    mb_secure_request_t request;
    mb_secure_init(&pair.app);
    mb_secure_init(&pair.device);
    CHECK(mb_secure_app_finish(&pair.app, confirm, sizeof confirm) == MB_SECURE_ERR_STATE &&
              mb_secure_device_answer(&pair.device, token.bytes, 16, device_hello) == MB_SECURE_ERR_STATE &&
              mb_secure_device_confirm(&pair.device, confirm, sizeof confirm, true, confirm) == MB_SECURE_ERR_STATE,
          "too early");
    CHECK(mb_secure_app_start(&pair.app, MB_SECURE_AUTH_TOKEN, NULL, token.bytes, 16, app_hello) == MB_SECURE_OK &&
              mb_secure_device_hello(&pair.device, app_hello, sizeof app_hello, &request) == MB_SECURE_OK &&
              mb_secure_device_answer(&pair.device, token.bytes, 16, device_hello) == MB_SECURE_OK,
          "start");
    CHECK(mb_secure_device_hello(&pair.device, app_hello, sizeof app_hello, &request) == MB_SECURE_ERR_STATE,
          "second hello");
    device_hello[66] ^= 1;
    CHECK(mb_secure_app_answer(&pair.app, device_hello, sizeof device_hello, confirm) == MB_SECURE_ERR_FORMAT &&
              is_wiped(&pair.app),
          "changed device hello");
    close_pair(&pair);

    mb_secure_init(&pair.app);
    CHECK(mb_secure_app_start(&pair.app, MB_SECURE_AUTH_TOKEN, NULL, token.bytes, 15, app_hello) ==
              MB_SECURE_ERR_FORMAT,
          "short token");
    mb_secure_init(&pair.app);
    CHECK(mb_secure_app_start(&pair.app, MB_SECURE_AUTH_LONG_TERM, NULL, token.bytes, 32, app_hello) ==
              MB_SECURE_ERR_FORMAT,
          "long-term key without id");
}

static void check_channel(void) {
    pair_t pair;
    pair_t next;
    uint8_t frame[256];
    uint8_t out[256];
    size_t frame_length = 0;
    size_t length = 0;
    const blob_t ping = load("ping");
    connect(&pair);
    connect(&next);
    CHECK(mb_secure_seal(&pair.app, ping.bytes, ping.length, frame, sizeof frame, &frame_length) == MB_SECURE_OK,
          "seal");
    CHECK(mb_secure_open(&next.device, frame, frame_length, out, sizeof out, &length) == MB_SECURE_ERR_TAG,
          "frame of an earlier session");
    for (size_t bit = 0; bit < 8 * frame_length; bit++) {
        frame[bit / 8] ^= (uint8_t)(1u << (bit % 8));
        CHECK(mb_secure_open(&pair.device, frame, frame_length, out, sizeof out, &length) != MB_SECURE_OK, "bit");
        frame[bit / 8] ^= (uint8_t)(1u << (bit % 8));
    }
    for (size_t cut = 0; cut < frame_length; cut++) {
        CHECK(mb_secure_open(&pair.device, frame, cut, out, sizeof out, &length) != MB_SECURE_OK, "cut frame");
    }
    CHECK(mb_secure_open(&pair.device, frame, frame_length, out, ping.length - 1, &length) == MB_SECURE_ERR_NO_SPACE,
          "small buffer");
    CHECK(mb_secure_open(&pair.device, frame, frame_length, out, sizeof out, &length) == MB_SECURE_OK &&
              length == ping.length && memcmp(out, ping.bytes, length) == 0,
          "good frame after the bad ones");
    CHECK(mb_secure_open(&pair.device, frame, frame_length, out, sizeof out, &length) == MB_SECURE_ERR_REPLAY,
          "replay");

    CHECK(mb_secure_seal(&pair.app, ping.bytes, 7, frame, sizeof frame, &frame_length) == MB_SECURE_ERR_FORMAT &&
              mb_secure_seal(&pair.app, ping.bytes, MB_SECURE_ENVELOPE_MAX + 1, frame, sizeof frame, &frame_length) ==
                  MB_SECURE_ERR_FORMAT &&
              mb_secure_seal(&pair.app, ping.bytes, ping.length, frame, ping.length + 24, &frame_length) ==
                  MB_SECURE_ERR_NO_SPACE,
          "seal limits");
    CHECK(pair.app.tx_next == 1, "a refused call does not take a counter");

    pair.app.tx_next = UINT64_MAX - 1;
    CHECK(mb_secure_seal(&pair.app, ping.bytes, ping.length, frame, sizeof frame, &frame_length) == MB_SECURE_OK &&
              mb_secure_open(&pair.device, frame, frame_length, out, sizeof out, &length) == MB_SECURE_OK,
          "last counter");
    CHECK(mb_secure_seal(&pair.app, ping.bytes, ping.length, frame, sizeof frame, &frame_length) ==
              MB_SECURE_ERR_COUNTER,
          "end of the counters");
    CHECK(is_wiped(&pair.app), "closed at the end of the counters");
    CHECK(mb_secure_seal(&pair.app, ping.bytes, ping.length, frame, sizeof frame, &frame_length) ==
              MB_SECURE_ERR_STATE,
          "closed");
    close_pair(&pair);
    close_pair(&next);
}

/* Every session gives its keys back, also after an error. */
/* Both sides get the key of the vectors, a bad key of the other side gives nothing. */
static void check_cable(void) {
    const char *const sides[] = {"app", "device"};
    const blob_t app_public = load("session/cable_app_public");
    const blob_t device_public = load("session/cable_device_public");
    const blob_t expected_key = load("session/cable_long_term_key");
    const blob_t expected_id = load("session/cable_long_term_id");
    uint8_t own[MB_SECURE_PUBLIC_KEY_SIZE];
    uint8_t id[MB_SECURE_KEY_ID_SIZE];
    uint8_t key[MB_SECURE_LONG_TERM_SIZE];
    for (size_t i = 0; i < 2; i++) {
        const blob_t *const mine = i == 0 ? &app_public : &device_public;
        mb_secure_t session;
        mb_secure_init(&session);
        use_private_key(&session, "cable", i == 0 ? "app_private" : "device_private");
        uint32_t private_key = session.private_key;
        CHECK(mb_secure_cable_start(&private_key, own) == MB_SECURE_OK, sides[i]);
        CHECK(memcmp(own, mine->bytes, sizeof own) == 0, sides[i]);
        CHECK(mb_secure_cable_finish(&private_key, i == 1, app_public.bytes, device_public.bytes, id, key) ==
                  MB_SECURE_OK,
              sides[i]);
        CHECK(memcmp(key, expected_key.bytes, sizeof key) == 0 && memcmp(id, expected_id.bytes, sizeof id) == 0,
              sides[i]);
        CHECK(private_key == 0, "private key gone");
        CHECK(mb_secure_cable_finish(&private_key, i == 1, app_public.bytes, device_public.bytes, id, key) ==
                  MB_SECURE_ERR_STATE,
              "pairing only once");
    }
    uint32_t private_key = 0;
    blob_t bad = app_public;
    bad.bytes[40] ^= 1;
    CHECK(mb_secure_cable_start(&private_key, own) == MB_SECURE_OK, "fresh key");
    CHECK(mb_secure_cable_finish(&private_key, true, bad.bytes, own, id, key) == MB_SECURE_ERR_FORMAT,
          "key off the curve");
    CHECK(private_key == 0, "private key gone after an error");
    CHECK(mb_secure_cable_start(&private_key, own) == MB_SECURE_OK, "fresh key");
    mb_secure_cable_cancel(&private_key);
    CHECK(private_key == 0, "cancelled");
}

static void check_no_key_left(void) {
    mbedtls_psa_stats_t stats;
    mbedtls_psa_get_stats(&stats);
    CHECK(stats.volatile_slots == 0, "keys left in PSA Crypto");
}

int main(void) {
    CHECK(psa_crypto_init() == PSA_SUCCESS, "psa_crypto_init");
    check_handshakes();
    check_frames();
    check_cable();
    check_wrong_secrets();
    check_bad_messages();
    check_channel();
    check_no_key_left();
    mbedtls_psa_crypto_free();
    if (g_failures != 0) {
        fprintf(stderr, "%d failure(s)\n", g_failures);
        return 1;
    }
    puts("ok");
    return 0;
}
