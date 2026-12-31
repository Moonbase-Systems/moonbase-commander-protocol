// This is a generated file - do not edit.
//
// Generated from protocol.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

class Role extends $pb.ProtobufEnum {
  static const Role ROLE_UNSPECIFIED =
      Role._(0, _omitEnumNames ? '' : 'ROLE_UNSPECIFIED');
  static const Role ROLE_CORE = Role._(1, _omitEnumNames ? '' : 'ROLE_CORE');
  static const Role ROLE_DECK = Role._(2, _omitEnumNames ? '' : 'ROLE_DECK');

  static const $core.List<Role> values = <Role>[
    ROLE_UNSPECIFIED,
    ROLE_CORE,
    ROLE_DECK,
  ];

  static final $core.List<Role?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static Role? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const Role._(super.value, super.name);
}

class ModuleType extends $pb.ProtobufEnum {
  static const ModuleType MODULE_TYPE_UNSPECIFIED =
      ModuleType._(0, _omitEnumNames ? '' : 'MODULE_TYPE_UNSPECIFIED');
  static const ModuleType MODULE_TYPE_CORE =
      ModuleType._(1, _omitEnumNames ? '' : 'MODULE_TYPE_CORE');
  static const ModuleType MODULE_TYPE_DECK =
      ModuleType._(2, _omitEnumNames ? '' : 'MODULE_TYPE_DECK');
  static const ModuleType MODULE_TYPE_STRIP_MASTER =
      ModuleType._(3, _omitEnumNames ? '' : 'MODULE_TYPE_STRIP_MASTER');
  static const ModuleType MODULE_TYPE_STRIP_CHANNEL =
      ModuleType._(4, _omitEnumNames ? '' : 'MODULE_TYPE_STRIP_CHANNEL');
  static const ModuleType MODULE_TYPE_ENCODER_DECK =
      ModuleType._(5, _omitEnumNames ? '' : 'MODULE_TYPE_ENCODER_DECK');
  static const ModuleType MODULE_TYPE_BAY =
      ModuleType._(6, _omitEnumNames ? '' : 'MODULE_TYPE_BAY');

  static const $core.List<ModuleType> values = <ModuleType>[
    MODULE_TYPE_UNSPECIFIED,
    MODULE_TYPE_CORE,
    MODULE_TYPE_DECK,
    MODULE_TYPE_STRIP_MASTER,
    MODULE_TYPE_STRIP_CHANNEL,
    MODULE_TYPE_ENCODER_DECK,
    MODULE_TYPE_BAY,
  ];

  static final $core.List<ModuleType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 6);
  static ModuleType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ModuleType._(super.value, super.name);
}

class Edge extends $pb.ProtobufEnum {
  static const Edge EDGE_UNSPECIFIED =
      Edge._(0, _omitEnumNames ? '' : 'EDGE_UNSPECIFIED');
  static const Edge EDGE_LEFT = Edge._(1, _omitEnumNames ? '' : 'EDGE_LEFT');
  static const Edge EDGE_RIGHT = Edge._(2, _omitEnumNames ? '' : 'EDGE_RIGHT');

  static const $core.List<Edge> values = <Edge>[
    EDGE_UNSPECIFIED,
    EDGE_LEFT,
    EDGE_RIGHT,
  ];

  static final $core.List<Edge?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static Edge? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const Edge._(super.value, super.name);
}

class ModuleState extends $pb.ProtobufEnum {
  static const ModuleState MODULE_STATE_UNSPECIFIED =
      ModuleState._(0, _omitEnumNames ? '' : 'MODULE_STATE_UNSPECIFIED');
  static const ModuleState MODULE_STATE_STARTING =
      ModuleState._(1, _omitEnumNames ? '' : 'MODULE_STATE_STARTING');
  static const ModuleState MODULE_STATE_READY =
      ModuleState._(2, _omitEnumNames ? '' : 'MODULE_STATE_READY');
  static const ModuleState MODULE_STATE_LIMITED =
      ModuleState._(3, _omitEnumNames ? '' : 'MODULE_STATE_LIMITED');
  static const ModuleState MODULE_STATE_UPDATING =
      ModuleState._(4, _omitEnumNames ? '' : 'MODULE_STATE_UPDATING');
  static const ModuleState MODULE_STATE_INCOMPATIBLE =
      ModuleState._(5, _omitEnumNames ? '' : 'MODULE_STATE_INCOMPATIBLE');
  static const ModuleState MODULE_STATE_OVER_LIMIT =
      ModuleState._(6, _omitEnumNames ? '' : 'MODULE_STATE_OVER_LIMIT');
  static const ModuleState MODULE_STATE_FAULT =
      ModuleState._(7, _omitEnumNames ? '' : 'MODULE_STATE_FAULT');
  static const ModuleState MODULE_STATE_DETACHED =
      ModuleState._(8, _omitEnumNames ? '' : 'MODULE_STATE_DETACHED');

  static const $core.List<ModuleState> values = <ModuleState>[
    MODULE_STATE_UNSPECIFIED,
    MODULE_STATE_STARTING,
    MODULE_STATE_READY,
    MODULE_STATE_LIMITED,
    MODULE_STATE_UPDATING,
    MODULE_STATE_INCOMPATIBLE,
    MODULE_STATE_OVER_LIMIT,
    MODULE_STATE_FAULT,
    MODULE_STATE_DETACHED,
  ];

  static final $core.List<ModuleState?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 8);
  static ModuleState? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ModuleState._(super.value, super.name);
}

class ControlKind extends $pb.ProtobufEnum {
  static const ControlKind CONTROL_KIND_UNSPECIFIED =
      ControlKind._(0, _omitEnumNames ? '' : 'CONTROL_KIND_UNSPECIFIED');
  static const ControlKind CONTROL_KIND_KEY =
      ControlKind._(1, _omitEnumNames ? '' : 'CONTROL_KIND_KEY');
  static const ControlKind CONTROL_KIND_ENCODER =
      ControlKind._(2, _omitEnumNames ? '' : 'CONTROL_KIND_ENCODER');
  static const ControlKind CONTROL_KIND_FADER =
      ControlKind._(3, _omitEnumNames ? '' : 'CONTROL_KIND_FADER');

  static const $core.List<ControlKind> values = <ControlKind>[
    CONTROL_KIND_UNSPECIFIED,
    CONTROL_KIND_KEY,
    CONTROL_KIND_ENCODER,
    CONTROL_KIND_FADER,
  ];

  static final $core.List<ControlKind?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static ControlKind? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ControlKind._(super.value, super.name);
}

class ModuleFault extends $pb.ProtobufEnum {
  static const ModuleFault MODULE_FAULT_UNSPECIFIED =
      ModuleFault._(0, _omitEnumNames ? '' : 'MODULE_FAULT_UNSPECIFIED');
  static const ModuleFault MODULE_FAULT_FADER_STALL =
      ModuleFault._(1, _omitEnumNames ? '' : 'MODULE_FAULT_FADER_STALL');
  static const ModuleFault MODULE_FAULT_BUS_ERRORS =
      ModuleFault._(2, _omitEnumNames ? '' : 'MODULE_FAULT_BUS_ERRORS');
  static const ModuleFault MODULE_FAULT_BAY_FUSE =
      ModuleFault._(3, _omitEnumNames ? '' : 'MODULE_FAULT_BAY_FUSE');
  static const ModuleFault MODULE_FAULT_EDGE_OVERCURRENT =
      ModuleFault._(4, _omitEnumNames ? '' : 'MODULE_FAULT_EDGE_OVERCURRENT');
  static const ModuleFault MODULE_FAULT_EDGE_BUS_STUCK =
      ModuleFault._(5, _omitEnumNames ? '' : 'MODULE_FAULT_EDGE_BUS_STUCK');
  static const ModuleFault MODULE_FAULT_ADDRESS_CONFLICT =
      ModuleFault._(6, _omitEnumNames ? '' : 'MODULE_FAULT_ADDRESS_CONFLICT');
  static const ModuleFault MODULE_FAULT_FADER_MISSING =
      ModuleFault._(7, _omitEnumNames ? '' : 'MODULE_FAULT_FADER_MISSING');
  static const ModuleFault MODULE_FAULT_FADER_VERSION =
      ModuleFault._(8, _omitEnumNames ? '' : 'MODULE_FAULT_FADER_VERSION');

  static const $core.List<ModuleFault> values = <ModuleFault>[
    MODULE_FAULT_UNSPECIFIED,
    MODULE_FAULT_FADER_STALL,
    MODULE_FAULT_BUS_ERRORS,
    MODULE_FAULT_BAY_FUSE,
    MODULE_FAULT_EDGE_OVERCURRENT,
    MODULE_FAULT_EDGE_BUS_STUCK,
    MODULE_FAULT_ADDRESS_CONFLICT,
    MODULE_FAULT_FADER_MISSING,
    MODULE_FAULT_FADER_VERSION,
  ];

  static final $core.List<ModuleFault?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 8);
  static ModuleFault? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ModuleFault._(super.value, super.name);
}

class LinkMode extends $pb.ProtobufEnum {
  static const LinkMode LINK_MODE_UNSPECIFIED =
      LinkMode._(0, _omitEnumNames ? '' : 'LINK_MODE_UNSPECIFIED');
  static const LinkMode LINK_MODE_USB_MIDI =
      LinkMode._(1, _omitEnumNames ? '' : 'LINK_MODE_USB_MIDI');
  static const LinkMode LINK_MODE_USB_SERIAL =
      LinkMode._(2, _omitEnumNames ? '' : 'LINK_MODE_USB_SERIAL');
  static const LinkMode LINK_MODE_WIFI =
      LinkMode._(3, _omitEnumNames ? '' : 'LINK_MODE_WIFI');
  static const LinkMode LINK_MODE_BLUETOOTH =
      LinkMode._(4, _omitEnumNames ? '' : 'LINK_MODE_BLUETOOTH');

