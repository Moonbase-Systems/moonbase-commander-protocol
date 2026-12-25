#include "mb_commander_session/session.h"

#include <mbedtls/platform_util.h>
#include <psa/crypto.h>

#include <string.h>

#if !defined(PSA_WANT_ALG_ECDH) || !defined(PSA_WANT_ECC_SECP_R1_256) || !defined(PSA_WANT_ALG_HKDF) || \
    !defined(PSA_WANT_ALG_HMAC) || !defined(PSA_WANT_ALG_SHA_256) || !defined(PSA_WANT_ALG_GCM)
#error "the session needs ECDH on P-256, HKDF, HMAC, SHA-256 and AES-GCM in the configuration of PSA Crypto"
#endif

_Static_assert(sizeof(psa_key_id_t) == sizeof(uint32_t), "the header keeps key identifiers as uint32_t");

/* First byte of a message. None of them is 1, the first byte of an envelope in plaintext. */
enum {
    TYPE_APP_HELLO = 0x20,
    TYPE_DEVICE_HELLO = 0x21,
    TYPE_APP_CONFIRM = 0x22,
    TYPE_DEVICE_CONFIRM = 0x23,
    TYPE_FRAME = 0x40,
};

enum {
    STATE_CLOSED = 0,
    STATE_IDLE,
    STATE_DEVICE_SECRET,  /* hello of the app read, waits for the secret */
    STATE_DEVICE_CONFIRM, /* waits for the confirmation of the app */
    STATE_APP_HELLO,      /* waits for the hello of the device */
    STATE_APP_CONFIRM,    /* waits for the confirmation of the device */
    STATE_OPEN,
};

#define DIRECTION_TO_DEVICE 1u
#define DIRECTION_TO_APP 2u

#define ROLE_APP 'A'
#define ROLE_DEVICE 'U'

#define AES_KEY_BITS 128u
#define HMAC_KEY_BITS 256u
#define NONCE_SIZE 12u
#define SHARED_SECRET_SIZE 32u
#define TRANSCRIPT_SIZE (MB_SECURE_APP_HELLO_SIZE + MB_SECURE_DEVICE_HELLO_SIZE)

static const char LABEL_KEYS[] = "MBS1 KEYS";
static const char LABEL_LONG_TERM[] = "MBS1 LT";
static const char LABEL_CABLE[] = "MBS1 CABLE";

#define HKDF_SHA_256 PSA_ALG_HKDF(PSA_ALG_SHA_256)
#define HMAC_SHA_256 PSA_ALG_HMAC(PSA_ALG_SHA_256)

static void put_u32(uint8_t *p, uint32_t value) {
    for (int i = 0; i < 4; i++) {
        p[i] = (uint8_t)(value >> (8 * i));
    }
}

static void put_u64(uint8_t *p, uint64_t value) {
    for (int i = 0; i < 8; i++) {
        p[i] = (uint8_t)(value >> (8 * i));
    }
}

static uint64_t get_u64(const uint8_t *p) {
    uint64_t value = 0;
    for (int i = 7; i >= 0; i--) {
        value = (value << 8) | p[i];
    }
    return value;
}

static void destroy_key(uint32_t *key) {
    if (*key != 0) {
        (void)psa_destroy_key(*key);
        *key = 0;
    }
}

void mb_secure_init(mb_secure_t *session) {
    memset(session, 0, sizeof *session);
    session->state = STATE_IDLE;
}

void mb_secure_close(mb_secure_t *session) {
    destroy_key(&session->private_key);
    destroy_key(&session->confirm_key);
    destroy_key(&session->tx_key);
    destroy_key(&session->rx_key);
    mbedtls_platform_zeroize(session, sizeof *session);
}

bool mb_secure_is_open(const mb_secure_t *session) {
    return session->state == STATE_OPEN;
}

/* A handshake never goes on after an error. */
static mb_secure_status_t give_up(mb_secure_t *session, mb_secure_status_t status) {
    mb_secure_close(session);
    return status;
}

static uint8_t *app_hello_of(mb_secure_t *session) {
    return session->transcript;
}

static uint8_t *device_hello_of(mb_secure_t *session) {
    return session->transcript + MB_SECURE_APP_HELLO_SIZE;
}

