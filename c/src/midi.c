#include "mb_commander_protocol/midi.h"

#include <stddef.h>

static bool fill(mb_midi_event_t *out, mb_midi_kind_t kind, uint8_t number, uint8_t value) {
    if (out == NULL) {
        return false;
    }
    out->kind = kind;
    out->channel = 0;
    out->number = number;
    out->value = value;
    return true;
}

bool mb_midi_map_key(uint8_t index, bool down, mb_midi_event_t *out) {
    if (index > MB_MIDI_KEY_MAX) {
        return false;
    }
    if (down) {
        return fill(out, MB_MIDI_NOTE_ON, (uint8_t)(MB_MIDI_KEY_NOTE_BASE + index), 127);
    }
    return fill(out, MB_MIDI_NOTE_OFF, (uint8_t)(MB_MIDI_KEY_NOTE_BASE + index), 0);
}

bool mb_midi_map_encoder(uint8_t index, uint8_t value, mb_midi_event_t *out) {
    if (index > MB_MIDI_ENCODER_MAX || value > 127) {
        return false;
    }
    return fill(out, MB_MIDI_CC, (uint8_t)(MB_MIDI_ENCODER_CC_BASE + index), value);
}

bool mb_midi_map_fader(uint8_t index, uint16_t position, mb_midi_event_t *out) {
    if (index > MB_MIDI_FADER_MAX || position > MB_MIDI_FADER_POSITION_MAX) {
        return false;
    }
    return fill(out, MB_MIDI_CC, (uint8_t)(MB_MIDI_FADER_CC_BASE + index), (uint8_t)(position >> 7));
}