  static const $core.List<LinkMode> values = <LinkMode>[
    LINK_MODE_UNSPECIFIED,
    LINK_MODE_USB_MIDI,
    LINK_MODE_USB_SERIAL,
    LINK_MODE_WIFI,
    LINK_MODE_BLUETOOTH,
  ];

  static final $core.List<LinkMode?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static LinkMode? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const LinkMode._(super.value, super.name);
}

/// What a device can do beyond the first messages. An older program leaves out a field that it does not know, so the host looks
/// here before it offers one of these.
class Feature extends $pb.ProtobufEnum {
  static const Feature FEATURE_UNSPECIFIED =
      Feature._(0, _omitEnumNames ? '' : 'FEATURE_UNSPECIFIED');

  /// FactoryReset.decks
  static const Feature FEATURE_RESET_DECKS =
      Feature._(1, _omitEnumNames ? '' : 'FEATURE_RESET_DECKS');

  /// FirmwareGoBack
  static const Feature FEATURE_GO_BACK =
      Feature._(2, _omitEnumNames ? '' : 'FEATURE_GO_BACK');

  /// TourStart
  static const Feature FEATURE_TOUR_START =
      Feature._(3, _omitEnumNames ? '' : 'FEATURE_TOUR_START');

  /// LockChange
  static const Feature FEATURE_LOCK_CHANGE =
      Feature._(4, _omitEnumNames ? '' : 'FEATURE_LOCK_CHANGE');

  /// DemoControl, and DemoState.faders
  static const Feature FEATURE_DEMO_CONTROL =
      Feature._(5, _omitEnumNames ? '' : 'FEATURE_DEMO_CONTROL');

  /// LockCodeStatus: with a lock set, the device asks for its code before FactoryReset, FirmwareGoBack and PairingRemove
  static const Feature FEATURE_LOCK_CODE =
      Feature._(6, _omitEnumNames ? '' : 'FEATURE_LOCK_CODE');

  static const $core.List<Feature> values = <Feature>[
    FEATURE_UNSPECIFIED,
    FEATURE_RESET_DECKS,
    FEATURE_GO_BACK,
    FEATURE_TOUR_START,
    FEATURE_LOCK_CHANGE,
    FEATURE_DEMO_CONTROL,
    FEATURE_LOCK_CODE,
  ];

  static final $core.List<Feature?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 6);
  static Feature? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const Feature._(super.value, super.name);
}

class ResultCode extends $pb.ProtobufEnum {
  static const ResultCode RESULT_CODE_UNSPECIFIED =
      ResultCode._(0, _omitEnumNames ? '' : 'RESULT_CODE_UNSPECIFIED');
  static const ResultCode RESULT_CODE_OK =
      ResultCode._(1, _omitEnumNames ? '' : 'RESULT_CODE_OK');
  static const ResultCode RESULT_CODE_BAD_LENGTH =
      ResultCode._(2, _omitEnumNames ? '' : 'RESULT_CODE_BAD_LENGTH');
  static const ResultCode RESULT_CODE_BAD_CRC =
      ResultCode._(3, _omitEnumNames ? '' : 'RESULT_CODE_BAD_CRC');
  static const ResultCode RESULT_CODE_UNKNOWN_MESSAGE =
      ResultCode._(4, _omitEnumNames ? '' : 'RESULT_CODE_UNKNOWN_MESSAGE');
  static const ResultCode RESULT_CODE_BAD_VERSION =
      ResultCode._(5, _omitEnumNames ? '' : 'RESULT_CODE_BAD_VERSION');
  static const ResultCode RESULT_CODE_NOT_ALLOWED =
      ResultCode._(6, _omitEnumNames ? '' : 'RESULT_CODE_NOT_ALLOWED');
  static const ResultCode RESULT_CODE_NOT_FOUND =
      ResultCode._(7, _omitEnumNames ? '' : 'RESULT_CODE_NOT_FOUND');
  static const ResultCode RESULT_CODE_NO_SPACE =
      ResultCode._(8, _omitEnumNames ? '' : 'RESULT_CODE_NO_SPACE');
  static const ResultCode RESULT_CODE_BUSY =
      ResultCode._(9, _omitEnumNames ? '' : 'RESULT_CODE_BUSY');
  static const ResultCode RESULT_CODE_CONFLICT =
      ResultCode._(10, _omitEnumNames ? '' : 'RESULT_CODE_CONFLICT');
  static const ResultCode RESULT_CODE_BAD_VALUE =
      ResultCode._(11, _omitEnumNames ? '' : 'RESULT_CODE_BAD_VALUE');
  static const ResultCode RESULT_CODE_ON_AIR =
      ResultCode._(12, _omitEnumNames ? '' : 'RESULT_CODE_ON_AIR');
  static const ResultCode RESULT_CODE_FAILED =
      ResultCode._(13, _omitEnumNames ? '' : 'RESULT_CODE_FAILED');
  static const ResultCode RESULT_CODE_ABORTED =
      ResultCode._(14, _omitEnumNames ? '' : 'RESULT_CODE_ABORTED');

  /// Older than the oldest version that the device still takes.
  static const ResultCode RESULT_CODE_TOO_OLD =
      ResultCode._(15, _omitEnumNames ? '' : 'RESULT_CODE_TOO_OLD');

  /// The shop mode is on, the device is locked, or it asks for the code of its lock: LockCodeStatus, or PairingStatus for an offer.
  static const ResultCode RESULT_CODE_LOCKED =
      ResultCode._(16, _omitEnumNames ? '' : 'RESULT_CODE_LOCKED');

  static const $core.List<ResultCode> values = <ResultCode>[
    RESULT_CODE_UNSPECIFIED,
    RESULT_CODE_OK,
    RESULT_CODE_BAD_LENGTH,
    RESULT_CODE_BAD_CRC,
    RESULT_CODE_UNKNOWN_MESSAGE,
    RESULT_CODE_BAD_VERSION,
    RESULT_CODE_NOT_ALLOWED,
    RESULT_CODE_NOT_FOUND,
    RESULT_CODE_NO_SPACE,
    RESULT_CODE_BUSY,
    RESULT_CODE_CONFLICT,
    RESULT_CODE_BAD_VALUE,
    RESULT_CODE_ON_AIR,
    RESULT_CODE_FAILED,
    RESULT_CODE_ABORTED,
    RESULT_CODE_TOO_OLD,
    RESULT_CODE_LOCKED,
  ];

  static final $core.List<ResultCode?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 16);
  static ResultCode? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ResultCode._(super.value, super.name);
}

class RequestKind extends $pb.ProtobufEnum {
  static const RequestKind REQUEST_KIND_UNSPECIFIED =
      RequestKind._(0, _omitEnumNames ? '' : 'REQUEST_KIND_UNSPECIFIED');
  static const RequestKind REQUEST_KIND_INVENTORY =
      RequestKind._(1, _omitEnumNames ? '' : 'REQUEST_KIND_INVENTORY');
  static const RequestKind REQUEST_KIND_PROFILE_LIST =
      RequestKind._(2, _omitEnumNames ? '' : 'REQUEST_KIND_PROFILE_LIST');
  static const RequestKind REQUEST_KIND_SETTINGS =
      RequestKind._(3, _omitEnumNames ? '' : 'REQUEST_KIND_SETTINGS');
  static const RequestKind REQUEST_KIND_KEY_FILE_LIST =
      RequestKind._(4, _omitEnumNames ? '' : 'REQUEST_KIND_KEY_FILE_LIST');
  static const RequestKind REQUEST_KIND_WIFI_SCAN =
      RequestKind._(5, _omitEnumNames ? '' : 'REQUEST_KIND_WIFI_SCAN');
  static const RequestKind REQUEST_KIND_WIFI_STATUS =
      RequestKind._(6, _omitEnumNames ? '' : 'REQUEST_KIND_WIFI_STATUS');
  static const RequestKind REQUEST_KIND_PAIRING_LIST =
      RequestKind._(7, _omitEnumNames ? '' : 'REQUEST_KIND_PAIRING_LIST');
  static const RequestKind REQUEST_KIND_DIAGNOSTICS =
      RequestKind._(8, _omitEnumNames ? '' : 'REQUEST_KIND_DIAGNOSTICS');
  static const RequestKind REQUEST_KIND_POWER =
      RequestKind._(9, _omitEnumNames ? '' : 'REQUEST_KIND_POWER');
  static const RequestKind REQUEST_KIND_VERSIONS =
      RequestKind._(10, _omitEnumNames ? '' : 'REQUEST_KIND_VERSIONS');
  static const RequestKind REQUEST_KIND_LOG =
      RequestKind._(11, _omitEnumNames ? '' : 'REQUEST_KIND_LOG');
  static const RequestKind REQUEST_KIND_DEMO =
      RequestKind._(12, _omitEnumNames ? '' : 'REQUEST_KIND_DEMO');

  /// In the shop mode or with a lock on the device, NOT_ALLOWED without both.
  static const RequestKind REQUEST_KIND_UNLOCK_CHALLENGE =
      RequestKind._(13, _omitEnumNames ? '' : 'REQUEST_KIND_UNLOCK_CHALLENGE');
  static const RequestKind REQUEST_KIND_LOCK =
      RequestKind._(14, _omitEnumNames ? '' : 'REQUEST_KIND_LOCK');

  static const $core.List<RequestKind> values = <RequestKind>[
    REQUEST_KIND_UNSPECIFIED,
    REQUEST_KIND_INVENTORY,
    REQUEST_KIND_PROFILE_LIST,
    REQUEST_KIND_SETTINGS,
    REQUEST_KIND_KEY_FILE_LIST,
    REQUEST_KIND_WIFI_SCAN,
    REQUEST_KIND_WIFI_STATUS,
    REQUEST_KIND_PAIRING_LIST,
    REQUEST_KIND_DIAGNOSTICS,
    REQUEST_KIND_POWER,
    REQUEST_KIND_VERSIONS,
    REQUEST_KIND_LOG,
    REQUEST_KIND_DEMO,
    REQUEST_KIND_UNLOCK_CHALLENGE,
    REQUEST_KIND_LOCK,
  ];