static size_t secret_size(uint8_t auth) {
    return auth == MB_SECURE_AUTH_LONG_TERM ? MB_SECURE_LONG_TERM_SIZE : MB_SECURE_TOKEN_SIZE;
}

static bool auth_is_known(uint8_t auth) {
    return auth == MB_SECURE_AUTH_TOKEN || auth == MB_SECURE_AUTH_LONG_TERM || auth == MB_SECURE_AUTH_QR;
}

/* A fresh P-256 pair. The private key stays in PSA Crypto. */
static bool make_ephemeral(uint32_t *private_key, uint8_t public_key[MB_SECURE_PUBLIC_KEY_SIZE]) {
    if (psa_crypto_init() != PSA_SUCCESS) {
        return false;
    }
#ifdef MB_SECURE_TEST_HOOKS
    if (*private_key == 0)
#endif
    {
        psa_key_id_t key = 0;
        psa_key_attributes_t attributes = PSA_KEY_ATTRIBUTES_INIT;
        psa_set_key_type(&attributes, PSA_KEY_TYPE_ECC_KEY_PAIR(PSA_ECC_FAMILY_SECP_R1));
        psa_set_key_bits(&attributes, 256);
        psa_set_key_usage_flags(&attributes, PSA_KEY_USAGE_DERIVE);
        psa_set_key_algorithm(&attributes, PSA_ALG_ECDH);
        if (psa_generate_key(&attributes, &key) != PSA_SUCCESS) {
            return false;
        }
        *private_key = key;
    }
    size_t length = 0;
    return psa_export_public_key(*private_key, public_key, MB_SECURE_PUBLIC_KEY_SIZE, &length) == PSA_SUCCESS &&
           length == MB_SECURE_PUBLIC_KEY_SIZE;
}

/* ECDH. The result is a key for HKDF. The private key is gone afterwards, whatever the result. */
static mb_secure_status_t agree(uint32_t *private_key, const uint8_t *peer_public_key, psa_key_id_t *shared) {
    uint8_t bytes[SHARED_SECRET_SIZE];
    size_t length = 0;
    psa_status_t status = psa_raw_key_agreement(PSA_ALG_ECDH, *private_key, peer_public_key, MB_SECURE_PUBLIC_KEY_SIZE,
                                                bytes, sizeof bytes, &length);
    destroy_key(private_key);
    if (status != PSA_SUCCESS || length != sizeof bytes) {
        mbedtls_platform_zeroize(bytes, sizeof bytes);
        return status == PSA_ERROR_INVALID_ARGUMENT ? MB_SECURE_ERR_FORMAT : MB_SECURE_ERR_CRYPTO;
    }
    psa_key_attributes_t attributes = PSA_KEY_ATTRIBUTES_INIT;
    psa_set_key_type(&attributes, PSA_KEY_TYPE_DERIVE);
    psa_set_key_usage_flags(&attributes, PSA_KEY_USAGE_DERIVE);
    psa_set_key_algorithm(&attributes, HKDF_SHA_256);
    status = psa_import_key(&attributes, bytes, sizeof bytes, shared);
    mbedtls_platform_zeroize(bytes, sizeof bytes);
    return status == PSA_SUCCESS ? MB_SECURE_OK : MB_SECURE_ERR_CRYPTO;
}

/* HKDF-SHA-256 up to the point where the output can be read. info = label || transcript. */
static psa_status_t hkdf_begin(psa_key_derivation_operation_t *operation, psa_key_id_t shared, const uint8_t *salt,
                               size_t salt_length, const char *label, const uint8_t *transcript,
                               size_t transcript_length) {
    uint8_t info[sizeof LABEL_CABLE + TRANSCRIPT_SIZE];
    const size_t label_length = strlen(label);
    memcpy(info, label, label_length);
    memcpy(info + label_length, transcript, transcript_length);

    psa_status_t status = psa_key_derivation_setup(operation, HKDF_SHA_256);
    if (status == PSA_SUCCESS) {
        status = psa_key_derivation_input_bytes(operation, PSA_KEY_DERIVATION_INPUT_SALT, salt, salt_length);
    }
    if (status == PSA_SUCCESS) {
        status = psa_key_derivation_input_key(operation, PSA_KEY_DERIVATION_INPUT_SECRET, shared);
    }
    if (status == PSA_SUCCESS) {
        status = psa_key_derivation_input_bytes(operation, PSA_KEY_DERIVATION_INPUT_INFO, info,
                                                label_length + transcript_length);
    }
    return status;
}

