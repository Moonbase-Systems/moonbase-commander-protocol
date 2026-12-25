#pragma once

#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>

/* The encrypted session around the envelopes: docs/session.md has every byte.
 *
 * Device:  mb_secure_init, mb_secure_device_hello, mb_secure_device_answer, mb_secure_device_confirm
 * App:     mb_secure_init, mb_secure_app_start, mb_secure_app_answer, mb_secure_app_finish
 * Then both: mb_secure_seal and mb_secure_open, and mb_secure_close when the transport closes.
 *
 * A handshake message that is refused closes the session. A refused frame changes nothing.
 * No call logs. A session is for one task at a time: the caller holds the lock. */

#define MB_SECURE_VERSION 1u

#define MB_SECURE_PUBLIC_KEY_SIZE 65u /* 0x04, X, Y */
#define MB_SECURE_TOKEN_SIZE 16u      /* NFC token and QR secret */
#define MB_SECURE_LONG_TERM_SIZE 32u
#define MB_SECURE_KEY_ID_SIZE 8u
#define MB_SECURE_MAC_SIZE 32u

#define MB_SECURE_APP_HELLO_SIZE (3u + MB_SECURE_KEY_ID_SIZE + MB_SECURE_PUBLIC_KEY_SIZE)
#define MB_SECURE_DEVICE_HELLO_SIZE (2u + MB_SECURE_PUBLIC_KEY_SIZE)
#define MB_SECURE_CONFIRM_SIZE (1u + MB_SECURE_MAC_SIZE)

#define MB_SECURE_HEADER_SIZE 9u /* type, counter */
#define MB_SECURE_TAG_SIZE 16u
#define MB_SECURE_OVERHEAD (MB_SECURE_HEADER_SIZE + MB_SECURE_TAG_SIZE)
/* The content is one whole envelope: 8 bytes of header and up to 4096 of body. */
#define MB_SECURE_ENVELOPE_MIN 8u
#define MB_SECURE_ENVELOPE_MAX (8u + 4096u)
#define MB_SECURE_FRAME_MAX (MB_SECURE_OVERHEAD + MB_SECURE_ENVELOPE_MAX)

typedef enum {
    MB_SECURE_OK = 0,
    MB_SECURE_ERR_STATE = 1,    /* the call or the message does not belong to this moment */
    MB_SECURE_ERR_FORMAT = 2,   /* type, length, a reserved field or a public key off the curve */
    MB_SECURE_ERR_VERSION = 3,
    MB_SECURE_ERR_CONFIRM = 4,  /* the other side does not know the secret */
    MB_SECURE_ERR_REPLAY = 5,   /* counter not greater than the last accepted one */
    MB_SECURE_ERR_TAG = 6,      /* frame changed, or not from this session and direction */
    MB_SECURE_ERR_COUNTER = 7,  /* counters used up, the session is closed */
    MB_SECURE_ERR_NO_SPACE = 8,
    MB_SECURE_ERR_CRYPTO = 9,   /* PSA Crypto refused, e.g. no memory or an algorithm left out of the build */
} mb_secure_status_t;

typedef enum {
    MB_SECURE_AUTH_TOKEN = 1,     /* token of the NFC tag, 16 bytes */
    MB_SECURE_AUTH_LONG_TERM = 2, /* key of an earlier pairing, 32 bytes, named by its id */
    MB_SECURE_AUTH_QR = 3,        /* secret of the QR code, 16 bytes */
} mb_secure_auth_t;

/* What the app wants to be authenticated with. key_id is zero unless auth is LONG_TERM. */
typedef struct {
    mb_secure_auth_t auth;
    uint8_t key_id[MB_SECURE_KEY_ID_SIZE];
} mb_secure_request_t;

/* Private. Keys of the frames stay inside PSA Crypto, these are their identifiers. */
typedef struct {
    uint8_t state;
    uint8_t auth;
    bool refused;
    bool has_long_term;
    uint32_t private_key;
    uint32_t confirm_key;
    uint32_t tx_key;
    uint32_t rx_key;
    uint32_t tx_direction;
    uint32_t rx_direction;
    uint64_t tx_next;
    uint64_t rx_next;
    uint8_t secret[MB_SECURE_LONG_TERM_SIZE]; /* app: until the device answers; then the long-term key until taken */
    uint8_t transcript[MB_SECURE_APP_HELLO_SIZE + MB_SECURE_DEVICE_HELLO_SIZE];
} mb_secure_t;