  static final $core.List<RequestKind?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 14);
  static RequestKind? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const RequestKind._(super.value, super.name);
}

class KeyUiState extends $pb.ProtobufEnum {
  static const KeyUiState KEY_UI_STATE_UNSPECIFIED =
      KeyUiState._(0, _omitEnumNames ? '' : 'KEY_UI_STATE_UNSPECIFIED');
  static const KeyUiState KEY_UI_STATE_IDLE =
      KeyUiState._(1, _omitEnumNames ? '' : 'KEY_UI_STATE_IDLE');
  static const KeyUiState KEY_UI_STATE_ACTIVE =
      KeyUiState._(2, _omitEnumNames ? '' : 'KEY_UI_STATE_ACTIVE');
  static const KeyUiState KEY_UI_STATE_DISABLED =
      KeyUiState._(3, _omitEnumNames ? '' : 'KEY_UI_STATE_DISABLED');
  static const KeyUiState KEY_UI_STATE_WARNING =
      KeyUiState._(4, _omitEnumNames ? '' : 'KEY_UI_STATE_WARNING');
  static const KeyUiState KEY_UI_STATE_WAITING =
      KeyUiState._(5, _omitEnumNames ? '' : 'KEY_UI_STATE_WAITING');

  static const $core.List<KeyUiState> values = <KeyUiState>[
    KEY_UI_STATE_UNSPECIFIED,
    KEY_UI_STATE_IDLE,
    KEY_UI_STATE_ACTIVE,
    KEY_UI_STATE_DISABLED,
    KEY_UI_STATE_WARNING,
    KEY_UI_STATE_WAITING,
  ];

  static final $core.List<KeyUiState?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 5);
  static KeyUiState? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const KeyUiState._(super.value, super.name);
}

class RingStyle extends $pb.ProtobufEnum {
  static const RingStyle RING_STYLE_UNSPECIFIED =
      RingStyle._(0, _omitEnumNames ? '' : 'RING_STYLE_UNSPECIFIED');
  static const RingStyle RING_STYLE_LEVEL =
      RingStyle._(1, _omitEnumNames ? '' : 'RING_STYLE_LEVEL');
  static const RingStyle RING_STYLE_CENTER =
      RingStyle._(2, _omitEnumNames ? '' : 'RING_STYLE_CENTER');
  static const RingStyle RING_STYLE_DOT =
      RingStyle._(3, _omitEnumNames ? '' : 'RING_STYLE_DOT');
  static const RingStyle RING_STYLE_OFF =
      RingStyle._(4, _omitEnumNames ? '' : 'RING_STYLE_OFF');

  static const $core.List<RingStyle> values = <RingStyle>[
    RING_STYLE_UNSPECIFIED,
    RING_STYLE_LEVEL,
    RING_STYLE_CENTER,
    RING_STYLE_DOT,
    RING_STYLE_OFF,
  ];

  static final $core.List<RingStyle?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static RingStyle? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const RingStyle._(super.value, super.name);
}

class OutputState extends $pb.ProtobufEnum {
  static const OutputState OUTPUT_STATE_UNSPECIFIED =
      OutputState._(0, _omitEnumNames ? '' : 'OUTPUT_STATE_UNSPECIFIED');
  static const OutputState OUTPUT_STATE_IDLE =
      OutputState._(1, _omitEnumNames ? '' : 'OUTPUT_STATE_IDLE');
  static const OutputState OUTPUT_STATE_STARTING =
      OutputState._(2, _omitEnumNames ? '' : 'OUTPUT_STATE_STARTING');
  static const OutputState OUTPUT_STATE_LIVE =
      OutputState._(3, _omitEnumNames ? '' : 'OUTPUT_STATE_LIVE');
  static const OutputState OUTPUT_STATE_STOPPING =
      OutputState._(4, _omitEnumNames ? '' : 'OUTPUT_STATE_STOPPING');
  static const OutputState OUTPUT_STATE_ERROR =
      OutputState._(5, _omitEnumNames ? '' : 'OUTPUT_STATE_ERROR');

  static const $core.List<OutputState> values = <OutputState>[
    OUTPUT_STATE_UNSPECIFIED,
    OUTPUT_STATE_IDLE,
    OUTPUT_STATE_STARTING,
    OUTPUT_STATE_LIVE,
    OUTPUT_STATE_STOPPING,
    OUTPUT_STATE_ERROR,
  ];

  static final $core.List<OutputState?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 5);
  static OutputState? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const OutputState._(super.value, super.name);
}

class DirectorMode extends $pb.ProtobufEnum {
  static const DirectorMode DIRECTOR_MODE_UNSPECIFIED =
      DirectorMode._(0, _omitEnumNames ? '' : 'DIRECTOR_MODE_UNSPECIFIED');
  static const DirectorMode DIRECTOR_MODE_AUTO =
      DirectorMode._(1, _omitEnumNames ? '' : 'DIRECTOR_MODE_AUTO');
  static const DirectorMode DIRECTOR_MODE_MANUAL =
      DirectorMode._(2, _omitEnumNames ? '' : 'DIRECTOR_MODE_MANUAL');
  static const DirectorMode DIRECTOR_MODE_UNAVAILABLE =
      DirectorMode._(3, _omitEnumNames ? '' : 'DIRECTOR_MODE_UNAVAILABLE');

  static const $core.List<DirectorMode> values = <DirectorMode>[
    DIRECTOR_MODE_UNSPECIFIED,
    DIRECTOR_MODE_AUTO,
    DIRECTOR_MODE_MANUAL,
    DIRECTOR_MODE_UNAVAILABLE,
  ];

  static final $core.List<DirectorMode?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static DirectorMode? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const DirectorMode._(super.value, super.name);
}

/// Colours of the 7 inch screen and of the key faces.
class Theme extends $pb.ProtobufEnum {
  static const Theme THEME_UNSPECIFIED =
      Theme._(0, _omitEnumNames ? '' : 'THEME_UNSPECIFIED');
  static const Theme THEME_DARK =
      Theme._(1, _omitEnumNames ? '' : 'THEME_DARK');
  static const Theme THEME_LIGHT =
      Theme._(2, _omitEnumNames ? '' : 'THEME_LIGHT');

  /// The one of the host. Not a value of SessionState.host_theme.
  static const Theme THEME_HOST =
      Theme._(3, _omitEnumNames ? '' : 'THEME_HOST');

  static const $core.List<Theme> values = <Theme>[
    THEME_UNSPECIFIED,
    THEME_DARK,
    THEME_LIGHT,
    THEME_HOST,
  ];

  static final $core.List<Theme?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static Theme? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const Theme._(super.value, super.name);
}