static psa_status_t output_key(psa_key_derivation_operation_t *operation, psa_key_type_t type, size_t bits,
                               psa_key_usage_t usage, psa_algorithm_t algorithm, uint32_t *out) {
    psa_key_id_t key = 0;
    psa_key_attributes_t attributes = PSA_KEY_ATTRIBUTES_INIT;
    psa_set_key_type(&attributes, type);
    psa_set_key_bits(&attributes, bits);
    psa_set_key_usage_flags(&attributes, usage);
    psa_set_key_algorithm(&attributes, algorithm);
    const psa_status_t status = psa_key_derivation_output_key(&attributes, operation, &key);
    if (status == PSA_SUCCESS) {
        *out = key;
    }
    return status;
}

/* ECDH, then HKDF with the secret as salt. The private key is gone afterwards, whatever the result. */
static mb_secure_status_t derive_keys(mb_secure_t *session, const uint8_t *peer_public_key, const uint8_t *secret,
                                      size_t secret_length, bool is_device) {
    psa_key_id_t shared = 0;
    const mb_secure_status_t agreed = agree(&session->private_key, peer_public_key, &shared);
    if (agreed != MB_SECURE_OK) {
        return agreed;
    }

    /* One output of 64 bytes, cut in order: device to app, app to device, confirmation. */
    uint32_t *const to_app = is_device ? &session->tx_key : &session->rx_key;
    uint32_t *const to_device = is_device ? &session->rx_key : &session->tx_key;
    const psa_key_usage_t to_app_usage = is_device ? PSA_KEY_USAGE_ENCRYPT : PSA_KEY_USAGE_DECRYPT;
    const psa_key_usage_t to_device_usage = is_device ? PSA_KEY_USAGE_DECRYPT : PSA_KEY_USAGE_ENCRYPT;
    session->tx_direction = is_device ? DIRECTION_TO_APP : DIRECTION_TO_DEVICE;
    session->rx_direction = is_device ? DIRECTION_TO_DEVICE : DIRECTION_TO_APP;

    psa_key_derivation_operation_t operation = PSA_KEY_DERIVATION_OPERATION_INIT;
    psa_status_t status = hkdf_begin(&operation, shared, secret, secret_length, LABEL_KEYS, session->transcript,
                                     sizeof session->transcript);
    if (status == PSA_SUCCESS) {
        status = output_key(&operation, PSA_KEY_TYPE_AES, AES_KEY_BITS, to_app_usage, PSA_ALG_GCM, to_app);
    }
    if (status == PSA_SUCCESS) {
        status = output_key(&operation, PSA_KEY_TYPE_AES, AES_KEY_BITS, to_device_usage, PSA_ALG_GCM, to_device);
    }
    if (status == PSA_SUCCESS) {
        status = output_key(&operation, PSA_KEY_TYPE_HMAC, HMAC_KEY_BITS,
                            PSA_KEY_USAGE_SIGN_MESSAGE | PSA_KEY_USAGE_VERIFY_MESSAGE, HMAC_SHA_256,
                            &session->confirm_key);
    }
    (void)psa_key_derivation_abort(&operation);

    /* secret may point into session->secret, so it is read for the last time before the write. */
    uint8_t long_term[MB_SECURE_LONG_TERM_SIZE] = {0};
    const bool pairing = session->auth != MB_SECURE_AUTH_LONG_TERM;
    if (status == PSA_SUCCESS && pairing) {
        operation = psa_key_derivation_operation_init();
        status = hkdf_begin(&operation, shared, secret, secret_length, LABEL_LONG_TERM, session->transcript,
                            sizeof session->transcript);
        if (status == PSA_SUCCESS) {
            status = psa_key_derivation_output_bytes(&operation, long_term, sizeof long_term);
        }
        (void)psa_key_derivation_abort(&operation);
    }
    (void)psa_destroy_key(shared);
    mbedtls_platform_zeroize(session->secret, sizeof session->secret);
    if (status == PSA_SUCCESS && pairing) {
        memcpy(session->secret, long_term, sizeof long_term);
        session->has_long_term = true;
    }
    mbedtls_platform_zeroize(long_term, sizeof long_term);
    return status == PSA_SUCCESS ? MB_SECURE_OK : MB_SECURE_ERR_CRYPTO;
}

