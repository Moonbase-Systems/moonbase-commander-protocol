#include "mb_commander_protocol/stream.h"

#include <string.h>

void mb_stream_init(mb_stream_t *stream, uint8_t *buffer) {
    memset(stream, 0, sizeof *stream);
    stream->buffer = buffer;
}

/* Takes every whole frame from the start of the buffer and moves the rest down. With `idle` nothing more is
 * coming, so an unfinished frame is not a frame and the search goes on behind its first byte. */
static void drain(mb_stream_t *stream, bool idle, mb_stream_frame_cb on_frame, void *context) {
    size_t at = 0;
    while (stream->used - at >= MB_ENVELOPE_HEADER_SIZE) {
        const uint8_t *frame = stream->buffer + at;
        const uint16_t body_len = (uint16_t)(frame[4] | ((uint16_t)frame[5] << 8));
        const bool header_ok = frame[0] == MB_ENVELOPE_VERSION && (frame[1] & (uint8_t)~MB_FLAG_RAW) == 0 &&
                               body_len <= MB_ENVELOPE_MAX_BODY;
        if (!header_ok) {
            at++;
            stream->skipped++;
            continue;
        }
        const size_t total = (size_t)MB_ENVELOPE_HEADER_SIZE + body_len;
        if (stream->used - at < total) {
            if (!idle) {
                break;
            }
            at++;
            stream->skipped++;
            continue;
        }
        uint8_t version = 0;
        uint8_t flags = 0;
        uint16_t seq = 0;
        const uint8_t *body = NULL;
        uint16_t len = 0;
        if (mb_envelope_decode(frame, total, &version, &flags, &seq, &body, &len) != MB_OK) {
            stream->bad_crc++;
            stream->skipped++;
            at++;
            continue;
        }
        on_frame(context, flags, seq, body, len);
        at += total;
    }
    if (idle) {
        stream->skipped += (uint32_t)(stream->used - at);
        at = stream->used;
    }
    if (at != 0) {
        stream->used -= at;
        memmove(stream->buffer, stream->buffer + at, stream->used);
    }
}

void mb_stream_push(mb_stream_t *stream, const uint8_t *data, size_t len, mb_stream_frame_cb on_frame, void *context) {
    while (len != 0) {
        size_t part = MB_STREAM_BUFFER_SIZE - stream->used;
        if (part > len) {
            part = len;
        }
        memcpy(stream->buffer + stream->used, data, part);
        stream->used += part;
        data += part;
        len -= part;
        drain(stream, false, on_frame, context);
    }
}

void mb_stream_idle(mb_stream_t *stream, mb_stream_frame_cb on_frame, void *context) {
    drain(stream, true, on_frame, context);
}