class ActionKind extends $pb.ProtobufEnum {
  static const ActionKind ACTION_KIND_UNSPECIFIED =
      ActionKind._(0, _omitEnumNames ? '' : 'ACTION_KIND_UNSPECIFIED');
  static const ActionKind ACTION_KIND_SCENE_TO_PROGRAM =
      ActionKind._(10, _omitEnumNames ? '' : 'ACTION_KIND_SCENE_TO_PROGRAM');
  static const ActionKind ACTION_KIND_SCENE_TO_PREVIEW =
      ActionKind._(11, _omitEnumNames ? '' : 'ACTION_KIND_SCENE_TO_PREVIEW');
  static const ActionKind ACTION_KIND_PREVIEW_TO_PROGRAM =
      ActionKind._(12, _omitEnumNames ? '' : 'ACTION_KIND_PREVIEW_TO_PROGRAM');
  static const ActionKind ACTION_KIND_SCENE_NEXT =
      ActionKind._(13, _omitEnumNames ? '' : 'ACTION_KIND_SCENE_NEXT');
  static const ActionKind ACTION_KIND_SCENE_PREVIOUS =
      ActionKind._(14, _omitEnumNames ? '' : 'ACTION_KIND_SCENE_PREVIOUS');
  static const ActionKind ACTION_KIND_DIRECTOR_SCENE =
      ActionKind._(15, _omitEnumNames ? '' : 'ACTION_KIND_DIRECTOR_SCENE');
  static const ActionKind ACTION_KIND_ORBIT_SCENE =
      ActionKind._(16, _omitEnumNames ? '' : 'ACTION_KIND_ORBIT_SCENE');
  static const ActionKind ACTION_KIND_CAMERA_TO_PROGRAM =
      ActionKind._(17, _omitEnumNames ? '' : 'ACTION_KIND_CAMERA_TO_PROGRAM');
  static const ActionKind ACTION_KIND_DIRECTOR_MODE_TOGGLE = ActionKind._(
      30, _omitEnumNames ? '' : 'ACTION_KIND_DIRECTOR_MODE_TOGGLE');
  static const ActionKind ACTION_KIND_DIRECTOR_PAUSE_TOGGLE = ActionKind._(
      31, _omitEnumNames ? '' : 'ACTION_KIND_DIRECTOR_PAUSE_TOGGLE');
  static const ActionKind ACTION_KIND_DIRECTOR_SWITCH_NOW =
      ActionKind._(32, _omitEnumNames ? '' : 'ACTION_KIND_DIRECTOR_SWITCH_NOW');
  static const ActionKind ACTION_KIND_STREAM_START =
      ActionKind._(40, _omitEnumNames ? '' : 'ACTION_KIND_STREAM_START');
  static const ActionKind ACTION_KIND_STREAM_STOP =
      ActionKind._(41, _omitEnumNames ? '' : 'ACTION_KIND_STREAM_STOP');
  static const ActionKind ACTION_KIND_STREAM_TOGGLE =
      ActionKind._(42, _omitEnumNames ? '' : 'ACTION_KIND_STREAM_TOGGLE');
  static const ActionKind ACTION_KIND_STREAM_RESUME =
      ActionKind._(43, _omitEnumNames ? '' : 'ACTION_KIND_STREAM_RESUME');
  static const ActionKind ACTION_KIND_RECORDING_START =
      ActionKind._(44, _omitEnumNames ? '' : 'ACTION_KIND_RECORDING_START');
  static const ActionKind ACTION_KIND_RECORDING_STOP =
      ActionKind._(45, _omitEnumNames ? '' : 'ACTION_KIND_RECORDING_STOP');
  static const ActionKind ACTION_KIND_RECORDING_TOGGLE =
      ActionKind._(46, _omitEnumNames ? '' : 'ACTION_KIND_RECORDING_TOGGLE');
  static const ActionKind ACTION_KIND_CHANNEL_VOLUME =
      ActionKind._(60, _omitEnumNames ? '' : 'ACTION_KIND_CHANNEL_VOLUME');
  static const ActionKind ACTION_KIND_MASTER_VOLUME =
      ActionKind._(61, _omitEnumNames ? '' : 'ACTION_KIND_MASTER_VOLUME');
  static const ActionKind ACTION_KIND_OVERLAY_VOLUME =
      ActionKind._(62, _omitEnumNames ? '' : 'ACTION_KIND_OVERLAY_VOLUME');
  static const ActionKind ACTION_KIND_CHANNEL_MUTE =
      ActionKind._(63, _omitEnumNames ? '' : 'ACTION_KIND_CHANNEL_MUTE');
  static const ActionKind ACTION_KIND_MASTER_MUTE =
      ActionKind._(64, _omitEnumNames ? '' : 'ACTION_KIND_MASTER_MUTE');
  static const ActionKind ACTION_KIND_OVERLAY_MUTE =
      ActionKind._(65, _omitEnumNames ? '' : 'ACTION_KIND_OVERLAY_MUTE');
  static const ActionKind ACTION_KIND_CHANNEL_SOLO =
      ActionKind._(66, _omitEnumNames ? '' : 'ACTION_KIND_CHANNEL_SOLO');
  static const ActionKind ACTION_KIND_CHANNEL_PAN =
      ActionKind._(67, _omitEnumNames ? '' : 'ACTION_KIND_CHANNEL_PAN');
  static const ActionKind ACTION_KIND_CHANNEL_TRIM =
      ActionKind._(68, _omitEnumNames ? '' : 'ACTION_KIND_CHANNEL_TRIM');
  static const ActionKind ACTION_KIND_CHANNEL_MONITOR =
      ActionKind._(69, _omitEnumNames ? '' : 'ACTION_KIND_CHANNEL_MONITOR');
  static const ActionKind ACTION_KIND_PUSH_TO_TALK =
      ActionKind._(70, _omitEnumNames ? '' : 'ACTION_KIND_PUSH_TO_TALK');
  static const ActionKind ACTION_KIND_PUSH_TO_MUTE =
      ActionKind._(71, _omitEnumNames ? '' : 'ACTION_KIND_PUSH_TO_MUTE');
  static const ActionKind ACTION_KIND_EFFECT_TOGGLE =
      ActionKind._(72, _omitEnumNames ? '' : 'ACTION_KIND_EFFECT_TOGGLE');
  static const ActionKind ACTION_KIND_EFFECT_PARAMETER =
      ActionKind._(73, _omitEnumNames ? '' : 'ACTION_KIND_EFFECT_PARAMETER');
  static const ActionKind ACTION_KIND_SOUND_TOGGLE =
      ActionKind._(90, _omitEnumNames ? '' : 'ACTION_KIND_SOUND_TOGGLE');
  static const ActionKind ACTION_KIND_VIDEO_TOGGLE =
      ActionKind._(91, _omitEnumNames ? '' : 'ACTION_KIND_VIDEO_TOGGLE');
  static const ActionKind ACTION_KIND_VIDEO_RESTART =
      ActionKind._(92, _omitEnumNames ? '' : 'ACTION_KIND_VIDEO_RESTART');
  static const ActionKind ACTION_KIND_LAYER_TOGGLE =
      ActionKind._(93, _omitEnumNames ? '' : 'ACTION_KIND_LAYER_TOGGLE');

  /// Done by the device itself, also without a host.
  static const ActionKind ACTION_KIND_PROFILE =
      ActionKind._(110, _omitEnumNames ? '' : 'ACTION_KIND_PROFILE');
  static const ActionKind ACTION_KIND_PROFILE_NEXT =
      ActionKind._(111, _omitEnumNames ? '' : 'ACTION_KIND_PROFILE_NEXT');
  static const ActionKind ACTION_KIND_KEY_PAGE =
      ActionKind._(112, _omitEnumNames ? '' : 'ACTION_KIND_KEY_PAGE');
  static const ActionKind ACTION_KIND_KEY_PAGE_NEXT =
      ActionKind._(113, _omitEnumNames ? '' : 'ACTION_KIND_KEY_PAGE_NEXT');
  static const ActionKind ACTION_KIND_ENCODER_BANK_NEXT =
      ActionKind._(114, _omitEnumNames ? '' : 'ACTION_KIND_ENCODER_BANK_NEXT');
  static const ActionKind ACTION_KIND_SESSION_LAYOUT =
      ActionKind._(115, _omitEnumNames ? '' : 'ACTION_KIND_SESSION_LAYOUT');
  static const ActionKind ACTION_KIND_SCREEN_VIEW =
      ActionKind._(116, _omitEnumNames ? '' : 'ACTION_KIND_SCREEN_VIEW');

  /// `number` 0-100: brightness_percent, or brightness_sensitivity while the automatic brightness is on.
  static const ActionKind ACTION_KIND_BRIGHTNESS =
      ActionKind._(117, _omitEnumNames ? '' : 'ACTION_KIND_BRIGHTNESS');

  /// Turns Settings.brightness_auto on and off.
  static const ActionKind ACTION_KIND_BRIGHTNESS_AUTO_TOGGLE = ActionKind._(
      118, _omitEnumNames ? '' : 'ACTION_KIND_BRIGHTNESS_AUTO_TOGGLE');

  static const $core.List<ActionKind> values = <ActionKind>[
    ACTION_KIND_UNSPECIFIED,
    ACTION_KIND_SCENE_TO_PROGRAM,
    ACTION_KIND_SCENE_TO_PREVIEW,
    ACTION_KIND_PREVIEW_TO_PROGRAM,
    ACTION_KIND_SCENE_NEXT,
    ACTION_KIND_SCENE_PREVIOUS,
    ACTION_KIND_DIRECTOR_SCENE,
    ACTION_KIND_ORBIT_SCENE,
    ACTION_KIND_CAMERA_TO_PROGRAM,
    ACTION_KIND_DIRECTOR_MODE_TOGGLE,
    ACTION_KIND_DIRECTOR_PAUSE_TOGGLE,
    ACTION_KIND_DIRECTOR_SWITCH_NOW,
    ACTION_KIND_STREAM_START,
    ACTION_KIND_STREAM_STOP,
    ACTION_KIND_STREAM_TOGGLE,
    ACTION_KIND_STREAM_RESUME,
    ACTION_KIND_RECORDING_START,
    ACTION_KIND_RECORDING_STOP,
    ACTION_KIND_RECORDING_TOGGLE,
    ACTION_KIND_CHANNEL_VOLUME,
    ACTION_KIND_MASTER_VOLUME,
    ACTION_KIND_OVERLAY_VOLUME,
    ACTION_KIND_CHANNEL_MUTE,
    ACTION_KIND_MASTER_MUTE,
    ACTION_KIND_OVERLAY_MUTE,
    ACTION_KIND_CHANNEL_SOLO,
    ACTION_KIND_CHANNEL_PAN,
    ACTION_KIND_CHANNEL_TRIM,
    ACTION_KIND_CHANNEL_MONITOR,
    ACTION_KIND_PUSH_TO_TALK,
    ACTION_KIND_PUSH_TO_MUTE,
    ACTION_KIND_EFFECT_TOGGLE,
    ACTION_KIND_EFFECT_PARAMETER,
    ACTION_KIND_SOUND_TOGGLE,
    ACTION_KIND_VIDEO_TOGGLE,
    ACTION_KIND_VIDEO_RESTART,
    ACTION_KIND_LAYER_TOGGLE,
    ACTION_KIND_PROFILE,
    ACTION_KIND_PROFILE_NEXT,
    ACTION_KIND_KEY_PAGE,
    ACTION_KIND_KEY_PAGE_NEXT,
    ACTION_KIND_ENCODER_BANK_NEXT,
    ACTION_KIND_SESSION_LAYOUT,
    ACTION_KIND_SCREEN_VIEW,
    ACTION_KIND_BRIGHTNESS,
    ACTION_KIND_BRIGHTNESS_AUTO_TOGGLE,
  ];

  static final $core.Map<$core.int, ActionKind> _byValue =
      $pb.ProtobufEnum.initByValue(values);
  static ActionKind? valueOf($core.int value) => _byValue[value];

  const ActionKind._(super.value, super.name);
}

class Gesture extends $pb.ProtobufEnum {
  static const Gesture GESTURE_UNSPECIFIED =
      Gesture._(0, _omitEnumNames ? '' : 'GESTURE_UNSPECIFIED');
  static const Gesture GESTURE_PRESS =
      Gesture._(1, _omitEnumNames ? '' : 'GESTURE_PRESS');
  static const Gesture GESTURE_HOLD =
      Gesture._(2, _omitEnumNames ? '' : 'GESTURE_HOLD');
  static const Gesture GESTURE_TURN =
      Gesture._(3, _omitEnumNames ? '' : 'GESTURE_TURN');
  static const Gesture GESTURE_MOVE =
      Gesture._(4, _omitEnumNames ? '' : 'GESTURE_MOVE');

  static const $core.List<Gesture> values = <Gesture>[
    GESTURE_UNSPECIFIED,
    GESTURE_PRESS,
    GESTURE_HOLD,
    GESTURE_TURN,
    GESTURE_MOVE,
  ];

  static final $core.List<Gesture?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static Gesture? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const Gesture._(super.value, super.name);
}