/* HMAC input: role || transcript. The role keeps one confirmation from serving as the other. */
static void confirm_input(const mb_secure_t *session, char role, uint8_t *input) {
    input[0] = (uint8_t)role;
    memcpy(input + 1, session->transcript, sizeof session->transcript);
}

static mb_secure_status_t write_confirm(const mb_secure_t *session, uint8_t type, char role,
                                        uint8_t out[MB_SECURE_CONFIRM_SIZE]) {
    uint8_t input[1 + sizeof session->transcript];
    size_t length = 0;
    confirm_input(session, role, input);
    out[0] = type;
    const psa_status_t status = psa_mac_compute(session->confirm_key, HMAC_SHA_256, input, sizeof input, out + 1,
                                                MB_SECURE_MAC_SIZE, &length);
    return status == PSA_SUCCESS && length == MB_SECURE_MAC_SIZE ? MB_SECURE_OK : MB_SECURE_ERR_CRYPTO;
}

/* psa_mac_verify compares in constant time. */
static mb_secure_status_t check_confirm(const mb_secure_t *session, uint8_t type, char role, const uint8_t *message,
                                        size_t length) {
    uint8_t input[1 + sizeof session->transcript];
    if (message == NULL || length != MB_SECURE_CONFIRM_SIZE || message[0] != type) {
        return MB_SECURE_ERR_FORMAT;
    }
    confirm_input(session, role, input);
    const psa_status_t status =
        psa_mac_verify(session->confirm_key, HMAC_SHA_256, input, sizeof input, message + 1, MB_SECURE_MAC_SIZE);
    if (status == PSA_ERROR_INVALID_SIGNATURE) {
        return MB_SECURE_ERR_CONFIRM;
    }
    return status == PSA_SUCCESS ? MB_SECURE_OK : MB_SECURE_ERR_CRYPTO;
}

static void become_open(mb_secure_t *session) {
    destroy_key(&session->confirm_key);
    session->tx_next = 0;
    session->rx_next = 0;
    session->state = STATE_OPEN;
}

mb_secure_status_t mb_secure_device_hello(mb_secure_t *session, const uint8_t *message, size_t length,
                                          mb_secure_request_t *request) {
    static const uint8_t no_id[MB_SECURE_KEY_ID_SIZE] = {0};
    if (session->state != STATE_IDLE) {
        return MB_SECURE_ERR_STATE;
    }
    if (message == NULL || request == NULL || length != MB_SECURE_APP_HELLO_SIZE || message[0] != TYPE_APP_HELLO) {
        return give_up(session, MB_SECURE_ERR_FORMAT);
    }
    if (message[1] != MB_SECURE_VERSION) {
        return give_up(session, MB_SECURE_ERR_VERSION);
    }
    const uint8_t auth = message[2];
    const uint8_t *key_id = message + 3;
    if (!auth_is_known(auth) || message[3 + MB_SECURE_KEY_ID_SIZE] != 0x04 ||
        (auth != MB_SECURE_AUTH_LONG_TERM && memcmp(key_id, no_id, sizeof no_id) != 0)) {
        return give_up(session, MB_SECURE_ERR_FORMAT);
    }
    memcpy(app_hello_of(session), message, MB_SECURE_APP_HELLO_SIZE);
    session->auth = auth;
    session->state = STATE_DEVICE_SECRET;
    request->auth = (mb_secure_auth_t)auth;
    memcpy(request->key_id, key_id, MB_SECURE_KEY_ID_SIZE);
    return MB_SECURE_OK;
}

