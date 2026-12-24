#include "mb_commander_protocol/transfer.h"

uint32_t mb_crc32(uint32_t crc, const uint8_t *data, size_t len) {
    crc = ~crc;
    for (size_t i = 0; i < len; i++) {
        crc ^= data[i];
        for (int bit = 0; bit < 8; bit++) {
            crc = (crc & 1u) != 0 ? (crc >> 1) ^ 0xEDB88320u : crc >> 1;
        }
    }
    return ~crc;
}

void mb_transfer_begin(mb_transfer_t *transfer, uint16_t id, uint32_t total, uint32_t crc32) {
    *transfer = (mb_transfer_t){.active = true, .id = id, .total = total, .expected_crc = crc32};
}

mb_transfer_part_t mb_transfer_part(mb_transfer_t *transfer, uint16_t id, uint32_t offset, const uint8_t *data,
                                    uint16_t len) {
    if (!transfer->active || transfer->id != id) {
        return MB_TRANSFER_UNKNOWN;
    }
    if (offset > transfer->total || len > transfer->total - offset) {
        transfer->active = false;
        return MB_TRANSFER_TOO_LONG;
    }
    if (offset < transfer->received) {
        return MB_TRANSFER_DUPLICATE;
    }
    if (offset > transfer->received) {
        return MB_TRANSFER_GAP;
    }
    transfer->crc = mb_crc32(transfer->crc, data, len);
    transfer->received += len;
    return MB_TRANSFER_ACCEPTED;
}

mb_status_t mb_transfer_finish(mb_transfer_t *transfer) {
    if (!transfer->active) {
        return MB_ERR_BAD_LENGTH;
    }
    transfer->active = false;
    if (transfer->received != transfer->total) {
        return MB_ERR_TRUNCATED;
    }
    return transfer->crc == transfer->expected_crc ? MB_OK : MB_ERR_BAD_CRC;
}