class Curve extends $pb.ProtobufEnum {
  static const Curve CURVE_UNSPECIFIED =
      Curve._(0, _omitEnumNames ? '' : 'CURVE_UNSPECIFIED');
  static const Curve CURVE_LINEAR =
      Curve._(1, _omitEnumNames ? '' : 'CURVE_LINEAR');
  static const Curve CURVE_AUDIO =
      Curve._(2, _omitEnumNames ? '' : 'CURVE_AUDIO');

  static const $core.List<Curve> values = <Curve>[
    CURVE_UNSPECIFIED,
    CURVE_LINEAR,
    CURVE_AUDIO,
  ];

  static final $core.List<Curve?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static Curve? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const Curve._(super.value, super.name);
}

class FaceKind extends $pb.ProtobufEnum {
  static const FaceKind FACE_KIND_UNSPECIFIED =
      FaceKind._(0, _omitEnumNames ? '' : 'FACE_KIND_UNSPECIFIED');
  static const FaceKind FACE_KIND_ICON =
      FaceKind._(1, _omitEnumNames ? '' : 'FACE_KIND_ICON');
  static const FaceKind FACE_KIND_ANIMATED_ICON =
      FaceKind._(2, _omitEnumNames ? '' : 'FACE_KIND_ANIMATED_ICON');
  static const FaceKind FACE_KIND_GIF =
      FaceKind._(3, _omitEnumNames ? '' : 'FACE_KIND_GIF');
  static const FaceKind FACE_KIND_CAMERA =
      FaceKind._(4, _omitEnumNames ? '' : 'FACE_KIND_CAMERA');
  static const FaceKind FACE_KIND_TEXT =
      FaceKind._(5, _omitEnumNames ? '' : 'FACE_KIND_TEXT');

  static const $core.List<FaceKind> values = <FaceKind>[
    FACE_KIND_UNSPECIFIED,
    FACE_KIND_ICON,
    FACE_KIND_ANIMATED_ICON,
    FACE_KIND_GIF,
    FACE_KIND_CAMERA,
    FACE_KIND_TEXT,
  ];

  static final $core.List<FaceKind?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 5);
  static FaceKind? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const FaceKind._(super.value, super.name);
}

class Playback extends $pb.ProtobufEnum {
  static const Playback PLAYBACK_UNSPECIFIED =
      Playback._(0, _omitEnumNames ? '' : 'PLAYBACK_UNSPECIFIED');
  static const Playback PLAYBACK_LOOP =
      Playback._(1, _omitEnumNames ? '' : 'PLAYBACK_LOOP');
  static const Playback PLAYBACK_ON_PRESS =
      Playback._(2, _omitEnumNames ? '' : 'PLAYBACK_ON_PRESS');

  static const $core.List<Playback> values = <Playback>[
    PLAYBACK_UNSPECIFIED,
    PLAYBACK_LOOP,
    PLAYBACK_ON_PRESS,
  ];

  static final $core.List<Playback?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static Playback? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const Playback._(super.value, super.name);
}

class WidgetKind extends $pb.ProtobufEnum {
  static const WidgetKind WIDGET_KIND_UNSPECIFIED =
      WidgetKind._(0, _omitEnumNames ? '' : 'WIDGET_KIND_UNSPECIFIED');
  static const WidgetKind WIDGET_KIND_SCENES =
      WidgetKind._(1, _omitEnumNames ? '' : 'WIDGET_KIND_SCENES');
  static const WidgetKind WIDGET_KIND_STREAM =
      WidgetKind._(2, _omitEnumNames ? '' : 'WIDGET_KIND_STREAM');
  static const WidgetKind WIDGET_KIND_RECORDING =
      WidgetKind._(3, _omitEnumNames ? '' : 'WIDGET_KIND_RECORDING');
  static const WidgetKind WIDGET_KIND_DIRECTOR =
      WidgetKind._(4, _omitEnumNames ? '' : 'WIDGET_KIND_DIRECTOR');
  static const WidgetKind WIDGET_KIND_LEVELS =
      WidgetKind._(5, _omitEnumNames ? '' : 'WIDGET_KIND_LEVELS');
  static const WidgetKind WIDGET_KIND_POWER =
      WidgetKind._(6, _omitEnumNames ? '' : 'WIDGET_KIND_POWER');
  static const WidgetKind WIDGET_KIND_BATTERY =
      WidgetKind._(7, _omitEnumNames ? '' : 'WIDGET_KIND_BATTERY');
  static const WidgetKind WIDGET_KIND_LINK =
      WidgetKind._(8, _omitEnumNames ? '' : 'WIDGET_KIND_LINK');
  static const WidgetKind WIDGET_KIND_PROFILE =
      WidgetKind._(9, _omitEnumNames ? '' : 'WIDGET_KIND_PROFILE');

  static const $core.List<WidgetKind> values = <WidgetKind>[
    WIDGET_KIND_UNSPECIFIED,
    WIDGET_KIND_SCENES,
    WIDGET_KIND_STREAM,
    WIDGET_KIND_RECORDING,
    WIDGET_KIND_DIRECTOR,
    WIDGET_KIND_LEVELS,
    WIDGET_KIND_POWER,
    WIDGET_KIND_BATTERY,
    WIDGET_KIND_LINK,
    WIDGET_KIND_PROFILE,
  ];

  static final $core.List<WidgetKind?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 9);
  static WidgetKind? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const WidgetKind._(super.value, super.name);
}

class SessionLayout extends $pb.ProtobufEnum {
  static const SessionLayout SESSION_LAYOUT_UNSPECIFIED =
      SessionLayout._(0, _omitEnumNames ? '' : 'SESSION_LAYOUT_UNSPECIFIED');
  static const SessionLayout SESSION_LAYOUT_FACTORY =
      SessionLayout._(1, _omitEnumNames ? '' : 'SESSION_LAYOUT_FACTORY');
  static const SessionLayout SESSION_LAYOUT_SCENES =
      SessionLayout._(2, _omitEnumNames ? '' : 'SESSION_LAYOUT_SCENES');
  static const SessionLayout SESSION_LAYOUT_AUDIO =
      SessionLayout._(3, _omitEnumNames ? '' : 'SESSION_LAYOUT_AUDIO');
  static const SessionLayout SESSION_LAYOUT_DIRECTOR =
      SessionLayout._(4, _omitEnumNames ? '' : 'SESSION_LAYOUT_DIRECTOR');
  static const SessionLayout SESSION_LAYOUT_CUSTOM =
      SessionLayout._(5, _omitEnumNames ? '' : 'SESSION_LAYOUT_CUSTOM');

  static const $core.List<SessionLayout> values = <SessionLayout>[
    SESSION_LAYOUT_UNSPECIFIED,
    SESSION_LAYOUT_FACTORY,
    SESSION_LAYOUT_SCENES,
    SESSION_LAYOUT_AUDIO,
    SESSION_LAYOUT_DIRECTOR,
    SESSION_LAYOUT_CUSTOM,
  ];

  static final $core.List<SessionLayout?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 5);
  static SessionLayout? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const SessionLayout._(super.value, super.name);
}

class FileFormat extends $pb.ProtobufEnum {
  static const FileFormat FILE_FORMAT_UNSPECIFIED =
      FileFormat._(0, _omitEnumNames ? '' : 'FILE_FORMAT_UNSPECIFIED');
  static const FileFormat FILE_FORMAT_JPEG =
      FileFormat._(1, _omitEnumNames ? '' : 'FILE_FORMAT_JPEG');
  static const FileFormat FILE_FORMAT_GIF =
      FileFormat._(2, _omitEnumNames ? '' : 'FILE_FORMAT_GIF');

  static const $core.List<FileFormat> values = <FileFormat>[
    FILE_FORMAT_UNSPECIFIED,
    FILE_FORMAT_JPEG,
    FILE_FORMAT_GIF,
  ];

  static final $core.List<FileFormat?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static FileFormat? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const FileFormat._(super.value, super.name);
}

class UpdateState extends $pb.ProtobufEnum {
  static const UpdateState UPDATE_STATE_UNSPECIFIED =
      UpdateState._(0, _omitEnumNames ? '' : 'UPDATE_STATE_UNSPECIFIED');
  static const UpdateState UPDATE_STATE_WAITING =
      UpdateState._(1, _omitEnumNames ? '' : 'UPDATE_STATE_WAITING');
  static const UpdateState UPDATE_STATE_WRITING =
      UpdateState._(2, _omitEnumNames ? '' : 'UPDATE_STATE_WRITING');
  static const UpdateState UPDATE_STATE_RESTARTING =
      UpdateState._(3, _omitEnumNames ? '' : 'UPDATE_STATE_RESTARTING');
  static const UpdateState UPDATE_STATE_DONE =
      UpdateState._(4, _omitEnumNames ? '' : 'UPDATE_STATE_DONE');
  static const UpdateState UPDATE_STATE_ROLLED_BACK =
      UpdateState._(5, _omitEnumNames ? '' : 'UPDATE_STATE_ROLLED_BACK');
  static const UpdateState UPDATE_STATE_FAILED =
      UpdateState._(6, _omitEnumNames ? '' : 'UPDATE_STATE_FAILED');

  static const $core.List<UpdateState> values = <UpdateState>[
    UPDATE_STATE_UNSPECIFIED,
    UPDATE_STATE_WAITING,
    UPDATE_STATE_WRITING,
    UPDATE_STATE_RESTARTING,
    UPDATE_STATE_DONE,
    UPDATE_STATE_ROLLED_BACK,
    UPDATE_STATE_FAILED,
  ];

  static final $core.List<UpdateState?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 6);
  static UpdateState? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const UpdateState._(super.value, super.name);
}

class PowerState extends $pb.ProtobufEnum {
  static const PowerState POWER_STATE_UNSPECIFIED =
      PowerState._(0, _omitEnumNames ? '' : 'POWER_STATE_UNSPECIFIED');
  static const PowerState POWER_STATE_FULL =
      PowerState._(1, _omitEnumNames ? '' : 'POWER_STATE_FULL');
  static const PowerState POWER_STATE_LIMITED =
      PowerState._(2, _omitEnumNames ? '' : 'POWER_STATE_LIMITED');
  static const PowerState POWER_STATE_PD_REQUIRED =
      PowerState._(3, _omitEnumNames ? '' : 'POWER_STATE_PD_REQUIRED');
  static const PowerState POWER_STATE_PD_TOO_WEAK =
      PowerState._(4, _omitEnumNames ? '' : 'POWER_STATE_PD_TOO_WEAK');

