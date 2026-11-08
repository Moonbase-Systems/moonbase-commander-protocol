#pragma once

#include <stdbool.h>
#include <stdint.h>

/* Lossy projection of three event kinds onto MIDI. Everything else stays off
 * this path. The table lives in docs/modes.md. */

#define MB_MIDI_KEY_NOTE_BASE 36u
#define MB_MIDI_ENCODER_CC_BASE 16u
#define MB_MIDI_FADER_CC_BASE 32u
#define MB_MIDI_KEY_MAX 8u
#define MB_MIDI_ENCODER_MAX 15u
#define MB_MIDI_FADER_MAX 7u
#define MB_MIDI_FADER_POSITION_MAX 16383u

typedef enum {
    MB_MIDI_NONE = 0,
    MB_MIDI_NOTE_ON = 1,
    MB_MIDI_NOTE_OFF = 2,
    MB_MIDI_CC = 3,
} mb_midi_kind_t;

typedef struct {
    mb_midi_kind_t kind;
    uint8_t channel;
    uint8_t number;
    uint8_t value;
} mb_midi_event_t;

bool mb_midi_map_key(uint8_t index, bool down, mb_midi_event_t *out);
bool mb_midi_map_encoder(uint8_t index, uint8_t value, mb_midi_event_t *out);
bool mb_midi_map_fader(uint8_t index, uint16_t position, mb_midi_event_t *out);
