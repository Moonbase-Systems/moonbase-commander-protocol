#include "mb_commander_protocol/midi.h"

#include "protocol.pb.h"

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

static bool fill_note(mb_midi_event_t *out, uint8_t note, bool down) {
    return down ? fill(out, MB_MIDI_NOTE_ON, note, 127) : fill(out, MB_MIDI_NOTE_OFF, note, 0);
}

bool mb_midi_map_key(uint8_t index, bool down, mb_midi_event_t *out) {
    return index <= MB_MIDI_KEY_MAX && fill_note(out, (uint8_t)(MB_MIDI_KEY_NOTE_BASE + index), down);
}

bool mb_midi_map_core_key(uint8_t index, bool down, mb_midi_event_t *out) {
    return index <= MB_MIDI_CORE_KEY_MAX && fill_note(out, (uint8_t)(MB_MIDI_CORE_KEY_NOTE_BASE + index), down);
}

bool mb_midi_map_encoder_deck_key(uint8_t index, bool down, mb_midi_event_t *out) {
    return index <= MB_MIDI_ENCODER_DECK_KEY_MAX && fill_note(out, (uint8_t)(MB_MIDI_ENCODER_DECK_KEY_NOTE_BASE + index), down);
}

bool mb_midi_is_device_action(int action_kind) {
    switch (action_kind) {
    case moonbase_commander_v1_ActionKind_ACTION_KIND_PROFILE:
    case moonbase_commander_v1_ActionKind_ACTION_KIND_PROFILE_NEXT:
    case moonbase_commander_v1_ActionKind_ACTION_KIND_KEY_PAGE:
    case moonbase_commander_v1_ActionKind_ACTION_KIND_KEY_PAGE_NEXT:
    case moonbase_commander_v1_ActionKind_ACTION_KIND_ENCODER_BANK_NEXT:
    case moonbase_commander_v1_ActionKind_ACTION_KIND_SESSION_LAYOUT:
    case moonbase_commander_v1_ActionKind_ACTION_KIND_SCREEN_VIEW:
    case moonbase_commander_v1_ActionKind_ACTION_KIND_BRIGHTNESS:
    case moonbase_commander_v1_ActionKind_ACTION_KIND_BRIGHTNESS_AUTO_TOGGLE:
        return true;
    default:
        return false;
    }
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