  static const $core.List<PowerState> values = <PowerState>[
    POWER_STATE_UNSPECIFIED,
    POWER_STATE_FULL,
    POWER_STATE_LIMITED,
    POWER_STATE_PD_REQUIRED,
    POWER_STATE_PD_TOO_WEAK,
  ];

  static final $core.List<PowerState?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static PowerState? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const PowerState._(super.value, super.name);
}

class PortKind extends $pb.ProtobufEnum {
  static const PortKind PORT_KIND_UNSPECIFIED =
      PortKind._(0, _omitEnumNames ? '' : 'PORT_KIND_UNSPECIFIED');
  static const PortKind PORT_KIND_DATA =
      PortKind._(1, _omitEnumNames ? '' : 'PORT_KIND_DATA');
  static const PortKind PORT_KIND_PD =
      PortKind._(2, _omitEnumNames ? '' : 'PORT_KIND_PD');

  static const $core.List<PortKind> values = <PortKind>[
    PORT_KIND_UNSPECIFIED,
    PORT_KIND_DATA,
    PORT_KIND_PD,
  ];

  static final $core.List<PortKind?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static PortKind? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const PortKind._(super.value, super.name);
}

class BatteryState extends $pb.ProtobufEnum {
  static const BatteryState BATTERY_STATE_UNSPECIFIED =
      BatteryState._(0, _omitEnumNames ? '' : 'BATTERY_STATE_UNSPECIFIED');
  static const BatteryState BATTERY_STATE_DISCHARGING =
      BatteryState._(1, _omitEnumNames ? '' : 'BATTERY_STATE_DISCHARGING');
  static const BatteryState BATTERY_STATE_CHARGING =
      BatteryState._(2, _omitEnumNames ? '' : 'BATTERY_STATE_CHARGING');
  static const BatteryState BATTERY_STATE_FULL =
      BatteryState._(3, _omitEnumNames ? '' : 'BATTERY_STATE_FULL');

  static const $core.List<BatteryState> values = <BatteryState>[
    BATTERY_STATE_UNSPECIFIED,
    BATTERY_STATE_DISCHARGING,
    BATTERY_STATE_CHARGING,
    BATTERY_STATE_FULL,
  ];

  static final $core.List<BatteryState?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static BatteryState? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const BatteryState._(super.value, super.name);
}

class ChargeSpeed extends $pb.ProtobufEnum {
  static const ChargeSpeed CHARGE_SPEED_UNSPECIFIED =
      ChargeSpeed._(0, _omitEnumNames ? '' : 'CHARGE_SPEED_UNSPECIFIED');
  static const ChargeSpeed CHARGE_SPEED_SLOW =
      ChargeSpeed._(1, _omitEnumNames ? '' : 'CHARGE_SPEED_SLOW');
  static const ChargeSpeed CHARGE_SPEED_NORMAL =
      ChargeSpeed._(2, _omitEnumNames ? '' : 'CHARGE_SPEED_NORMAL');
  static const ChargeSpeed CHARGE_SPEED_FAST =
      ChargeSpeed._(3, _omitEnumNames ? '' : 'CHARGE_SPEED_FAST');

  static const $core.List<ChargeSpeed> values = <ChargeSpeed>[
    CHARGE_SPEED_UNSPECIFIED,
    CHARGE_SPEED_SLOW,
    CHARGE_SPEED_NORMAL,
    CHARGE_SPEED_FAST,
  ];

  static final $core.List<ChargeSpeed?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static ChargeSpeed? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ChargeSpeed._(super.value, super.name);
}

class Language extends $pb.ProtobufEnum {
  static const Language LANGUAGE_UNSPECIFIED =
      Language._(0, _omitEnumNames ? '' : 'LANGUAGE_UNSPECIFIED');
  static const Language LANGUAGE_POLISH =
      Language._(1, _omitEnumNames ? '' : 'LANGUAGE_POLISH');
  static const Language LANGUAGE_ENGLISH =
      Language._(2, _omitEnumNames ? '' : 'LANGUAGE_ENGLISH');

  static const $core.List<Language> values = <Language>[
    LANGUAGE_UNSPECIFIED,
    LANGUAGE_POLISH,
    LANGUAGE_ENGLISH,
  ];

  static final $core.List<Language?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static Language? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const Language._(super.value, super.name);
}

/// What the keys of a deck do while they have no host and nobody uses them.
class DeckIdle extends $pb.ProtobufEnum {
  static const DeckIdle DECK_IDLE_UNSPECIFIED =
      DeckIdle._(0, _omitEnumNames ? '' : 'DECK_IDLE_UNSPECIFIED');
  static const DeckIdle DECK_IDLE_DARK =
      DeckIdle._(1, _omitEnumNames ? '' : 'DECK_IDLE_DARK');
  static const DeckIdle DECK_IDLE_DIM =
      DeckIdle._(2, _omitEnumNames ? '' : 'DECK_IDLE_DIM');
  static const DeckIdle DECK_IDLE_BRIGHT =
      DeckIdle._(3, _omitEnumNames ? '' : 'DECK_IDLE_BRIGHT');

  static const $core.List<DeckIdle> values = <DeckIdle>[
    DECK_IDLE_UNSPECIFIED,
    DECK_IDLE_DARK,
    DECK_IDLE_DIM,
    DECK_IDLE_BRIGHT,
  ];

  static final $core.List<DeckIdle?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static DeckIdle? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const DeckIdle._(super.value, super.name);
}

class StartStyle extends $pb.ProtobufEnum {
  static const StartStyle START_STYLE_UNSPECIFIED =
      StartStyle._(0, _omitEnumNames ? '' : 'START_STYLE_UNSPECIFIED');
  static const StartStyle START_STYLE_DEFAULT =
      StartStyle._(1, _omitEnumNames ? '' : 'START_STYLE_DEFAULT');
  static const StartStyle START_STYLE_SUNRISE =
      StartStyle._(2, _omitEnumNames ? '' : 'START_STYLE_SUNRISE');
  static const StartStyle START_STYLE_TELEMETRY =
      StartStyle._(3, _omitEnumNames ? '' : 'START_STYLE_TELEMETRY');

  static const $core.List<StartStyle> values = <StartStyle>[
    START_STYLE_UNSPECIFIED,
    START_STYLE_DEFAULT,
    START_STYLE_SUNRISE,
    START_STYLE_TELEMETRY,
  ];

  static final $core.List<StartStyle?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static StartStyle? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const StartStyle._(super.value, super.name);
}

class DeckStart extends $pb.ProtobufEnum {
  static const DeckStart DECK_START_UNSPECIFIED =
      DeckStart._(0, _omitEnumNames ? '' : 'DECK_START_UNSPECIFIED');

  /// Default: sign, sunrise: wordmark, telemetry: tests
  static const DeckStart DECK_START_AS_CORE =
      DeckStart._(1, _omitEnumNames ? '' : 'DECK_START_AS_CORE');
  static const DeckStart DECK_START_SIGN =
      DeckStart._(2, _omitEnumNames ? '' : 'DECK_START_SIGN');
  static const DeckStart DECK_START_WORDMARK =
      DeckStart._(3, _omitEnumNames ? '' : 'DECK_START_WORDMARK');
  static const DeckStart DECK_START_TESTS =
      DeckStart._(4, _omitEnumNames ? '' : 'DECK_START_TESTS');

  static const $core.List<DeckStart> values = <DeckStart>[
    DECK_START_UNSPECIFIED,
    DECK_START_AS_CORE,
    DECK_START_SIGN,
    DECK_START_WORDMARK,
    DECK_START_TESTS,
  ];

  static final $core.List<DeckStart?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static DeckStart? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const DeckStart._(super.value, super.name);
}

class StartSound extends $pb.ProtobufEnum {
  static const StartSound START_SOUND_UNSPECIFIED =
      StartSound._(0, _omitEnumNames ? '' : 'START_SOUND_UNSPECIFIED');
  static const StartSound START_SOUND_OFF =
      StartSound._(1, _omitEnumNames ? '' : 'START_SOUND_OFF');
  static const StartSound START_SOUND_SIGNAL =
      StartSound._(2, _omitEnumNames ? '' : 'START_SOUND_SIGNAL');
  static const StartSound START_SOUND_PULSE =
      StartSound._(3, _omitEnumNames ? '' : 'START_SOUND_PULSE');
  static const StartSound START_SOUND_ORBIT =
      StartSound._(4, _omitEnumNames ? '' : 'START_SOUND_ORBIT');

  static const $core.List<StartSound> values = <StartSound>[
    START_SOUND_UNSPECIFIED,
    START_SOUND_OFF,
    START_SOUND_SIGNAL,
    START_SOUND_PULSE,
    START_SOUND_ORBIT,
  ];

  static final $core.List<StartSound?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static StartSound? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const StartSound._(super.value, super.name);
}

class KeyCaptions extends $pb.ProtobufEnum {
  static const KeyCaptions KEY_CAPTIONS_UNSPECIFIED =
      KeyCaptions._(0, _omitEnumNames ? '' : 'KEY_CAPTIONS_UNSPECIFIED');
  static const KeyCaptions KEY_CAPTIONS_ALWAYS =
      KeyCaptions._(1, _omitEnumNames ? '' : 'KEY_CAPTIONS_ALWAYS');

  /// For some seconds after they have changed, or when a finger pulls them down
  static const KeyCaptions KEY_CAPTIONS_BRIEFLY =
      KeyCaptions._(2, _omitEnumNames ? '' : 'KEY_CAPTIONS_BRIEFLY');
  static const KeyCaptions KEY_CAPTIONS_NEVER =
      KeyCaptions._(3, _omitEnumNames ? '' : 'KEY_CAPTIONS_NEVER');

