#include "mb_commander_protocol/envelope.h"

#include <string.h>

static uint16_t crc_update(uint16_t crc, const uint8_t *data, size_t len) {
    for (size_t i = 0; i < len; i++) {
        crc ^= (uint16_t)data[i] << 8;
        for (int bit = 0; bit < 8; bit++) {
            if ((crc & 0x8000u) != 0) {
                crc = (uint16_t)((crc << 1) ^ 0x1021u);
            } else {
                crc = (uint16_t)(crc << 1);
            }
        }
    }
    return crc;
}

uint16_t mb_crc16_ccitt(const uint8_t *data, size_t len) {
    return crc_update(0xFFFFu, data, len);
}

static void write_u16(uint8_t *p, uint16_t value) {
    p[0] = (uint8_t)value;
    p[1] = (uint8_t)(value >> 8);
}

static uint16_t read_u16(const uint8_t *p) {
    return (uint16_t)p[0] | ((uint16_t)p[1] << 8);
}

static void write_u32(uint8_t *p, uint32_t value) {
    p[0] = (uint8_t)value;
    p[1] = (uint8_t)(value >> 8);
    p[2] = (uint8_t)(value >> 16);
    p[3] = (uint8_t)(value >> 24);
}

static uint32_t read_u32(const uint8_t *p) {
    return (uint32_t)p[0] | ((uint32_t)p[1] << 8) | ((uint32_t)p[2] << 16) | ((uint32_t)p[3] << 24);
}

mb_status_t mb_envelope_encode(uint8_t *out, size_t out_cap, size_t *out_len, uint8_t flags,
                               uint16_t seq, const uint8_t *body, uint16_t body_len) {
    if (out == NULL || out_len == NULL || (body == NULL && body_len != 0)) {
        return MB_ERR_BAD_LENGTH;
    }
    if ((flags & (uint8_t)~MB_FLAG_RAW) != 0 || body_len > MB_ENVELOPE_MAX_BODY) {
        return MB_ERR_BAD_LENGTH;
    }
    const size_t total = (size_t)MB_ENVELOPE_HEADER_SIZE + body_len;
    if (out_cap < total) {
        return MB_ERR_NO_SPACE;
    }

    out[0] = MB_ENVELOPE_VERSION;
    out[1] = flags;
    write_u16(out + 2, seq);
    write_u16(out + 4, body_len);
    if (body_len != 0) {
        memcpy(out + MB_ENVELOPE_HEADER_SIZE, body, body_len);
    }

    uint16_t crc = crc_update(0xFFFFu, out, 6);
    crc = crc_update(crc, out + MB_ENVELOPE_HEADER_SIZE, body_len);
    write_u16(out + 6, crc);
    *out_len = total;
    return MB_OK;
}

mb_status_t mb_envelope_decode(const uint8_t *in, size_t in_len, uint8_t *version, uint8_t *flags,
                               uint16_t *seq, const uint8_t **body, uint16_t *body_len) {
    if (in == NULL || version == NULL || flags == NULL || seq == NULL || body == NULL || body_len == NULL) {
        return MB_ERR_BAD_LENGTH;
    }
    if (in_len < MB_ENVELOPE_HEADER_SIZE) {
        return MB_ERR_TRUNCATED;
    }

    const uint8_t ver = in[0];
    const uint8_t fl = in[1];
    const uint16_t len = read_u16(in + 4);
    if (ver != MB_ENVELOPE_VERSION || (fl & (uint8_t)~MB_FLAG_RAW) != 0) {
        return MB_ERR_BAD_VERSION;
    }
    if (len > MB_ENVELOPE_MAX_BODY) {
        return MB_ERR_BAD_LENGTH;
    }
    const size_t total = (size_t)MB_ENVELOPE_HEADER_SIZE + len;
    if (in_len < total) {
        return MB_ERR_TRUNCATED;
    }
    if (in_len != total) {
        return MB_ERR_BAD_LENGTH;
    }

    uint16_t crc = crc_update(0xFFFFu, in, 6);
    crc = crc_update(crc, in + MB_ENVELOPE_HEADER_SIZE, len);
    if (crc != read_u16(in + 6)) {
        return MB_ERR_BAD_CRC;
    }

    *version = ver;
    *flags = fl;
    *seq = read_u16(in + 2);
    *body = in + MB_ENVELOPE_HEADER_SIZE;
    *body_len = len;
    return MB_OK;
}

mb_status_t mb_raw_body_encode(uint8_t *out, size_t out_cap, size_t *out_len, uint16_t transfer_id, uint32_t offset,
                               const uint8_t *data, uint16_t data_len) {
    if (out == NULL || out_len == NULL || (data == NULL && data_len != 0)) {
        return MB_ERR_BAD_LENGTH;
    }
    const size_t total = (size_t)MB_RAW_HEADER_SIZE + data_len;
    if (total > MB_ENVELOPE_MAX_BODY) {
        return MB_ERR_BAD_LENGTH;
    }
    if (out_cap < total) {
        return MB_ERR_NO_SPACE;
    }
    write_u16(out, transfer_id);
    write_u16(out + 2, 0);
    write_u32(out + 4, offset);
    if (data_len != 0) {
        memcpy(out + MB_RAW_HEADER_SIZE, data, data_len);
    }
    *out_len = total;
    return MB_OK;
}

mb_status_t mb_raw_body_decode(const uint8_t *body, uint16_t body_len, uint16_t *transfer_id, uint32_t *offset,
                               const uint8_t **data, uint16_t *data_len) {
    if (body == NULL || transfer_id == NULL || offset == NULL || data == NULL || data_len == NULL) {
        return MB_ERR_BAD_LENGTH;
    }
    if (body_len < MB_RAW_HEADER_SIZE || read_u16(body + 2) != 0) {
        return MB_ERR_BAD_LENGTH;
    }
    *transfer_id = read_u16(body);
    *offset = read_u32(body + 4);
    *data = body + MB_RAW_HEADER_SIZE;
    *data_len = (uint16_t)(body_len - MB_RAW_HEADER_SIZE);
    return MB_OK;
}