mb_secure_status_t mb_secure_device_answer(mb_secure_t *session, const uint8_t *secret, size_t secret_length,
                                           uint8_t out[MB_SECURE_DEVICE_HELLO_SIZE]) {
    uint8_t random[MB_SECURE_LONG_TERM_SIZE];
    if (session->state != STATE_DEVICE_SECRET) {
        return MB_SECURE_ERR_STATE;
    }
    if (secret != NULL && secret_length != secret_size(session->auth)) {
        return give_up(session, MB_SECURE_ERR_FORMAT);
    }
    uint8_t *hello = device_hello_of(session);
    hello[0] = TYPE_DEVICE_HELLO;
    hello[1] = MB_SECURE_VERSION;
    if (!make_ephemeral(&session->private_key, hello + 2)) {
        return give_up(session, MB_SECURE_ERR_CRYPTO);
    }
    if (secret == NULL) {
        session->refused = true;
        secret_length = secret_size(session->auth);
        if (psa_generate_random(random, sizeof random) != PSA_SUCCESS) {
            return give_up(session, MB_SECURE_ERR_CRYPTO);
        }
    }
    const mb_secure_status_t status = derive_keys(session, app_hello_of(session) + 3 + MB_SECURE_KEY_ID_SIZE,
                                                  secret != NULL ? secret : random, secret_length, true);
    mbedtls_platform_zeroize(random, sizeof random);
    if (status != MB_SECURE_OK) {
        return give_up(session, status);
    }
    memcpy(out, hello, MB_SECURE_DEVICE_HELLO_SIZE);
    session->state = STATE_DEVICE_CONFIRM;
    return MB_SECURE_OK;
}

mb_secure_status_t mb_secure_device_confirm(mb_secure_t *session, const uint8_t *message, size_t length,
                                            bool still_valid, uint8_t out[MB_SECURE_CONFIRM_SIZE]) {
    if (session->state != STATE_DEVICE_CONFIRM) {
        return MB_SECURE_ERR_STATE;
    }
    mb_secure_status_t status = check_confirm(session, TYPE_APP_CONFIRM, ROLE_APP, message, length);
    if (status == MB_SECURE_OK && (session->refused || !still_valid)) {
        status = MB_SECURE_ERR_CONFIRM;
    }
    if (status == MB_SECURE_OK) {
        status = write_confirm(session, TYPE_DEVICE_CONFIRM, ROLE_DEVICE, out);
    }
    if (status != MB_SECURE_OK) {
        return give_up(session, status);
    }
    become_open(session);
    return MB_SECURE_OK;
}

mb_secure_status_t mb_secure_app_start(mb_secure_t *session, mb_secure_auth_t auth, const uint8_t *key_id,
                                       const uint8_t *secret, size_t secret_length,
                                       uint8_t out[MB_SECURE_APP_HELLO_SIZE]) {
    if (session->state != STATE_IDLE) {
        return MB_SECURE_ERR_STATE;
    }
    if (!auth_is_known((uint8_t)auth) || secret == NULL || secret_length != secret_size((uint8_t)auth) ||
        (key_id != NULL) != (auth == MB_SECURE_AUTH_LONG_TERM)) {
        return give_up(session, MB_SECURE_ERR_FORMAT);
    }
    uint8_t *hello = app_hello_of(session);
    hello[0] = TYPE_APP_HELLO;
    hello[1] = MB_SECURE_VERSION;
    hello[2] = (uint8_t)auth;
    if (key_id != NULL) {
        memcpy(hello + 3, key_id, MB_SECURE_KEY_ID_SIZE);
    }
    if (!make_ephemeral(&session->private_key, hello + 3 + MB_SECURE_KEY_ID_SIZE)) {
        return give_up(session, MB_SECURE_ERR_CRYPTO);
    }
    memcpy(session->secret, secret, secret_length);
    session->auth = (uint8_t)auth;
    memcpy(out, hello, MB_SECURE_APP_HELLO_SIZE);
    session->state = STATE_APP_HELLO;
    return MB_SECURE_OK;
}

mb_secure_status_t mb_secure_app_answer(mb_secure_t *session, const uint8_t *message, size_t length,
                                        uint8_t out[MB_SECURE_CONFIRM_SIZE]) {
    if (session->state != STATE_APP_HELLO) {
        return MB_SECURE_ERR_STATE;
    }
    if (message == NULL || length != MB_SECURE_DEVICE_HELLO_SIZE || message[0] != TYPE_DEVICE_HELLO) {
        return give_up(session, MB_SECURE_ERR_FORMAT);
    }
    if (message[1] != MB_SECURE_VERSION) {
        return give_up(session, MB_SECURE_ERR_VERSION);
    }
    if (message[2] != 0x04) {
        return give_up(session, MB_SECURE_ERR_FORMAT);
    }
    memcpy(device_hello_of(session), message, MB_SECURE_DEVICE_HELLO_SIZE);
    mb_secure_status_t status =
        derive_keys(session, message + 2, session->secret, secret_size(session->auth), false);
    if (status == MB_SECURE_OK) {
        status = write_confirm(session, TYPE_APP_CONFIRM, ROLE_APP, out);
    }
    if (status != MB_SECURE_OK) {
        return give_up(session, status);
    }
    session->state = STATE_APP_CONFIRM;
    return MB_SECURE_OK;
}

