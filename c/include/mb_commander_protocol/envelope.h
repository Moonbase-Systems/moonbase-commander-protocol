#pragma once

#include <stddef.h>
#include <stdint.h>

/* Wire envelope. Protobuf lives in the body when MB_FLAG_RAW is clear.
 * Layout and CRC: docs/envelope.md. */

#define MB_ENVELOPE_VERSION 1u
#define MB_FLAG_RAW 0x01u
#define MB_ENVELOPE_HEADER_SIZE 8u
#define MB_ENVELOPE_MAX_BODY 4096u

typedef enum {
    MB_OK = 0,
    MB_ERR_TRUNCATED = 1,
    MB_ERR_BAD_VERSION = 2,
    MB_ERR_BAD_CRC = 3,
    MB_ERR_BAD_LENGTH = 4,
    MB_ERR_NO_SPACE = 5,
} mb_status_t;

uint16_t mb_crc16_ccitt(const uint8_t *data, size_t len);

mb_status_t mb_envelope_encode(uint8_t *out, size_t out_cap, size_t *out_len, uint8_t flags,
                               uint16_t seq, const uint8_t *body, uint16_t body_len);

/* body points into `in`. `in_len` must be exactly one frame. */
mb_status_t mb_envelope_decode(const uint8_t *in, size_t in_len, uint8_t *version, uint8_t *flags,
                               uint16_t *seq, const uint8_t **body, uint16_t *body_len);

/* RAW body: uint16 transfer_id, uint16 zero, uint32 offset (little-endian), then payload bytes. */
#define MB_RAW_HEADER_SIZE 8u

mb_status_t mb_raw_body_encode(uint8_t *out, size_t out_cap, size_t *out_len, uint16_t transfer_id, uint32_t offset,
                               const uint8_t *data, uint16_t data_len);

mb_status_t mb_raw_body_decode(const uint8_t *body, uint16_t body_len, uint16_t *transfer_id, uint32_t *offset,
                               const uint8_t **data, uint16_t *data_len);