  static const $core.List<KeyCaptions> values = <KeyCaptions>[
    KEY_CAPTIONS_UNSPECIFIED,
    KEY_CAPTIONS_ALWAYS,
    KEY_CAPTIONS_BRIEFLY,
    KEY_CAPTIONS_NEVER,
  ];

  static final $core.List<KeyCaptions?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static KeyCaptions? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const KeyCaptions._(super.value, super.name);
}

class DemoContent extends $pb.ProtobufEnum {
  static const DemoContent DEMO_CONTENT_UNSPECIFIED =
      DemoContent._(0, _omitEnumNames ? '' : 'DEMO_CONTENT_UNSPECIFIED');
  static const DemoContent DEMO_CONTENT_SHOW =
      DemoContent._(1, _omitEnumNames ? '' : 'DEMO_CONTENT_SHOW');
  static const DemoContent DEMO_CONTENT_PLAYGROUND =
      DemoContent._(2, _omitEnumNames ? '' : 'DEMO_CONTENT_PLAYGROUND');
  static const DemoContent DEMO_CONTENT_GUIDE =
      DemoContent._(3, _omitEnumNames ? '' : 'DEMO_CONTENT_GUIDE');

  /// Needs a project of the host.
  static const DemoContent DEMO_CONTENT_SESSION =
      DemoContent._(4, _omitEnumNames ? '' : 'DEMO_CONTENT_SESSION');

  static const $core.List<DemoContent> values = <DemoContent>[
    DEMO_CONTENT_UNSPECIFIED,
    DEMO_CONTENT_SHOW,
    DEMO_CONTENT_PLAYGROUND,
    DEMO_CONTENT_GUIDE,
    DEMO_CONTENT_SESSION,
  ];

  static final $core.List<DemoContent?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static DemoContent? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const DemoContent._(super.value, super.name);
}

class DemoScene extends $pb.ProtobufEnum {
  static const DemoScene DEMO_SCENE_UNSPECIFIED =
      DemoScene._(0, _omitEnumNames ? '' : 'DEMO_SCENE_UNSPECIFIED');
  static const DemoScene DEMO_SCENE_BREATH =
      DemoScene._(1, _omitEnumNames ? '' : 'DEMO_SCENE_BREATH');
  static const DemoScene DEMO_SCENE_WAVE =
      DemoScene._(2, _omitEnumNames ? '' : 'DEMO_SCENE_WAVE');
  static const DemoScene DEMO_SCENE_MIRROR =
      DemoScene._(3, _omitEnumNames ? '' : 'DEMO_SCENE_MIRROR');
  static const DemoScene DEMO_SCENE_CHASE =
      DemoScene._(4, _omitEnumNames ? '' : 'DEMO_SCENE_CHASE');
  static const DemoScene DEMO_SCENE_MIX =
      DemoScene._(5, _omitEnumNames ? '' : 'DEMO_SCENE_MIX');

  static const $core.List<DemoScene> values = <DemoScene>[
    DEMO_SCENE_UNSPECIFIED,
    DEMO_SCENE_BREATH,
    DEMO_SCENE_WAVE,
    DEMO_SCENE_MIRROR,
    DEMO_SCENE_CHASE,
    DEMO_SCENE_MIX,
  ];

  static final $core.List<DemoScene?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 5);
  static DemoScene? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const DemoScene._(super.value, super.name);
}

/// What the other faders do while a hand moves one
class DemoFaders extends $pb.ProtobufEnum {
  static const DemoFaders DEMO_FADERS_UNSPECIFIED =
      DemoFaders._(0, _omitEnumNames ? '' : 'DEMO_FADERS_UNSPECIFIED');
  static const DemoFaders DEMO_FADERS_FOLLOW =
      DemoFaders._(1, _omitEnumNames ? '' : 'DEMO_FADERS_FOLLOW');
  static const DemoFaders DEMO_FADERS_MIRROR =
      DemoFaders._(2, _omitEnumNames ? '' : 'DEMO_FADERS_MIRROR');
  static const DemoFaders DEMO_FADERS_FREE =
      DemoFaders._(3, _omitEnumNames ? '' : 'DEMO_FADERS_FREE');

  static const $core.List<DemoFaders> values = <DemoFaders>[
    DEMO_FADERS_UNSPECIFIED,
    DEMO_FADERS_FOLLOW,
    DEMO_FADERS_MIRROR,
    DEMO_FADERS_FREE,
  ];

  static final $core.List<DemoFaders?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static DemoFaders? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const DemoFaders._(super.value, super.name);
}

class LockKind extends $pb.ProtobufEnum {
  static const LockKind LOCK_KIND_UNSPECIFIED =
      LockKind._(0, _omitEnumNames ? '' : 'LOCK_KIND_UNSPECIFIED');
  static const LockKind LOCK_KIND_PIN =
      LockKind._(1, _omitEnumNames ? '' : 'LOCK_KIND_PIN');
  static const LockKind LOCK_KIND_PATTERN =
      LockKind._(2, _omitEnumNames ? '' : 'LOCK_KIND_PATTERN');

  static const $core.List<LockKind> values = <LockKind>[
    LOCK_KIND_UNSPECIFIED,
    LOCK_KIND_PIN,
    LOCK_KIND_PATTERN,
  ];

  static final $core.List<LockKind?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static LockKind? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const LockKind._(super.value, super.name);
}

class LockCodeState extends $pb.ProtobufEnum {
  static const LockCodeState LOCK_CODE_STATE_UNSPECIFIED =
      LockCodeState._(0, _omitEnumNames ? '' : 'LOCK_CODE_STATE_UNSPECIFIED');

  /// The screen of the device waits for the code.
  static const LockCodeState LOCK_CODE_STATE_ASKED =
      LockCodeState._(1, _omitEnumNames ? '' : 'LOCK_CODE_STATE_ASKED');

  /// The code was right: the same command, sent again within seconds_left, is taken once.
  static const LockCodeState LOCK_CODE_STATE_RIGHT =
      LockCodeState._(2, _omitEnumNames ? '' : 'LOCK_CODE_STATE_RIGHT');

  /// The user has left the question.
  static const LockCodeState LOCK_CODE_STATE_CANCELLED =
      LockCodeState._(3, _omitEnumNames ? '' : 'LOCK_CODE_STATE_CANCELLED');
  static const LockCodeState LOCK_CODE_STATE_EXPIRED =
      LockCodeState._(4, _omitEnumNames ? '' : 'LOCK_CODE_STATE_EXPIRED');

  static const $core.List<LockCodeState> values = <LockCodeState>[
    LOCK_CODE_STATE_UNSPECIFIED,
    LOCK_CODE_STATE_ASKED,
    LOCK_CODE_STATE_RIGHT,
    LOCK_CODE_STATE_CANCELLED,
    LOCK_CODE_STATE_EXPIRED,
  ];

  static final $core.List<LockCodeState?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static LockCodeState? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const LockCodeState._(super.value, super.name);
}

class TourTopic extends $pb.ProtobufEnum {
  static const TourTopic TOUR_TOPIC_UNSPECIFIED =
      TourTopic._(0, _omitEnumNames ? '' : 'TOUR_TOPIC_UNSPECIFIED');
  static const TourTopic TOUR_TOPIC_WELCOME =
      TourTopic._(1, _omitEnumNames ? '' : 'TOUR_TOPIC_WELCOME');
  static const TourTopic TOUR_TOPIC_TABS =
      TourTopic._(2, _omitEnumNames ? '' : 'TOUR_TOPIC_TABS');
  static const TourTopic TOUR_TOPIC_STATUS_BAR =
      TourTopic._(3, _omitEnumNames ? '' : 'TOUR_TOPIC_STATUS_BAR');
  static const TourTopic TOUR_TOPIC_CORE_KEYS =
      TourTopic._(4, _omitEnumNames ? '' : 'TOUR_TOPIC_CORE_KEYS');
  static const TourTopic TOUR_TOPIC_FADER =
      TourTopic._(5, _omitEnumNames ? '' : 'TOUR_TOPIC_FADER');
  static const TourTopic TOUR_TOPIC_KNOB =
      TourTopic._(6, _omitEnumNames ? '' : 'TOUR_TOPIC_KNOB');
  static const TourTopic TOUR_TOPIC_DECK =
      TourTopic._(7, _omitEnumNames ? '' : 'TOUR_TOPIC_DECK');
  static const TourTopic TOUR_TOPIC_ENCODER_DECK =
      TourTopic._(8, _omitEnumNames ? '' : 'TOUR_TOPIC_ENCODER_DECK');
  static const TourTopic TOUR_TOPIC_LIVE_SCENE =
      TourTopic._(9, _omitEnumNames ? '' : 'TOUR_TOPIC_LIVE_SCENE');
  static const TourTopic TOUR_TOPIC_LIVE_MIX =
      TourTopic._(10, _omitEnumNames ? '' : 'TOUR_TOPIC_LIVE_MIX');
  static const TourTopic TOUR_TOPIC_LINK =
      TourTopic._(11, _omitEnumNames ? '' : 'TOUR_TOPIC_LINK');
  static const TourTopic TOUR_TOPIC_END =
      TourTopic._(12, _omitEnumNames ? '' : 'TOUR_TOPIC_END');

  /// Comes after LIVE_MIX: a stream in the project of the host, started and ended as a rehearsal.
  static const TourTopic TOUR_TOPIC_LIVE_OUTPUT =
      TourTopic._(13, _omitEnumNames ? '' : 'TOUR_TOPIC_LIVE_OUTPUT');

  static const $core.List<TourTopic> values = <TourTopic>[
    TOUR_TOPIC_UNSPECIFIED,
    TOUR_TOPIC_WELCOME,
    TOUR_TOPIC_TABS,
    TOUR_TOPIC_STATUS_BAR,
    TOUR_TOPIC_CORE_KEYS,
    TOUR_TOPIC_FADER,
    TOUR_TOPIC_KNOB,
    TOUR_TOPIC_DECK,
    TOUR_TOPIC_ENCODER_DECK,
    TOUR_TOPIC_LIVE_SCENE,
    TOUR_TOPIC_LIVE_MIX,
    TOUR_TOPIC_LINK,
    TOUR_TOPIC_END,
    TOUR_TOPIC_LIVE_OUTPUT,
  ];