mb_secure_status_t mb_secure_app_finish(mb_secure_t *session, const uint8_t *message, size_t length) {
    if (session->state != STATE_APP_CONFIRM) {
        return MB_SECURE_ERR_STATE;
    }
    const mb_secure_status_t status = check_confirm(session, TYPE_DEVICE_CONFIRM, ROLE_DEVICE, message, length);
    if (status != MB_SECURE_OK) {
        return give_up(session, status);
    }
    become_open(session);
    return MB_SECURE_OK;
}

/* The id of a long-term key: the beginning of its SHA-256. */
static bool name_key(const uint8_t key[MB_SECURE_LONG_TERM_SIZE], uint8_t key_id[MB_SECURE_KEY_ID_SIZE]) {
    uint8_t digest[PSA_HASH_LENGTH(PSA_ALG_SHA_256)];
    size_t length = 0;
    if (psa_hash_compute(PSA_ALG_SHA_256, key, MB_SECURE_LONG_TERM_SIZE, digest, sizeof digest, &length) !=
        PSA_SUCCESS) {
        return false;
    }
    memcpy(key_id, digest, MB_SECURE_KEY_ID_SIZE);
    return true;
}

mb_secure_status_t mb_secure_take_long_term(mb_secure_t *session, uint8_t key_id[MB_SECURE_KEY_ID_SIZE],
                                            uint8_t key[MB_SECURE_LONG_TERM_SIZE]) {
    if (session->state != STATE_OPEN || !session->has_long_term) {
        return MB_SECURE_ERR_STATE;
    }
    if (!name_key(session->secret, key_id)) {
        return MB_SECURE_ERR_CRYPTO;
    }
    memcpy(key, session->secret, MB_SECURE_LONG_TERM_SIZE);
    mbedtls_platform_zeroize(session->secret, sizeof session->secret);
    session->has_long_term = false;
    return MB_SECURE_OK;
}

mb_secure_status_t mb_secure_cable_start(uint32_t *private_key, uint8_t public_key[MB_SECURE_PUBLIC_KEY_SIZE]) {
    if (make_ephemeral(private_key, public_key)) {
        return MB_SECURE_OK;
    }
    destroy_key(private_key);
    return MB_SECURE_ERR_CRYPTO;
}

mb_secure_status_t mb_secure_cable_finish(uint32_t *private_key, bool is_device,
                                          const uint8_t app_public_key[MB_SECURE_PUBLIC_KEY_SIZE],
                                          const uint8_t device_public_key[MB_SECURE_PUBLIC_KEY_SIZE],
                                          uint8_t key_id[MB_SECURE_KEY_ID_SIZE],
                                          uint8_t key[MB_SECURE_LONG_TERM_SIZE]) {
    uint8_t transcript[2 * MB_SECURE_PUBLIC_KEY_SIZE];
    psa_key_id_t shared = 0;
    if (*private_key == 0) {
        return MB_SECURE_ERR_STATE;
    }
    const mb_secure_status_t agreed = agree(private_key, is_device ? app_public_key : device_public_key, &shared);
    if (agreed != MB_SECURE_OK) {
        return agreed;
    }
    memcpy(transcript, app_public_key, MB_SECURE_PUBLIC_KEY_SIZE);
    memcpy(transcript + MB_SECURE_PUBLIC_KEY_SIZE, device_public_key, MB_SECURE_PUBLIC_KEY_SIZE);
    psa_key_derivation_operation_t operation = PSA_KEY_DERIVATION_OPERATION_INIT;
    psa_status_t status =
        hkdf_begin(&operation, shared, (const uint8_t *)"", 0, LABEL_CABLE, transcript, sizeof transcript);
    if (status == PSA_SUCCESS) {
        status = psa_key_derivation_output_bytes(&operation, key, MB_SECURE_LONG_TERM_SIZE);
    }
    (void)psa_key_derivation_abort(&operation);
    (void)psa_destroy_key(shared);
    if (status != PSA_SUCCESS || !name_key(key, key_id)) {
        mbedtls_platform_zeroize(key, MB_SECURE_LONG_TERM_SIZE);
        return MB_SECURE_ERR_CRYPTO;
    }
    return MB_SECURE_OK;
}

