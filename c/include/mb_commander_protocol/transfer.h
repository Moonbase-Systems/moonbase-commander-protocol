#pragma once

#include "mb_commander_protocol/envelope.h"

#include <stdbool.h>

/* Receiver of one transfer (TransferBegin, RAW frames, TransferEnd). It checks
 * the order, the length and the CRC-32. Where the bytes go is up to the caller. */

/* CRC-32/ISO-HDLC, the one of zlib and PNG. Start with 0 and feed the parts in order. */
uint32_t mb_crc32(uint32_t crc, const uint8_t *data, size_t len);

typedef struct {
    bool active;
    uint16_t id;
    uint32_t total;
    uint32_t received;
    uint32_t expected_crc;
    uint32_t crc;
} mb_transfer_t;

typedef enum {
    MB_TRANSFER_ACCEPTED = 0,  /* write the bytes and move on */
    MB_TRANSFER_DUPLICATE = 1, /* already received, ignore the bytes */
    MB_TRANSFER_GAP = 2,       /* a part is missing, report TransferProgress with `received` */
    MB_TRANSFER_UNKNOWN = 3,   /* another transfer_id, or none is active */
    MB_TRANSFER_TOO_LONG = 4,  /* past total_length, the transfer is over */
} mb_transfer_part_t;

void mb_transfer_begin(mb_transfer_t *transfer, uint16_t id, uint32_t total, uint32_t crc32);
mb_transfer_part_t mb_transfer_part(mb_transfer_t *transfer, uint16_t id, uint32_t offset, const uint8_t *data,
                                    uint16_t len);

/* Closes the transfer. MB_OK only when every byte is here and the CRC-32 agrees. */
mb_status_t mb_transfer_finish(mb_transfer_t *transfer);
