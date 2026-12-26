#pragma once

#include <stdint.h>

/* Signed firmware: docs/update.md. A signature is ECDSA P-256 with SHA-256 over this header and the image behind it. The device
 * makes the header again from TransferBegin, so an image can't be used as another type or version. Type 0 stands
 * for the list of changes of the version (ReleaseNotes). `oldest_allowed`: nobody goes back further from this version. */

#define MB_UPDATE_HEADER_SIZE 20u
#define MB_UPDATE_SIGNATURE_SIZE 64u /* r and s, 32 bytes each, big-endian */

void mb_update_header(uint8_t header[MB_UPDATE_HEADER_SIZE], uint8_t module_type, uint32_t fw_version, uint32_t length,
                      uint32_t oldest_allowed);