  static final $core.List<TourTopic?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 13);
  static TourTopic? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const TourTopic._(super.value, super.name);
}

class ProjectKind extends $pb.ProtobufEnum {
  static const ProjectKind PROJECT_KIND_UNSPECIFIED =
      ProjectKind._(0, _omitEnumNames ? '' : 'PROJECT_KIND_UNSPECIFIED');
  static const ProjectKind PROJECT_KIND_DEMO =
      ProjectKind._(1, _omitEnumNames ? '' : 'PROJECT_KIND_DEMO');
  static const ProjectKind PROJECT_KIND_TOUR =
      ProjectKind._(2, _omitEnumNames ? '' : 'PROJECT_KIND_TOUR');

  static const $core.List<ProjectKind> values = <ProjectKind>[
    PROJECT_KIND_UNSPECIFIED,
    PROJECT_KIND_DEMO,
    PROJECT_KIND_TOUR,
  ];

  static final $core.List<ProjectKind?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static ProjectKind? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ProjectKind._(super.value, super.name);
}

class ProjectPhase extends $pb.ProtobufEnum {
  static const ProjectPhase PROJECT_PHASE_UNSPECIFIED =
      ProjectPhase._(0, _omitEnumNames ? '' : 'PROJECT_PHASE_UNSPECIFIED');
  static const ProjectPhase PROJECT_PHASE_OPENING =
      ProjectPhase._(1, _omitEnumNames ? '' : 'PROJECT_PHASE_OPENING');
  static const ProjectPhase PROJECT_PHASE_READY =
      ProjectPhase._(2, _omitEnumNames ? '' : 'PROJECT_PHASE_READY');

  /// The project and the profile of the user are back.
  static const ProjectPhase PROJECT_PHASE_CLOSED =
      ProjectPhase._(3, _omitEnumNames ? '' : 'PROJECT_PHASE_CLOSED');
  static const ProjectPhase PROJECT_PHASE_REFUSED =
      ProjectPhase._(4, _omitEnumNames ? '' : 'PROJECT_PHASE_REFUSED');

  static const $core.List<ProjectPhase> values = <ProjectPhase>[
    PROJECT_PHASE_UNSPECIFIED,
    PROJECT_PHASE_OPENING,
    PROJECT_PHASE_READY,
    PROJECT_PHASE_CLOSED,
    PROJECT_PHASE_REFUSED,
  ];

  static final $core.List<ProjectPhase?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static ProjectPhase? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ProjectPhase._(super.value, super.name);
}

class LinkRoute extends $pb.ProtobufEnum {
  static const LinkRoute LINK_ROUTE_UNSPECIFIED =
      LinkRoute._(0, _omitEnumNames ? '' : 'LINK_ROUTE_UNSPECIFIED');
  static const LinkRoute LINK_ROUTE_CABLE =
      LinkRoute._(1, _omitEnumNames ? '' : 'LINK_ROUTE_CABLE');
  static const LinkRoute LINK_ROUTE_LAN =
      LinkRoute._(2, _omitEnumNames ? '' : 'LINK_ROUTE_LAN');
  static const LinkRoute LINK_ROUTE_WEBRTC =
      LinkRoute._(3, _omitEnumNames ? '' : 'LINK_ROUTE_WEBRTC');
  static const LinkRoute LINK_ROUTE_RELAY =
      LinkRoute._(4, _omitEnumNames ? '' : 'LINK_ROUTE_RELAY');
  static const LinkRoute LINK_ROUTE_BRIDGE =
      LinkRoute._(5, _omitEnumNames ? '' : 'LINK_ROUTE_BRIDGE');
  static const LinkRoute LINK_ROUTE_BLUETOOTH =
      LinkRoute._(6, _omitEnumNames ? '' : 'LINK_ROUTE_BLUETOOTH');

  static const $core.List<LinkRoute> values = <LinkRoute>[
    LINK_ROUTE_UNSPECIFIED,
    LINK_ROUTE_CABLE,
    LINK_ROUTE_LAN,
    LINK_ROUTE_WEBRTC,
    LINK_ROUTE_RELAY,
    LINK_ROUTE_BRIDGE,
    LINK_ROUTE_BLUETOOTH,
  ];

  static final $core.List<LinkRoute?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 6);
  static LinkRoute? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const LinkRoute._(super.value, super.name);
}

class PairingState extends $pb.ProtobufEnum {
  static const PairingState PAIRING_STATE_UNSPECIFIED =
      PairingState._(0, _omitEnumNames ? '' : 'PAIRING_STATE_UNSPECIFIED');
  static const PairingState PAIRING_STATE_OFFERED =
      PairingState._(1, _omitEnumNames ? '' : 'PAIRING_STATE_OFFERED');
  static const PairingState PAIRING_STATE_CONFIRMING =
      PairingState._(2, _omitEnumNames ? '' : 'PAIRING_STATE_CONFIRMING');
  static const PairingState PAIRING_STATE_PAIRED =
      PairingState._(3, _omitEnumNames ? '' : 'PAIRING_STATE_PAIRED');
  static const PairingState PAIRING_STATE_REJECTED =
      PairingState._(4, _omitEnumNames ? '' : 'PAIRING_STATE_REJECTED');
  static const PairingState PAIRING_STATE_EXPIRED =
      PairingState._(5, _omitEnumNames ? '' : 'PAIRING_STATE_EXPIRED');
  static const PairingState PAIRING_STATE_LOCKED =
      PairingState._(6, _omitEnumNames ? '' : 'PAIRING_STATE_LOCKED');

  static const $core.List<PairingState> values = <PairingState>[
    PAIRING_STATE_UNSPECIFIED,
    PAIRING_STATE_OFFERED,
    PAIRING_STATE_CONFIRMING,
    PAIRING_STATE_PAIRED,
    PAIRING_STATE_REJECTED,
    PAIRING_STATE_EXPIRED,
    PAIRING_STATE_LOCKED,
  ];

  static final $core.List<PairingState?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 6);
  static PairingState? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const PairingState._(super.value, super.name);
}

class RestartReason extends $pb.ProtobufEnum {
  static const RestartReason RESTART_REASON_UNSPECIFIED =
      RestartReason._(0, _omitEnumNames ? '' : 'RESTART_REASON_UNSPECIFIED');
  static const RestartReason RESTART_REASON_POWER =
      RestartReason._(1, _omitEnumNames ? '' : 'RESTART_REASON_POWER');
  static const RestartReason RESTART_REASON_USER =
      RestartReason._(2, _omitEnumNames ? '' : 'RESTART_REASON_USER');
  static const RestartReason RESTART_REASON_UPDATE =
      RestartReason._(3, _omitEnumNames ? '' : 'RESTART_REASON_UPDATE');
  static const RestartReason RESTART_REASON_ROLLBACK =
      RestartReason._(4, _omitEnumNames ? '' : 'RESTART_REASON_ROLLBACK');
  static const RestartReason RESTART_REASON_FAULT =
      RestartReason._(5, _omitEnumNames ? '' : 'RESTART_REASON_FAULT');
  static const RestartReason RESTART_REASON_WATCHDOG =
      RestartReason._(6, _omitEnumNames ? '' : 'RESTART_REASON_WATCHDOG');
  static const RestartReason RESTART_REASON_BROWNOUT =
      RestartReason._(7, _omitEnumNames ? '' : 'RESTART_REASON_BROWNOUT');

  static const $core.List<RestartReason> values = <RestartReason>[
    RESTART_REASON_UNSPECIFIED,
    RESTART_REASON_POWER,
    RESTART_REASON_USER,
    RESTART_REASON_UPDATE,
    RESTART_REASON_ROLLBACK,
    RESTART_REASON_FAULT,
    RESTART_REASON_WATCHDOG,
    RESTART_REASON_BROWNOUT,
  ];

  static final $core.List<RestartReason?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 7);
  static RestartReason? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const RestartReason._(super.value, super.name);
}

class StartTest extends $pb.ProtobufEnum {
  static const StartTest START_TEST_UNSPECIFIED =
      StartTest._(0, _omitEnumNames ? '' : 'START_TEST_UNSPECIFIED');
  static const StartTest START_TEST_SCREEN =
      StartTest._(1, _omitEnumNames ? '' : 'START_TEST_SCREEN');
  static const StartTest START_TEST_TOUCH =
      StartTest._(2, _omitEnumNames ? '' : 'START_TEST_TOUCH');
  static const StartTest START_TEST_BUS =
      StartTest._(3, _omitEnumNames ? '' : 'START_TEST_BUS');
  static const StartTest START_TEST_RADIO =
      StartTest._(4, _omitEnumNames ? '' : 'START_TEST_RADIO');
  static const StartTest START_TEST_POWER =
      StartTest._(5, _omitEnumNames ? '' : 'START_TEST_POWER');
  static const StartTest START_TEST_MEMORY =
      StartTest._(6, _omitEnumNames ? '' : 'START_TEST_MEMORY');
  static const StartTest START_TEST_SOFTWARE =
      StartTest._(7, _omitEnumNames ? '' : 'START_TEST_SOFTWARE');
  static const StartTest START_TEST_MODULES =
      StartTest._(8, _omitEnumNames ? '' : 'START_TEST_MODULES');

  static const $core.List<StartTest> values = <StartTest>[
    START_TEST_UNSPECIFIED,
    START_TEST_SCREEN,
    START_TEST_TOUCH,
    START_TEST_BUS,
    START_TEST_RADIO,
    START_TEST_POWER,
    START_TEST_MEMORY,
    START_TEST_SOFTWARE,
    START_TEST_MODULES,
  ];

  static final $core.List<StartTest?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 8);
  static StartTest? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const StartTest._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