void mb_secure_cable_cancel(uint32_t *private_key) {
    destroy_key(private_key);
}

static void build_nonce(uint8_t nonce[NONCE_SIZE], uint32_t direction, uint64_t counter) {
    put_u32(nonce, direction);
    put_u64(nonce + 4, counter);
}

mb_secure_status_t mb_secure_seal(mb_secure_t *session, const uint8_t *envelope, size_t length, uint8_t *out,
                                  size_t out_cap, size_t *out_length) {
    uint8_t nonce[NONCE_SIZE];
    size_t written = 0;
    if (session->state != STATE_OPEN) {
        return MB_SECURE_ERR_STATE;
    }
    if (envelope == NULL || out == NULL || out_length == NULL || length < MB_SECURE_ENVELOPE_MIN ||
        length > MB_SECURE_ENVELOPE_MAX) {
        return MB_SECURE_ERR_FORMAT;
    }
    if (out_cap < length + MB_SECURE_OVERHEAD) {
        return MB_SECURE_ERR_NO_SPACE;
    }
    /* UINT64_MAX is never sent, so tx_next never wraps. */
    if (session->tx_next == UINT64_MAX) {
        return give_up(session, MB_SECURE_ERR_COUNTER);
    }
    /* Taken before the encryption: after an error the counter is skipped, never used again. */
    const uint64_t counter = session->tx_next++;
    out[0] = TYPE_FRAME;
    put_u64(out + 1, counter);
    build_nonce(nonce, session->tx_direction, counter);
    if (psa_aead_encrypt(session->tx_key, PSA_ALG_GCM, nonce, sizeof nonce, out, MB_SECURE_HEADER_SIZE, envelope,
                         length, out + MB_SECURE_HEADER_SIZE, length + MB_SECURE_TAG_SIZE, &written) != PSA_SUCCESS) {
        return MB_SECURE_ERR_CRYPTO;
    }
    *out_length = MB_SECURE_HEADER_SIZE + written;
    return MB_SECURE_OK;
}

mb_secure_status_t mb_secure_open(mb_secure_t *session, const uint8_t *frame, size_t length, uint8_t *out,
                                  size_t out_cap, size_t *out_length) {
    uint8_t nonce[NONCE_SIZE];
    size_t written = 0;
    if (session->state != STATE_OPEN) {
        return MB_SECURE_ERR_STATE;
    }
    if (frame == NULL || out == NULL || out_length == NULL ||
        length < MB_SECURE_OVERHEAD + MB_SECURE_ENVELOPE_MIN || length > MB_SECURE_FRAME_MAX ||
        frame[0] != TYPE_FRAME) {
        return MB_SECURE_ERR_FORMAT;
    }
    if (out_cap < length - MB_SECURE_OVERHEAD) {
        return MB_SECURE_ERR_NO_SPACE;
    }
    const uint64_t counter = get_u64(frame + 1);
    if (counter < session->rx_next || counter == UINT64_MAX) {
        return MB_SECURE_ERR_REPLAY;
    }
    build_nonce(nonce, session->rx_direction, counter);
    const psa_status_t status =
        psa_aead_decrypt(session->rx_key, PSA_ALG_GCM, nonce, sizeof nonce, frame, MB_SECURE_HEADER_SIZE,
                         frame + MB_SECURE_HEADER_SIZE, length - MB_SECURE_HEADER_SIZE, out, out_cap, &written);
    if (status != PSA_SUCCESS) {
        /* Nothing unauthenticated leaves this function, whichever driver did the work. */
        mbedtls_platform_zeroize(out, length - MB_SECURE_OVERHEAD);
        return status == PSA_ERROR_INVALID_SIGNATURE ? MB_SECURE_ERR_TAG : MB_SECURE_ERR_CRYPTO;
    }
    /* Only a good tag moves the counter, or one forged frame would block all the later ones. */
    session->rx_next = counter + 1;
    *out_length = written;
    return MB_SECURE_OK;
}
