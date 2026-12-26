#include "mb_commander_protocol/update.h"

#include <string.h>

static void put32(uint8_t *out, uint32_t value) {
    for (int i = 0; i < 4; i++) {
        out[i] = (uint8_t)(value >> (8 * i));
    }
}

void mb_update_header(uint8_t header[MB_UPDATE_HEADER_SIZE], uint8_t module_type, uint32_t fw_version, uint32_t length,
                      uint32_t oldest_allowed) {
    memcpy(header, "MBFW\x02", 5);
    header[5] = module_type;
    header[6] = header[7] = 0;
    put32(header + 8, fw_version);
    put32(header + 12, length);
    put32(header + 16, oldest_allowed);
}
