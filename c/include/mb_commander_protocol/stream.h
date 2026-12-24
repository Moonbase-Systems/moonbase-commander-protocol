#pragma once

#include "mb_commander_protocol/envelope.h"

#include <stdbool.h>

/* Cuts a byte stream (USB CDC) into envelopes. After a damaged header or a bad
 * CRC it drops one byte and looks for the next frame, so one broken frame never
 * blocks the link. The caller owns the buffer. */

#define MB_STREAM_IDLE_MS 200u
#define MB_STREAM_BUFFER_SIZE (MB_ENVELOPE_HEADER_SIZE + MB_ENVELOPE_MAX_BODY)

typedef struct {
    uint8_t *buffer; /* MB_STREAM_BUFFER_SIZE bytes */
    size_t used;
    uint32_t bad_crc;
    uint32_t skipped; /* bytes dropped while looking for a frame */
} mb_stream_t;

/* body is valid only during the call. */
typedef void (*mb_stream_frame_cb)(void *context, uint8_t flags, uint16_t seq, const uint8_t *body, uint16_t body_len);

void mb_stream_init(mb_stream_t *stream, uint8_t *buffer);
void mb_stream_push(mb_stream_t *stream, const uint8_t *data, size_t len, mb_stream_frame_cb on_frame, void *context);

/* Call when no byte came for MB_STREAM_IDLE_MS. Noise can look like the header of a long frame and hide the
 * good frames behind it; this finds them and empties the buffer. */
void mb_stream_idle(mb_stream_t *stream, mb_stream_frame_cb on_frame, void *context);