/* For a new or a closed session. A live one has to be closed first, or its keys stay in PSA Crypto. */
void mb_secure_init(mb_secure_t *session);

/* Destroys the keys and wipes the state. Call it when the transport closes. Safe to repeat. */
void mb_secure_close(mb_secure_t *session);

bool mb_secure_is_open(const mb_secure_t *session);

/* ---- Device ---- */

/* Reads the first message of the app and tells which secret it asks for. */
mb_secure_status_t mb_secure_device_hello(mb_secure_t *session, const uint8_t *message, size_t length,
                                          mb_secure_request_t *request);

/* Writes the answer, MB_SECURE_DEVICE_HELLO_SIZE bytes. secret has MB_SECURE_TOKEN_SIZE or
 * MB_SECURE_LONG_TERM_SIZE bytes. Pass NULL when there is no valid secret: the answer looks the same and the
 * confirmation then fails, so the app does not learn which pairings exist. */
mb_secure_status_t mb_secure_device_answer(mb_secure_t *session, const uint8_t *secret, size_t secret_length,
                                           uint8_t out[MB_SECURE_DEVICE_HELLO_SIZE]);

/* Checks the confirmation of the app and writes the one of the device. The session is open after MB_SECURE_OK.
 * still_valid: whether the secret is valid now (token not used, not expired; pairing not removed).
 * The caller invalidates a token or a QR secret after this call, whatever the result. */
mb_secure_status_t mb_secure_device_confirm(mb_secure_t *session, const uint8_t *message, size_t length,
                                            bool still_valid, uint8_t out[MB_SECURE_CONFIRM_SIZE]);

/* ---- App ---- */

/* key_id only for MB_SECURE_AUTH_LONG_TERM, otherwise NULL. */
mb_secure_status_t mb_secure_app_start(mb_secure_t *session, mb_secure_auth_t auth, const uint8_t *key_id,
                                       const uint8_t *secret, size_t secret_length,
                                       uint8_t out[MB_SECURE_APP_HELLO_SIZE]);

mb_secure_status_t mb_secure_app_answer(mb_secure_t *session, const uint8_t *message, size_t length,
                                        uint8_t out[MB_SECURE_CONFIRM_SIZE]);

/* The session is open after MB_SECURE_OK. */
mb_secure_status_t mb_secure_app_finish(mb_secure_t *session, const uint8_t *message, size_t length);

/* ---- Pairing on the cable ----
 *
 * No session: the public keys go in PairingOffer, and both sides get the same long-term key for later sessions.
 * *private_key is 0 before the start. Afterwards it is a key in PSA Crypto until finish or cancel. */

mb_secure_status_t mb_secure_cable_start(uint32_t *private_key, uint8_t public_key[MB_SECURE_PUBLIC_KEY_SIZE]);

/* Both public keys, the own one included. MB_SECURE_ERR_FORMAT: the key of the other side is not on the curve. */
mb_secure_status_t mb_secure_cable_finish(uint32_t *private_key, bool is_device,
                                          const uint8_t app_public_key[MB_SECURE_PUBLIC_KEY_SIZE],
                                          const uint8_t device_public_key[MB_SECURE_PUBLIC_KEY_SIZE],
                                          uint8_t key_id[MB_SECURE_KEY_ID_SIZE],
                                          uint8_t key[MB_SECURE_LONG_TERM_SIZE]);

void mb_secure_cable_cancel(uint32_t *private_key);

/* ---- Both ---- */

/* The key for the next sessions. Only once, in an open session that began with a token or a QR secret. */
mb_secure_status_t mb_secure_take_long_term(mb_secure_t *session, uint8_t key_id[MB_SECURE_KEY_ID_SIZE],
                                            uint8_t key[MB_SECURE_LONG_TERM_SIZE]);

/* Encrypts one envelope. out needs length + MB_SECURE_OVERHEAD bytes and must not overlap envelope. */
mb_secure_status_t mb_secure_seal(mb_secure_t *session, const uint8_t *envelope, size_t length, uint8_t *out,
                                  size_t out_cap, size_t *out_length);

/* Checks and decrypts one frame. out needs length - MB_SECURE_OVERHEAD bytes and must not overlap frame.
 * Anything but MB_SECURE_OK: drop the frame without an answer. */
mb_secure_status_t mb_secure_open(mb_secure_t *session, const uint8_t *frame, size_t length, uint8_t *out,
                                  size_t out_cap, size_t *out_length);
