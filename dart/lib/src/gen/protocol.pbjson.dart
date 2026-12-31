// This is a generated file - do not edit.
//
// Generated from protocol.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports
// ignore_for_file: unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use roleDescriptor instead')
const Role$json = {
  '1': 'Role',
  '2': [
    {'1': 'ROLE_UNSPECIFIED', '2': 0},
    {'1': 'ROLE_CORE', '2': 1},
    {'1': 'ROLE_DECK', '2': 2},
  ],
};

/// Descriptor for `Role`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List roleDescriptor = $convert.base64Decode(
    'CgRSb2xlEhQKEFJPTEVfVU5TUEVDSUZJRUQQABINCglST0xFX0NPUkUQARINCglST0xFX0RFQ0'
    'sQAg==');

@$core.Deprecated('Use moduleTypeDescriptor instead')
const ModuleType$json = {
  '1': 'ModuleType',
  '2': [
    {'1': 'MODULE_TYPE_UNSPECIFIED', '2': 0},
    {'1': 'MODULE_TYPE_CORE', '2': 1},
    {'1': 'MODULE_TYPE_DECK', '2': 2},
    {'1': 'MODULE_TYPE_STRIP_MASTER', '2': 3},
    {'1': 'MODULE_TYPE_STRIP_CHANNEL', '2': 4},
    {'1': 'MODULE_TYPE_ENCODER_DECK', '2': 5},
    {'1': 'MODULE_TYPE_BAY', '2': 6},
  ],
};

/// Descriptor for `ModuleType`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List moduleTypeDescriptor = $convert.base64Decode(
    'CgpNb2R1bGVUeXBlEhsKF01PRFVMRV9UWVBFX1VOU1BFQ0lGSUVEEAASFAoQTU9EVUxFX1RZUE'
    'VfQ09SRRABEhQKEE1PRFVMRV9UWVBFX0RFQ0sQAhIcChhNT0RVTEVfVFlQRV9TVFJJUF9NQVNU'
    'RVIQAxIdChlNT0RVTEVfVFlQRV9TVFJJUF9DSEFOTkVMEAQSHAoYTU9EVUxFX1RZUEVfRU5DT0'
    'RFUl9ERUNLEAUSEwoPTU9EVUxFX1RZUEVfQkFZEAY=');

@$core.Deprecated('Use edgeDescriptor instead')
const Edge$json = {
  '1': 'Edge',
  '2': [
    {'1': 'EDGE_UNSPECIFIED', '2': 0},
    {'1': 'EDGE_LEFT', '2': 1},
    {'1': 'EDGE_RIGHT', '2': 2},
  ],
};

/// Descriptor for `Edge`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List edgeDescriptor = $convert.base64Decode(
    'CgRFZGdlEhQKEEVER0VfVU5TUEVDSUZJRUQQABINCglFREdFX0xFRlQQARIOCgpFREdFX1JJR0'
    'hUEAI=');

@$core.Deprecated('Use moduleStateDescriptor instead')
const ModuleState$json = {
  '1': 'ModuleState',
  '2': [
    {'1': 'MODULE_STATE_UNSPECIFIED', '2': 0},
    {'1': 'MODULE_STATE_STARTING', '2': 1},
    {'1': 'MODULE_STATE_READY', '2': 2},
    {'1': 'MODULE_STATE_LIMITED', '2': 3},
    {'1': 'MODULE_STATE_UPDATING', '2': 4},
    {'1': 'MODULE_STATE_INCOMPATIBLE', '2': 5},
    {'1': 'MODULE_STATE_OVER_LIMIT', '2': 6},
    {'1': 'MODULE_STATE_FAULT', '2': 7},
    {'1': 'MODULE_STATE_DETACHED', '2': 8},
  ],
};

/// Descriptor for `ModuleState`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List moduleStateDescriptor = $convert.base64Decode(
    'CgtNb2R1bGVTdGF0ZRIcChhNT0RVTEVfU1RBVEVfVU5TUEVDSUZJRUQQABIZChVNT0RVTEVfU1'
    'RBVEVfU1RBUlRJTkcQARIWChJNT0RVTEVfU1RBVEVfUkVBRFkQAhIYChRNT0RVTEVfU1RBVEVf'
    'TElNSVRFRBADEhkKFU1PRFVMRV9TVEFURV9VUERBVElORxAEEh0KGU1PRFVMRV9TVEFURV9JTk'
    'NPTVBBVElCTEUQBRIbChdNT0RVTEVfU1RBVEVfT1ZFUl9MSU1JVBAGEhYKEk1PRFVMRV9TVEFU'
    'RV9GQVVMVBAHEhkKFU1PRFVMRV9TVEFURV9ERVRBQ0hFRBAI');

@$core.Deprecated('Use controlKindDescriptor instead')
const ControlKind$json = {
  '1': 'ControlKind',
  '2': [
    {'1': 'CONTROL_KIND_UNSPECIFIED', '2': 0},
    {'1': 'CONTROL_KIND_KEY', '2': 1},
    {'1': 'CONTROL_KIND_ENCODER', '2': 2},
    {'1': 'CONTROL_KIND_FADER', '2': 3},
  ],
};

/// Descriptor for `ControlKind`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List controlKindDescriptor = $convert.base64Decode(
    'CgtDb250cm9sS2luZBIcChhDT05UUk9MX0tJTkRfVU5TUEVDSUZJRUQQABIUChBDT05UUk9MX0'
    'tJTkRfS0VZEAESGAoUQ09OVFJPTF9LSU5EX0VOQ09ERVIQAhIWChJDT05UUk9MX0tJTkRfRkFE'
    'RVIQAw==');

@$core.Deprecated('Use moduleFaultDescriptor instead')
const ModuleFault$json = {
  '1': 'ModuleFault',
  '2': [
    {'1': 'MODULE_FAULT_UNSPECIFIED', '2': 0},
    {'1': 'MODULE_FAULT_FADER_STALL', '2': 1},
    {'1': 'MODULE_FAULT_BUS_ERRORS', '2': 2},
    {'1': 'MODULE_FAULT_BAY_FUSE', '2': 3},
    {'1': 'MODULE_FAULT_EDGE_OVERCURRENT', '2': 4},
    {'1': 'MODULE_FAULT_EDGE_BUS_STUCK', '2': 5},
    {'1': 'MODULE_FAULT_ADDRESS_CONFLICT', '2': 6},
    {'1': 'MODULE_FAULT_FADER_MISSING', '2': 7},
    {'1': 'MODULE_FAULT_FADER_VERSION', '2': 8},
  ],
};

/// Descriptor for `ModuleFault`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List moduleFaultDescriptor = $convert.base64Decode(
    'CgtNb2R1bGVGYXVsdBIcChhNT0RVTEVfRkFVTFRfVU5TUEVDSUZJRUQQABIcChhNT0RVTEVfRk'
    'FVTFRfRkFERVJfU1RBTEwQARIbChdNT0RVTEVfRkFVTFRfQlVTX0VSUk9SUxACEhkKFU1PRFVM'
    'RV9GQVVMVF9CQVlfRlVTRRADEiEKHU1PRFVMRV9GQVVMVF9FREdFX09WRVJDVVJSRU5UEAQSHw'
    'obTU9EVUxFX0ZBVUxUX0VER0VfQlVTX1NUVUNLEAUSIQodTU9EVUxFX0ZBVUxUX0FERFJFU1Nf'
    'Q09ORkxJQ1QQBhIeChpNT0RVTEVfRkFVTFRfRkFERVJfTUlTU0lORxAHEh4KGk1PRFVMRV9GQV'
    'VMVF9GQURFUl9WRVJTSU9OEAg=');

@$core.Deprecated('Use linkModeDescriptor instead')
const LinkMode$json = {
  '1': 'LinkMode',
  '2': [
    {'1': 'LINK_MODE_UNSPECIFIED', '2': 0},
    {'1': 'LINK_MODE_USB_MIDI', '2': 1},
    {'1': 'LINK_MODE_USB_SERIAL', '2': 2},
    {'1': 'LINK_MODE_WIFI', '2': 3},
    {'1': 'LINK_MODE_BLUETOOTH', '2': 4},
  ],
};

/// Descriptor for `LinkMode`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List linkModeDescriptor = $convert.base64Decode(
    'CghMaW5rTW9kZRIZChVMSU5LX01PREVfVU5TUEVDSUZJRUQQABIWChJMSU5LX01PREVfVVNCX0'
    '1JREkQARIYChRMSU5LX01PREVfVVNCX1NFUklBTBACEhIKDkxJTktfTU9ERV9XSUZJEAMSFwoT'
    'TElOS19NT0RFX0JMVUVUT09USBAE');

@$core.Deprecated('Use featureDescriptor instead')
const Feature$json = {
  '1': 'Feature',
  '2': [
    {'1': 'FEATURE_UNSPECIFIED', '2': 0},
    {'1': 'FEATURE_RESET_DECKS', '2': 1},
    {'1': 'FEATURE_GO_BACK', '2': 2},
    {'1': 'FEATURE_TOUR_START', '2': 3},
    {'1': 'FEATURE_LOCK_CHANGE', '2': 4},
    {'1': 'FEATURE_DEMO_CONTROL', '2': 5},
    {'1': 'FEATURE_LOCK_CODE', '2': 6},
  ],
};

/// Descriptor for `Feature`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List featureDescriptor = $convert.base64Decode(
    'CgdGZWF0dXJlEhcKE0ZFQVRVUkVfVU5TUEVDSUZJRUQQABIXChNGRUFUVVJFX1JFU0VUX0RFQ0'
    'tTEAESEwoPRkVBVFVSRV9HT19CQUNLEAISFgoSRkVBVFVSRV9UT1VSX1NUQVJUEAMSFwoTRkVB'
    'VFVSRV9MT0NLX0NIQU5HRRAEEhgKFEZFQVRVUkVfREVNT19DT05UUk9MEAUSFQoRRkVBVFVSRV'
    '9MT0NLX0NPREUQBg==');

@$core.Deprecated('Use resultCodeDescriptor instead')
const ResultCode$json = {
  '1': 'ResultCode',
  '2': [
    {'1': 'RESULT_CODE_UNSPECIFIED', '2': 0},
    {'1': 'RESULT_CODE_OK', '2': 1},
    {'1': 'RESULT_CODE_BAD_LENGTH', '2': 2},
    {'1': 'RESULT_CODE_BAD_CRC', '2': 3},
    {'1': 'RESULT_CODE_UNKNOWN_MESSAGE', '2': 4},
    {'1': 'RESULT_CODE_BAD_VERSION', '2': 5},
    {'1': 'RESULT_CODE_NOT_ALLOWED', '2': 6},
    {'1': 'RESULT_CODE_NOT_FOUND', '2': 7},
    {'1': 'RESULT_CODE_NO_SPACE', '2': 8},
    {'1': 'RESULT_CODE_BUSY', '2': 9},
    {'1': 'RESULT_CODE_CONFLICT', '2': 10},
    {'1': 'RESULT_CODE_BAD_VALUE', '2': 11},
    {'1': 'RESULT_CODE_ON_AIR', '2': 12},
    {'1': 'RESULT_CODE_FAILED', '2': 13},
    {'1': 'RESULT_CODE_ABORTED', '2': 14},
    {'1': 'RESULT_CODE_TOO_OLD', '2': 15},
    {'1': 'RESULT_CODE_LOCKED', '2': 16},
  ],
};

/// Descriptor for `ResultCode`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List resultCodeDescriptor = $convert.base64Decode(
    'CgpSZXN1bHRDb2RlEhsKF1JFU1VMVF9DT0RFX1VOU1BFQ0lGSUVEEAASEgoOUkVTVUxUX0NPRE'
    'VfT0sQARIaChZSRVNVTFRfQ09ERV9CQURfTEVOR1RIEAISFwoTUkVTVUxUX0NPREVfQkFEX0NS'
    'QxADEh8KG1JFU1VMVF9DT0RFX1VOS05PV05fTUVTU0FHRRAEEhsKF1JFU1VMVF9DT0RFX0JBRF'
    '9WRVJTSU9OEAUSGwoXUkVTVUxUX0NPREVfTk9UX0FMTE9XRUQQBhIZChVSRVNVTFRfQ09ERV9O'
    'T1RfRk9VTkQQBxIYChRSRVNVTFRfQ09ERV9OT19TUEFDRRAIEhQKEFJFU1VMVF9DT0RFX0JVU1'
    'kQCRIYChRSRVNVTFRfQ09ERV9DT05GTElDVBAKEhkKFVJFU1VMVF9DT0RFX0JBRF9WQUxVRRAL'
    'EhYKElJFU1VMVF9DT0RFX09OX0FJUhAMEhYKElJFU1VMVF9DT0RFX0ZBSUxFRBANEhcKE1JFU1'
    'VMVF9DT0RFX0FCT1JURUQQDhIXChNSRVNVTFRfQ09ERV9UT09fT0xEEA8SFgoSUkVTVUxUX0NP'
    'REVfTE9DS0VEEBA=');

@$core.Deprecated('Use requestKindDescriptor instead')
const RequestKind$json = {
  '1': 'RequestKind',
  '2': [
    {'1': 'REQUEST_KIND_UNSPECIFIED', '2': 0},
    {'1': 'REQUEST_KIND_INVENTORY', '2': 1},
    {'1': 'REQUEST_KIND_PROFILE_LIST', '2': 2},
    {'1': 'REQUEST_KIND_SETTINGS', '2': 3},
    {'1': 'REQUEST_KIND_KEY_FILE_LIST', '2': 4},
    {'1': 'REQUEST_KIND_WIFI_SCAN', '2': 5},
    {'1': 'REQUEST_KIND_WIFI_STATUS', '2': 6},
    {'1': 'REQUEST_KIND_PAIRING_LIST', '2': 7},
    {'1': 'REQUEST_KIND_DIAGNOSTICS', '2': 8},
    {'1': 'REQUEST_KIND_POWER', '2': 9},
    {'1': 'REQUEST_KIND_VERSIONS', '2': 10},
    {'1': 'REQUEST_KIND_LOG', '2': 11},
    {'1': 'REQUEST_KIND_DEMO', '2': 12},
    {'1': 'REQUEST_KIND_UNLOCK_CHALLENGE', '2': 13},
    {'1': 'REQUEST_KIND_LOCK', '2': 14},
  ],
};

/// Descriptor for `RequestKind`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List requestKindDescriptor = $convert.base64Decode(
    'CgtSZXF1ZXN0S2luZBIcChhSRVFVRVNUX0tJTkRfVU5TUEVDSUZJRUQQABIaChZSRVFVRVNUX0'
    'tJTkRfSU5WRU5UT1JZEAESHQoZUkVRVUVTVF9LSU5EX1BST0ZJTEVfTElTVBACEhkKFVJFUVVF'
    'U1RfS0lORF9TRVRUSU5HUxADEh4KGlJFUVVFU1RfS0lORF9LRVlfRklMRV9MSVNUEAQSGgoWUk'
    'VRVUVTVF9LSU5EX1dJRklfU0NBThAFEhwKGFJFUVVFU1RfS0lORF9XSUZJX1NUQVRVUxAGEh0K'
    'GVJFUVVFU1RfS0lORF9QQUlSSU5HX0xJU1QQBxIcChhSRVFVRVNUX0tJTkRfRElBR05PU1RJQ1'
    'MQCBIWChJSRVFVRVNUX0tJTkRfUE9XRVIQCRIZChVSRVFVRVNUX0tJTkRfVkVSU0lPTlMQChIU'
    'ChBSRVFVRVNUX0tJTkRfTE9HEAsSFQoRUkVRVUVTVF9LSU5EX0RFTU8QDBIhCh1SRVFVRVNUX0'
    'tJTkRfVU5MT0NLX0NIQUxMRU5HRRANEhUKEVJFUVVFU1RfS0lORF9MT0NLEA4=');

@$core.Deprecated('Use keyUiStateDescriptor instead')
const KeyUiState$json = {
  '1': 'KeyUiState',
  '2': [
    {'1': 'KEY_UI_STATE_UNSPECIFIED', '2': 0},
    {'1': 'KEY_UI_STATE_IDLE', '2': 1},
    {'1': 'KEY_UI_STATE_ACTIVE', '2': 2},
    {'1': 'KEY_UI_STATE_DISABLED', '2': 3},
    {'1': 'KEY_UI_STATE_WARNING', '2': 4},
    {'1': 'KEY_UI_STATE_WAITING', '2': 5},
  ],
};

/// Descriptor for `KeyUiState`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List keyUiStateDescriptor = $convert.base64Decode(
    'CgpLZXlVaVN0YXRlEhwKGEtFWV9VSV9TVEFURV9VTlNQRUNJRklFRBAAEhUKEUtFWV9VSV9TVE'
    'FURV9JRExFEAESFwoTS0VZX1VJX1NUQVRFX0FDVElWRRACEhkKFUtFWV9VSV9TVEFURV9ESVNB'
    'QkxFRBADEhgKFEtFWV9VSV9TVEFURV9XQVJOSU5HEAQSGAoUS0VZX1VJX1NUQVRFX1dBSVRJTk'
    'cQBQ==');

@$core.Deprecated('Use ringStyleDescriptor instead')
const RingStyle$json = {
  '1': 'RingStyle',
  '2': [
    {'1': 'RING_STYLE_UNSPECIFIED', '2': 0},
    {'1': 'RING_STYLE_LEVEL', '2': 1},
    {'1': 'RING_STYLE_CENTER', '2': 2},
    {'1': 'RING_STYLE_DOT', '2': 3},
    {'1': 'RING_STYLE_OFF', '2': 4},
  ],
};

/// Descriptor for `RingStyle`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List ringStyleDescriptor = $convert.base64Decode(
    'CglSaW5nU3R5bGUSGgoWUklOR19TVFlMRV9VTlNQRUNJRklFRBAAEhQKEFJJTkdfU1RZTEVfTE'
    'VWRUwQARIVChFSSU5HX1NUWUxFX0NFTlRFUhACEhIKDlJJTkdfU1RZTEVfRE9UEAMSEgoOUklO'
    'R19TVFlMRV9PRkYQBA==');

@$core.Deprecated('Use outputStateDescriptor instead')
const OutputState$json = {
  '1': 'OutputState',
  '2': [
    {'1': 'OUTPUT_STATE_UNSPECIFIED', '2': 0},
    {'1': 'OUTPUT_STATE_IDLE', '2': 1},
    {'1': 'OUTPUT_STATE_STARTING', '2': 2},
    {'1': 'OUTPUT_STATE_LIVE', '2': 3},
    {'1': 'OUTPUT_STATE_STOPPING', '2': 4},
    {'1': 'OUTPUT_STATE_ERROR', '2': 5},
  ],
};

/// Descriptor for `OutputState`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List outputStateDescriptor = $convert.base64Decode(
    'CgtPdXRwdXRTdGF0ZRIcChhPVVRQVVRfU1RBVEVfVU5TUEVDSUZJRUQQABIVChFPVVRQVVRfU1'
    'RBVEVfSURMRRABEhkKFU9VVFBVVF9TVEFURV9TVEFSVElORxACEhUKEU9VVFBVVF9TVEFURV9M'
    'SVZFEAMSGQoVT1VUUFVUX1NUQVRFX1NUT1BQSU5HEAQSFgoST1VUUFVUX1NUQVRFX0VSUk9SEA'
    'U=');

@$core.Deprecated('Use directorModeDescriptor instead')
const DirectorMode$json = {
  '1': 'DirectorMode',
  '2': [
    {'1': 'DIRECTOR_MODE_UNSPECIFIED', '2': 0},
    {'1': 'DIRECTOR_MODE_AUTO', '2': 1},
    {'1': 'DIRECTOR_MODE_MANUAL', '2': 2},
    {'1': 'DIRECTOR_MODE_UNAVAILABLE', '2': 3},
  ],
};

/// Descriptor for `DirectorMode`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List directorModeDescriptor = $convert.base64Decode(
    'CgxEaXJlY3Rvck1vZGUSHQoZRElSRUNUT1JfTU9ERV9VTlNQRUNJRklFRBAAEhYKEkRJUkVDVE'
    '9SX01PREVfQVVUTxABEhgKFERJUkVDVE9SX01PREVfTUFOVUFMEAISHQoZRElSRUNUT1JfTU9E'
    'RV9VTkFWQUlMQUJMRRAD');

@$core.Deprecated('Use themeDescriptor instead')
const Theme$json = {
  '1': 'Theme',
  '2': [
    {'1': 'THEME_UNSPECIFIED', '2': 0},
    {'1': 'THEME_DARK', '2': 1},
    {'1': 'THEME_LIGHT', '2': 2},
    {'1': 'THEME_HOST', '2': 3},
  ],
};

/// Descriptor for `Theme`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List themeDescriptor = $convert.base64Decode(
    'CgVUaGVtZRIVChFUSEVNRV9VTlNQRUNJRklFRBAAEg4KClRIRU1FX0RBUksQARIPCgtUSEVNRV'
    '9MSUdIVBACEg4KClRIRU1FX0hPU1QQAw==');

@$core.Deprecated('Use actionKindDescriptor instead')
const ActionKind$json = {
  '1': 'ActionKind',
  '2': [
    {'1': 'ACTION_KIND_UNSPECIFIED', '2': 0},
    {'1': 'ACTION_KIND_SCENE_TO_PROGRAM', '2': 10},
    {'1': 'ACTION_KIND_SCENE_TO_PREVIEW', '2': 11},
    {'1': 'ACTION_KIND_PREVIEW_TO_PROGRAM', '2': 12},
    {'1': 'ACTION_KIND_SCENE_NEXT', '2': 13},
    {'1': 'ACTION_KIND_SCENE_PREVIOUS', '2': 14},
    {'1': 'ACTION_KIND_DIRECTOR_SCENE', '2': 15},
    {'1': 'ACTION_KIND_ORBIT_SCENE', '2': 16},
    {'1': 'ACTION_KIND_CAMERA_TO_PROGRAM', '2': 17},
    {'1': 'ACTION_KIND_DIRECTOR_MODE_TOGGLE', '2': 30},
    {'1': 'ACTION_KIND_DIRECTOR_PAUSE_TOGGLE', '2': 31},
    {'1': 'ACTION_KIND_DIRECTOR_SWITCH_NOW', '2': 32},
    {'1': 'ACTION_KIND_STREAM_START', '2': 40},
    {'1': 'ACTION_KIND_STREAM_STOP', '2': 41},
    {'1': 'ACTION_KIND_STREAM_TOGGLE', '2': 42},
    {'1': 'ACTION_KIND_STREAM_RESUME', '2': 43},
    {'1': 'ACTION_KIND_RECORDING_START', '2': 44},
    {'1': 'ACTION_KIND_RECORDING_STOP', '2': 45},
    {'1': 'ACTION_KIND_RECORDING_TOGGLE', '2': 46},
    {'1': 'ACTION_KIND_CHANNEL_VOLUME', '2': 60},
    {'1': 'ACTION_KIND_MASTER_VOLUME', '2': 61},
    {'1': 'ACTION_KIND_OVERLAY_VOLUME', '2': 62},
    {'1': 'ACTION_KIND_CHANNEL_MUTE', '2': 63},
    {'1': 'ACTION_KIND_MASTER_MUTE', '2': 64},
    {'1': 'ACTION_KIND_OVERLAY_MUTE', '2': 65},
    {'1': 'ACTION_KIND_CHANNEL_SOLO', '2': 66},
    {'1': 'ACTION_KIND_CHANNEL_PAN', '2': 67},
    {'1': 'ACTION_KIND_CHANNEL_TRIM', '2': 68},
    {'1': 'ACTION_KIND_CHANNEL_MONITOR', '2': 69},
    {'1': 'ACTION_KIND_PUSH_TO_TALK', '2': 70},
    {'1': 'ACTION_KIND_PUSH_TO_MUTE', '2': 71},
    {'1': 'ACTION_KIND_EFFECT_TOGGLE', '2': 72},
    {'1': 'ACTION_KIND_EFFECT_PARAMETER', '2': 73},
    {'1': 'ACTION_KIND_SOUND_TOGGLE', '2': 90},
    {'1': 'ACTION_KIND_VIDEO_TOGGLE', '2': 91},
    {'1': 'ACTION_KIND_VIDEO_RESTART', '2': 92},
    {'1': 'ACTION_KIND_LAYER_TOGGLE', '2': 93},
    {'1': 'ACTION_KIND_PROFILE', '2': 110},
    {'1': 'ACTION_KIND_PROFILE_NEXT', '2': 111},
    {'1': 'ACTION_KIND_KEY_PAGE', '2': 112},
    {'1': 'ACTION_KIND_KEY_PAGE_NEXT', '2': 113},
    {'1': 'ACTION_KIND_ENCODER_BANK_NEXT', '2': 114},
    {'1': 'ACTION_KIND_SESSION_LAYOUT', '2': 115},
    {'1': 'ACTION_KIND_SCREEN_VIEW', '2': 116},
    {'1': 'ACTION_KIND_BRIGHTNESS', '2': 117},
    {'1': 'ACTION_KIND_BRIGHTNESS_AUTO_TOGGLE', '2': 118},
  ],
};

/// Descriptor for `ActionKind`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List actionKindDescriptor = $convert.base64Decode(
    'CgpBY3Rpb25LaW5kEhsKF0FDVElPTl9LSU5EX1VOU1BFQ0lGSUVEEAASIAocQUNUSU9OX0tJTk'
    'RfU0NFTkVfVE9fUFJPR1JBTRAKEiAKHEFDVElPTl9LSU5EX1NDRU5FX1RPX1BSRVZJRVcQCxIi'
    'Ch5BQ1RJT05fS0lORF9QUkVWSUVXX1RPX1BST0dSQU0QDBIaChZBQ1RJT05fS0lORF9TQ0VORV'
    '9ORVhUEA0SHgoaQUNUSU9OX0tJTkRfU0NFTkVfUFJFVklPVVMQDhIeChpBQ1RJT05fS0lORF9E'
    'SVJFQ1RPUl9TQ0VORRAPEhsKF0FDVElPTl9LSU5EX09SQklUX1NDRU5FEBASIQodQUNUSU9OX0'
    'tJTkRfQ0FNRVJBX1RPX1BST0dSQU0QERIkCiBBQ1RJT05fS0lORF9ESVJFQ1RPUl9NT0RFX1RP'
    'R0dMRRAeEiUKIUFDVElPTl9LSU5EX0RJUkVDVE9SX1BBVVNFX1RPR0dMRRAfEiMKH0FDVElPTl'
    '9LSU5EX0RJUkVDVE9SX1NXSVRDSF9OT1cQIBIcChhBQ1RJT05fS0lORF9TVFJFQU1fU1RBUlQQ'
    'KBIbChdBQ1RJT05fS0lORF9TVFJFQU1fU1RPUBApEh0KGUFDVElPTl9LSU5EX1NUUkVBTV9UT0'
    'dHTEUQKhIdChlBQ1RJT05fS0lORF9TVFJFQU1fUkVTVU1FECsSHwobQUNUSU9OX0tJTkRfUkVD'
    'T1JESU5HX1NUQVJUECwSHgoaQUNUSU9OX0tJTkRfUkVDT1JESU5HX1NUT1AQLRIgChxBQ1RJT0'
    '5fS0lORF9SRUNPUkRJTkdfVE9HR0xFEC4SHgoaQUNUSU9OX0tJTkRfQ0hBTk5FTF9WT0xVTUUQ'
    'PBIdChlBQ1RJT05fS0lORF9NQVNURVJfVk9MVU1FED0SHgoaQUNUSU9OX0tJTkRfT1ZFUkxBWV'
    '9WT0xVTUUQPhIcChhBQ1RJT05fS0lORF9DSEFOTkVMX01VVEUQPxIbChdBQ1RJT05fS0lORF9N'
    'QVNURVJfTVVURRBAEhwKGEFDVElPTl9LSU5EX09WRVJMQVlfTVVURRBBEhwKGEFDVElPTl9LSU'
    '5EX0NIQU5ORUxfU09MTxBCEhsKF0FDVElPTl9LSU5EX0NIQU5ORUxfUEFOEEMSHAoYQUNUSU9O'
    'X0tJTkRfQ0hBTk5FTF9UUklNEEQSHwobQUNUSU9OX0tJTkRfQ0hBTk5FTF9NT05JVE9SEEUSHA'
    'oYQUNUSU9OX0tJTkRfUFVTSF9UT19UQUxLEEYSHAoYQUNUSU9OX0tJTkRfUFVTSF9UT19NVVRF'
    'EEcSHQoZQUNUSU9OX0tJTkRfRUZGRUNUX1RPR0dMRRBIEiAKHEFDVElPTl9LSU5EX0VGRkVDVF'
    '9QQVJBTUVURVIQSRIcChhBQ1RJT05fS0lORF9TT1VORF9UT0dHTEUQWhIcChhBQ1RJT05fS0lO'
    'RF9WSURFT19UT0dHTEUQWxIdChlBQ1RJT05fS0lORF9WSURFT19SRVNUQVJUEFwSHAoYQUNUSU'
    '9OX0tJTkRfTEFZRVJfVE9HR0xFEF0SFwoTQUNUSU9OX0tJTkRfUFJPRklMRRBuEhwKGEFDVElP'
    'Tl9LSU5EX1BST0ZJTEVfTkVYVBBvEhgKFEFDVElPTl9LSU5EX0tFWV9QQUdFEHASHQoZQUNUSU'
    '9OX0tJTkRfS0VZX1BBR0VfTkVYVBBxEiEKHUFDVElPTl9LSU5EX0VOQ09ERVJfQkFOS19ORVhU'
    'EHISHgoaQUNUSU9OX0tJTkRfU0VTU0lPTl9MQVlPVVQQcxIbChdBQ1RJT05fS0lORF9TQ1JFRU'
    '5fVklFVxB0EhoKFkFDVElPTl9LSU5EX0JSSUdIVE5FU1MQdRImCiJBQ1RJT05fS0lORF9CUklH'
    'SFRORVNTX0FVVE9fVE9HR0xFEHY=');

@$core.Deprecated('Use gestureDescriptor instead')
const Gesture$json = {
  '1': 'Gesture',
  '2': [
    {'1': 'GESTURE_UNSPECIFIED', '2': 0},
    {'1': 'GESTURE_PRESS', '2': 1},
    {'1': 'GESTURE_HOLD', '2': 2},
    {'1': 'GESTURE_TURN', '2': 3},
    {'1': 'GESTURE_MOVE', '2': 4},
  ],
};

/// Descriptor for `Gesture`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List gestureDescriptor = $convert.base64Decode(
    'CgdHZXN0dXJlEhcKE0dFU1RVUkVfVU5TUEVDSUZJRUQQABIRCg1HRVNUVVJFX1BSRVNTEAESEA'
    'oMR0VTVFVSRV9IT0xEEAISEAoMR0VTVFVSRV9UVVJOEAMSEAoMR0VTVFVSRV9NT1ZFEAQ=');

@$core.Deprecated('Use curveDescriptor instead')
const Curve$json = {
  '1': 'Curve',
  '2': [
    {'1': 'CURVE_UNSPECIFIED', '2': 0},
    {'1': 'CURVE_LINEAR', '2': 1},
    {'1': 'CURVE_AUDIO', '2': 2},
  ],
};

/// Descriptor for `Curve`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List curveDescriptor = $convert.base64Decode(
    'CgVDdXJ2ZRIVChFDVVJWRV9VTlNQRUNJRklFRBAAEhAKDENVUlZFX0xJTkVBUhABEg8KC0NVUl'
    'ZFX0FVRElPEAI=');

@$core.Deprecated('Use faceKindDescriptor instead')
const FaceKind$json = {
  '1': 'FaceKind',
  '2': [
    {'1': 'FACE_KIND_UNSPECIFIED', '2': 0},
    {'1': 'FACE_KIND_ICON', '2': 1},
    {'1': 'FACE_KIND_ANIMATED_ICON', '2': 2},
    {'1': 'FACE_KIND_GIF', '2': 3},
    {'1': 'FACE_KIND_CAMERA', '2': 4},
    {'1': 'FACE_KIND_TEXT', '2': 5},
  ],
};

/// Descriptor for `FaceKind`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List faceKindDescriptor = $convert.base64Decode(
    'CghGYWNlS2luZBIZChVGQUNFX0tJTkRfVU5TUEVDSUZJRUQQABISCg5GQUNFX0tJTkRfSUNPTh'
    'ABEhsKF0ZBQ0VfS0lORF9BTklNQVRFRF9JQ09OEAISEQoNRkFDRV9LSU5EX0dJRhADEhQKEEZB'
    'Q0VfS0lORF9DQU1FUkEQBBISCg5GQUNFX0tJTkRfVEVYVBAF');

@$core.Deprecated('Use playbackDescriptor instead')
const Playback$json = {
  '1': 'Playback',
  '2': [
    {'1': 'PLAYBACK_UNSPECIFIED', '2': 0},
    {'1': 'PLAYBACK_LOOP', '2': 1},
    {'1': 'PLAYBACK_ON_PRESS', '2': 2},
  ],
};

/// Descriptor for `Playback`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List playbackDescriptor = $convert.base64Decode(
    'CghQbGF5YmFjaxIYChRQTEFZQkFDS19VTlNQRUNJRklFRBAAEhEKDVBMQVlCQUNLX0xPT1AQAR'
    'IVChFQTEFZQkFDS19PTl9QUkVTUxAC');

@$core.Deprecated('Use widgetKindDescriptor instead')
const WidgetKind$json = {
  '1': 'WidgetKind',
  '2': [
    {'1': 'WIDGET_KIND_UNSPECIFIED', '2': 0},
    {'1': 'WIDGET_KIND_SCENES', '2': 1},
    {'1': 'WIDGET_KIND_STREAM', '2': 2},
    {'1': 'WIDGET_KIND_RECORDING', '2': 3},
    {'1': 'WIDGET_KIND_DIRECTOR', '2': 4},
    {'1': 'WIDGET_KIND_LEVELS', '2': 5},
    {'1': 'WIDGET_KIND_POWER', '2': 6},
    {'1': 'WIDGET_KIND_BATTERY', '2': 7},
    {'1': 'WIDGET_KIND_LINK', '2': 8},
    {'1': 'WIDGET_KIND_PROFILE', '2': 9},
  ],
};

/// Descriptor for `WidgetKind`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List widgetKindDescriptor = $convert.base64Decode(
    'CgpXaWRnZXRLaW5kEhsKF1dJREdFVF9LSU5EX1VOU1BFQ0lGSUVEEAASFgoSV0lER0VUX0tJTk'
    'RfU0NFTkVTEAESFgoSV0lER0VUX0tJTkRfU1RSRUFNEAISGQoVV0lER0VUX0tJTkRfUkVDT1JE'
    'SU5HEAMSGAoUV0lER0VUX0tJTkRfRElSRUNUT1IQBBIWChJXSURHRVRfS0lORF9MRVZFTFMQBR'
    'IVChFXSURHRVRfS0lORF9QT1dFUhAGEhcKE1dJREdFVF9LSU5EX0JBVFRFUlkQBxIUChBXSURH'
    'RVRfS0lORF9MSU5LEAgSFwoTV0lER0VUX0tJTkRfUFJPRklMRRAJ');

@$core.Deprecated('Use sessionLayoutDescriptor instead')
const SessionLayout$json = {
  '1': 'SessionLayout',
  '2': [
    {'1': 'SESSION_LAYOUT_UNSPECIFIED', '2': 0},
    {'1': 'SESSION_LAYOUT_FACTORY', '2': 1},
    {'1': 'SESSION_LAYOUT_SCENES', '2': 2},
    {'1': 'SESSION_LAYOUT_AUDIO', '2': 3},
    {'1': 'SESSION_LAYOUT_DIRECTOR', '2': 4},
    {'1': 'SESSION_LAYOUT_CUSTOM', '2': 5},
  ],
};

/// Descriptor for `SessionLayout`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List sessionLayoutDescriptor = $convert.base64Decode(
    'Cg1TZXNzaW9uTGF5b3V0Eh4KGlNFU1NJT05fTEFZT1VUX1VOU1BFQ0lGSUVEEAASGgoWU0VTU0'
    'lPTl9MQVlPVVRfRkFDVE9SWRABEhkKFVNFU1NJT05fTEFZT1VUX1NDRU5FUxACEhgKFFNFU1NJ'
    'T05fTEFZT1VUX0FVRElPEAMSGwoXU0VTU0lPTl9MQVlPVVRfRElSRUNUT1IQBBIZChVTRVNTSU'
    '9OX0xBWU9VVF9DVVNUT00QBQ==');

@$core.Deprecated('Use fileFormatDescriptor instead')
const FileFormat$json = {
  '1': 'FileFormat',
  '2': [
    {'1': 'FILE_FORMAT_UNSPECIFIED', '2': 0},
    {'1': 'FILE_FORMAT_JPEG', '2': 1},
    {'1': 'FILE_FORMAT_GIF', '2': 2},
  ],
};

/// Descriptor for `FileFormat`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List fileFormatDescriptor = $convert.base64Decode(
    'CgpGaWxlRm9ybWF0EhsKF0ZJTEVfRk9STUFUX1VOU1BFQ0lGSUVEEAASFAoQRklMRV9GT1JNQV'
    'RfSlBFRxABEhMKD0ZJTEVfRk9STUFUX0dJRhAC');

@$core.Deprecated('Use updateStateDescriptor instead')
const UpdateState$json = {
  '1': 'UpdateState',
  '2': [
    {'1': 'UPDATE_STATE_UNSPECIFIED', '2': 0},
    {'1': 'UPDATE_STATE_WAITING', '2': 1},
    {'1': 'UPDATE_STATE_WRITING', '2': 2},
    {'1': 'UPDATE_STATE_RESTARTING', '2': 3},
    {'1': 'UPDATE_STATE_DONE', '2': 4},
    {'1': 'UPDATE_STATE_ROLLED_BACK', '2': 5},
    {'1': 'UPDATE_STATE_FAILED', '2': 6},
  ],
};

/// Descriptor for `UpdateState`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List updateStateDescriptor = $convert.base64Decode(
    'CgtVcGRhdGVTdGF0ZRIcChhVUERBVEVfU1RBVEVfVU5TUEVDSUZJRUQQABIYChRVUERBVEVfU1'
    'RBVEVfV0FJVElORxABEhgKFFVQREFURV9TVEFURV9XUklUSU5HEAISGwoXVVBEQVRFX1NUQVRF'
    'X1JFU1RBUlRJTkcQAxIVChFVUERBVEVfU1RBVEVfRE9ORRAEEhwKGFVQREFURV9TVEFURV9ST0'
    'xMRURfQkFDSxAFEhcKE1VQREFURV9TVEFURV9GQUlMRUQQBg==');

@$core.Deprecated('Use powerStateDescriptor instead')
const PowerState$json = {
  '1': 'PowerState',
  '2': [
    {'1': 'POWER_STATE_UNSPECIFIED', '2': 0},
    {'1': 'POWER_STATE_FULL', '2': 1},
    {'1': 'POWER_STATE_LIMITED', '2': 2},
    {'1': 'POWER_STATE_PD_REQUIRED', '2': 3},
    {'1': 'POWER_STATE_PD_TOO_WEAK', '2': 4},
  ],
};

/// Descriptor for `PowerState`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List powerStateDescriptor = $convert.base64Decode(
    'CgpQb3dlclN0YXRlEhsKF1BPV0VSX1NUQVRFX1VOU1BFQ0lGSUVEEAASFAoQUE9XRVJfU1RBVE'
    'VfRlVMTBABEhcKE1BPV0VSX1NUQVRFX0xJTUlURUQQAhIbChdQT1dFUl9TVEFURV9QRF9SRVFV'
    'SVJFRBADEhsKF1BPV0VSX1NUQVRFX1BEX1RPT19XRUFLEAQ=');

@$core.Deprecated('Use portKindDescriptor instead')
const PortKind$json = {
  '1': 'PortKind',
  '2': [
    {'1': 'PORT_KIND_UNSPECIFIED', '2': 0},
    {'1': 'PORT_KIND_DATA', '2': 1},
    {'1': 'PORT_KIND_PD', '2': 2},
  ],
};

/// Descriptor for `PortKind`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List portKindDescriptor = $convert.base64Decode(
    'CghQb3J0S2luZBIZChVQT1JUX0tJTkRfVU5TUEVDSUZJRUQQABISCg5QT1JUX0tJTkRfREFUQR'
    'ABEhAKDFBPUlRfS0lORF9QRBAC');

@$core.Deprecated('Use batteryStateDescriptor instead')
const BatteryState$json = {
  '1': 'BatteryState',
  '2': [
    {'1': 'BATTERY_STATE_UNSPECIFIED', '2': 0},
    {'1': 'BATTERY_STATE_DISCHARGING', '2': 1},
    {'1': 'BATTERY_STATE_CHARGING', '2': 2},
    {'1': 'BATTERY_STATE_FULL', '2': 3},
  ],
};

/// Descriptor for `BatteryState`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List batteryStateDescriptor = $convert.base64Decode(
    'CgxCYXR0ZXJ5U3RhdGUSHQoZQkFUVEVSWV9TVEFURV9VTlNQRUNJRklFRBAAEh0KGUJBVFRFUl'
    'lfU1RBVEVfRElTQ0hBUkdJTkcQARIaChZCQVRURVJZX1NUQVRFX0NIQVJHSU5HEAISFgoSQkFU'
    'VEVSWV9TVEFURV9GVUxMEAM=');

@$core.Deprecated('Use chargeSpeedDescriptor instead')
const ChargeSpeed$json = {
  '1': 'ChargeSpeed',
  '2': [
    {'1': 'CHARGE_SPEED_UNSPECIFIED', '2': 0},
    {'1': 'CHARGE_SPEED_SLOW', '2': 1},
    {'1': 'CHARGE_SPEED_NORMAL', '2': 2},
    {'1': 'CHARGE_SPEED_FAST', '2': 3},
  ],
};

/// Descriptor for `ChargeSpeed`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List chargeSpeedDescriptor = $convert.base64Decode(
    'CgtDaGFyZ2VTcGVlZBIcChhDSEFSR0VfU1BFRURfVU5TUEVDSUZJRUQQABIVChFDSEFSR0VfU1'
    'BFRURfU0xPVxABEhcKE0NIQVJHRV9TUEVFRF9OT1JNQUwQAhIVChFDSEFSR0VfU1BFRURfRkFT'
    'VBAD');

@$core.Deprecated('Use languageDescriptor instead')
const Language$json = {
  '1': 'Language',
  '2': [
    {'1': 'LANGUAGE_UNSPECIFIED', '2': 0},
    {'1': 'LANGUAGE_POLISH', '2': 1},
    {'1': 'LANGUAGE_ENGLISH', '2': 2},
  ],
};

/// Descriptor for `Language`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List languageDescriptor = $convert.base64Decode(
    'CghMYW5ndWFnZRIYChRMQU5HVUFHRV9VTlNQRUNJRklFRBAAEhMKD0xBTkdVQUdFX1BPTElTSB'
    'ABEhQKEExBTkdVQUdFX0VOR0xJU0gQAg==');

@$core.Deprecated('Use deckIdleDescriptor instead')
const DeckIdle$json = {
  '1': 'DeckIdle',
  '2': [
    {'1': 'DECK_IDLE_UNSPECIFIED', '2': 0},
    {'1': 'DECK_IDLE_DARK', '2': 1},
    {'1': 'DECK_IDLE_DIM', '2': 2},
    {'1': 'DECK_IDLE_BRIGHT', '2': 3},
  ],
};

/// Descriptor for `DeckIdle`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List deckIdleDescriptor = $convert.base64Decode(
    'CghEZWNrSWRsZRIZChVERUNLX0lETEVfVU5TUEVDSUZJRUQQABISCg5ERUNLX0lETEVfREFSSx'
    'ABEhEKDURFQ0tfSURMRV9ESU0QAhIUChBERUNLX0lETEVfQlJJR0hUEAM=');

@$core.Deprecated('Use startStyleDescriptor instead')
const StartStyle$json = {
  '1': 'StartStyle',
  '2': [
    {'1': 'START_STYLE_UNSPECIFIED', '2': 0},
    {'1': 'START_STYLE_DEFAULT', '2': 1},
    {'1': 'START_STYLE_SUNRISE', '2': 2},
    {'1': 'START_STYLE_TELEMETRY', '2': 3},
  ],
};

/// Descriptor for `StartStyle`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List startStyleDescriptor = $convert.base64Decode(
    'CgpTdGFydFN0eWxlEhsKF1NUQVJUX1NUWUxFX1VOU1BFQ0lGSUVEEAASFwoTU1RBUlRfU1RZTE'
    'VfREVGQVVMVBABEhcKE1NUQVJUX1NUWUxFX1NVTlJJU0UQAhIZChVTVEFSVF9TVFlMRV9URUxF'
    'TUVUUlkQAw==');

@$core.Deprecated('Use deckStartDescriptor instead')
const DeckStart$json = {
  '1': 'DeckStart',
  '2': [
    {'1': 'DECK_START_UNSPECIFIED', '2': 0},
    {'1': 'DECK_START_AS_CORE', '2': 1},
    {'1': 'DECK_START_SIGN', '2': 2},
    {'1': 'DECK_START_WORDMARK', '2': 3},
    {'1': 'DECK_START_TESTS', '2': 4},
  ],
};

/// Descriptor for `DeckStart`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List deckStartDescriptor = $convert.base64Decode(
    'CglEZWNrU3RhcnQSGgoWREVDS19TVEFSVF9VTlNQRUNJRklFRBAAEhYKEkRFQ0tfU1RBUlRfQV'
    'NfQ09SRRABEhMKD0RFQ0tfU1RBUlRfU0lHThACEhcKE0RFQ0tfU1RBUlRfV09SRE1BUksQAxIU'
    'ChBERUNLX1NUQVJUX1RFU1RTEAQ=');

@$core.Deprecated('Use startSoundDescriptor instead')
const StartSound$json = {
  '1': 'StartSound',
  '2': [
    {'1': 'START_SOUND_UNSPECIFIED', '2': 0},
    {'1': 'START_SOUND_OFF', '2': 1},
    {'1': 'START_SOUND_SIGNAL', '2': 2},
    {'1': 'START_SOUND_PULSE', '2': 3},
    {'1': 'START_SOUND_ORBIT', '2': 4},
  ],
};

/// Descriptor for `StartSound`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List startSoundDescriptor = $convert.base64Decode(
    'CgpTdGFydFNvdW5kEhsKF1NUQVJUX1NPVU5EX1VOU1BFQ0lGSUVEEAASEwoPU1RBUlRfU09VTk'
    'RfT0ZGEAESFgoSU1RBUlRfU09VTkRfU0lHTkFMEAISFQoRU1RBUlRfU09VTkRfUFVMU0UQAxIV'
    'ChFTVEFSVF9TT1VORF9PUkJJVBAE');

@$core.Deprecated('Use keyCaptionsDescriptor instead')
const KeyCaptions$json = {
  '1': 'KeyCaptions',
  '2': [
    {'1': 'KEY_CAPTIONS_UNSPECIFIED', '2': 0},
    {'1': 'KEY_CAPTIONS_ALWAYS', '2': 1},
    {'1': 'KEY_CAPTIONS_BRIEFLY', '2': 2},
    {'1': 'KEY_CAPTIONS_NEVER', '2': 3},
  ],
};

/// Descriptor for `KeyCaptions`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List keyCaptionsDescriptor = $convert.base64Decode(
    'CgtLZXlDYXB0aW9ucxIcChhLRVlfQ0FQVElPTlNfVU5TUEVDSUZJRUQQABIXChNLRVlfQ0FQVE'
    'lPTlNfQUxXQVlTEAESGAoUS0VZX0NBUFRJT05TX0JSSUVGTFkQAhIWChJLRVlfQ0FQVElPTlNf'
    'TkVWRVIQAw==');

@$core.Deprecated('Use demoContentDescriptor instead')
const DemoContent$json = {
  '1': 'DemoContent',
  '2': [
    {'1': 'DEMO_CONTENT_UNSPECIFIED', '2': 0},
    {'1': 'DEMO_CONTENT_SHOW', '2': 1},
    {'1': 'DEMO_CONTENT_PLAYGROUND', '2': 2},
    {'1': 'DEMO_CONTENT_GUIDE', '2': 3},
    {'1': 'DEMO_CONTENT_SESSION', '2': 4},
  ],
};

/// Descriptor for `DemoContent`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List demoContentDescriptor = $convert.base64Decode(
    'CgtEZW1vQ29udGVudBIcChhERU1PX0NPTlRFTlRfVU5TUEVDSUZJRUQQABIVChFERU1PX0NPTl'
    'RFTlRfU0hPVxABEhsKF0RFTU9fQ09OVEVOVF9QTEFZR1JPVU5EEAISFgoSREVNT19DT05URU5U'
    'X0dVSURFEAMSGAoUREVNT19DT05URU5UX1NFU1NJT04QBA==');

@$core.Deprecated('Use demoSceneDescriptor instead')
const DemoScene$json = {
  '1': 'DemoScene',
  '2': [
    {'1': 'DEMO_SCENE_UNSPECIFIED', '2': 0},
    {'1': 'DEMO_SCENE_BREATH', '2': 1},
    {'1': 'DEMO_SCENE_WAVE', '2': 2},
    {'1': 'DEMO_SCENE_MIRROR', '2': 3},
    {'1': 'DEMO_SCENE_CHASE', '2': 4},
    {'1': 'DEMO_SCENE_MIX', '2': 5},
  ],
};

/// Descriptor for `DemoScene`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List demoSceneDescriptor = $convert.base64Decode(
    'CglEZW1vU2NlbmUSGgoWREVNT19TQ0VORV9VTlNQRUNJRklFRBAAEhUKEURFTU9fU0NFTkVfQl'
    'JFQVRIEAESEwoPREVNT19TQ0VORV9XQVZFEAISFQoRREVNT19TQ0VORV9NSVJST1IQAxIUChBE'
    'RU1PX1NDRU5FX0NIQVNFEAQSEgoOREVNT19TQ0VORV9NSVgQBQ==');

@$core.Deprecated('Use demoFadersDescriptor instead')
const DemoFaders$json = {
  '1': 'DemoFaders',
  '2': [
    {'1': 'DEMO_FADERS_UNSPECIFIED', '2': 0},
    {'1': 'DEMO_FADERS_FOLLOW', '2': 1},
    {'1': 'DEMO_FADERS_MIRROR', '2': 2},
    {'1': 'DEMO_FADERS_FREE', '2': 3},
  ],
};

/// Descriptor for `DemoFaders`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List demoFadersDescriptor = $convert.base64Decode(
    'CgpEZW1vRmFkZXJzEhsKF0RFTU9fRkFERVJTX1VOU1BFQ0lGSUVEEAASFgoSREVNT19GQURFUl'
    'NfRk9MTE9XEAESFgoSREVNT19GQURFUlNfTUlSUk9SEAISFAoQREVNT19GQURFUlNfRlJFRRAD');

@$core.Deprecated('Use lockKindDescriptor instead')
const LockKind$json = {
  '1': 'LockKind',
  '2': [
    {'1': 'LOCK_KIND_UNSPECIFIED', '2': 0},
    {'1': 'LOCK_KIND_PIN', '2': 1},
    {'1': 'LOCK_KIND_PATTERN', '2': 2},
  ],
};

/// Descriptor for `LockKind`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List lockKindDescriptor = $convert.base64Decode(
    'CghMb2NrS2luZBIZChVMT0NLX0tJTkRfVU5TUEVDSUZJRUQQABIRCg1MT0NLX0tJTkRfUElOEA'
    'ESFQoRTE9DS19LSU5EX1BBVFRFUk4QAg==');

@$core.Deprecated('Use lockCodeStateDescriptor instead')
const LockCodeState$json = {
  '1': 'LockCodeState',
  '2': [
    {'1': 'LOCK_CODE_STATE_UNSPECIFIED', '2': 0},
    {'1': 'LOCK_CODE_STATE_ASKED', '2': 1},
    {'1': 'LOCK_CODE_STATE_RIGHT', '2': 2},
    {'1': 'LOCK_CODE_STATE_CANCELLED', '2': 3},
    {'1': 'LOCK_CODE_STATE_EXPIRED', '2': 4},
  ],
};

/// Descriptor for `LockCodeState`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List lockCodeStateDescriptor = $convert.base64Decode(
    'Cg1Mb2NrQ29kZVN0YXRlEh8KG0xPQ0tfQ09ERV9TVEFURV9VTlNQRUNJRklFRBAAEhkKFUxPQ0'
    'tfQ09ERV9TVEFURV9BU0tFRBABEhkKFUxPQ0tfQ09ERV9TVEFURV9SSUdIVBACEh0KGUxPQ0tf'
    'Q09ERV9TVEFURV9DQU5DRUxMRUQQAxIbChdMT0NLX0NPREVfU1RBVEVfRVhQSVJFRBAE');

@$core.Deprecated('Use tourTopicDescriptor instead')
const TourTopic$json = {
  '1': 'TourTopic',
  '2': [
    {'1': 'TOUR_TOPIC_UNSPECIFIED', '2': 0},
    {'1': 'TOUR_TOPIC_WELCOME', '2': 1},
    {'1': 'TOUR_TOPIC_TABS', '2': 2},
    {'1': 'TOUR_TOPIC_STATUS_BAR', '2': 3},
    {'1': 'TOUR_TOPIC_CORE_KEYS', '2': 4},
    {'1': 'TOUR_TOPIC_FADER', '2': 5},
    {'1': 'TOUR_TOPIC_KNOB', '2': 6},
    {'1': 'TOUR_TOPIC_DECK', '2': 7},
    {'1': 'TOUR_TOPIC_ENCODER_DECK', '2': 8},
    {'1': 'TOUR_TOPIC_LIVE_SCENE', '2': 9},
    {'1': 'TOUR_TOPIC_LIVE_MIX', '2': 10},
    {'1': 'TOUR_TOPIC_LINK', '2': 11},
    {'1': 'TOUR_TOPIC_END', '2': 12},
    {'1': 'TOUR_TOPIC_LIVE_OUTPUT', '2': 13},
  ],
};

/// Descriptor for `TourTopic`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List tourTopicDescriptor = $convert.base64Decode(
    'CglUb3VyVG9waWMSGgoWVE9VUl9UT1BJQ19VTlNQRUNJRklFRBAAEhYKElRPVVJfVE9QSUNfV0'
    'VMQ09NRRABEhMKD1RPVVJfVE9QSUNfVEFCUxACEhkKFVRPVVJfVE9QSUNfU1RBVFVTX0JBUhAD'
    'EhgKFFRPVVJfVE9QSUNfQ09SRV9LRVlTEAQSFAoQVE9VUl9UT1BJQ19GQURFUhAFEhMKD1RPVV'
    'JfVE9QSUNfS05PQhAGEhMKD1RPVVJfVE9QSUNfREVDSxAHEhsKF1RPVVJfVE9QSUNfRU5DT0RF'
    'Ul9ERUNLEAgSGQoVVE9VUl9UT1BJQ19MSVZFX1NDRU5FEAkSFwoTVE9VUl9UT1BJQ19MSVZFX0'
    '1JWBAKEhMKD1RPVVJfVE9QSUNfTElOSxALEhIKDlRPVVJfVE9QSUNfRU5EEAwSGgoWVE9VUl9U'
    'T1BJQ19MSVZFX09VVFBVVBAN');

@$core.Deprecated('Use projectKindDescriptor instead')
const ProjectKind$json = {
  '1': 'ProjectKind',
  '2': [
    {'1': 'PROJECT_KIND_UNSPECIFIED', '2': 0},
    {'1': 'PROJECT_KIND_DEMO', '2': 1},
    {'1': 'PROJECT_KIND_TOUR', '2': 2},
  ],
};

/// Descriptor for `ProjectKind`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List projectKindDescriptor = $convert.base64Decode(
    'CgtQcm9qZWN0S2luZBIcChhQUk9KRUNUX0tJTkRfVU5TUEVDSUZJRUQQABIVChFQUk9KRUNUX0'
    'tJTkRfREVNTxABEhUKEVBST0pFQ1RfS0lORF9UT1VSEAI=');

@$core.Deprecated('Use projectPhaseDescriptor instead')
const ProjectPhase$json = {
  '1': 'ProjectPhase',
  '2': [
    {'1': 'PROJECT_PHASE_UNSPECIFIED', '2': 0},
    {'1': 'PROJECT_PHASE_OPENING', '2': 1},
    {'1': 'PROJECT_PHASE_READY', '2': 2},
    {'1': 'PROJECT_PHASE_CLOSED', '2': 3},
    {'1': 'PROJECT_PHASE_REFUSED', '2': 4},
  ],
};

/// Descriptor for `ProjectPhase`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List projectPhaseDescriptor = $convert.base64Decode(
    'CgxQcm9qZWN0UGhhc2USHQoZUFJPSkVDVF9QSEFTRV9VTlNQRUNJRklFRBAAEhkKFVBST0pFQ1'
    'RfUEhBU0VfT1BFTklORxABEhcKE1BST0pFQ1RfUEhBU0VfUkVBRFkQAhIYChRQUk9KRUNUX1BI'
    'QVNFX0NMT1NFRBADEhkKFVBST0pFQ1RfUEhBU0VfUkVGVVNFRBAE');

@$core.Deprecated('Use linkRouteDescriptor instead')
const LinkRoute$json = {
  '1': 'LinkRoute',
  '2': [
    {'1': 'LINK_ROUTE_UNSPECIFIED', '2': 0},
    {'1': 'LINK_ROUTE_CABLE', '2': 1},
    {'1': 'LINK_ROUTE_LAN', '2': 2},
    {'1': 'LINK_ROUTE_WEBRTC', '2': 3},
    {'1': 'LINK_ROUTE_RELAY', '2': 4},
    {'1': 'LINK_ROUTE_BRIDGE', '2': 5},
    {'1': 'LINK_ROUTE_BLUETOOTH', '2': 6},
  ],
};

/// Descriptor for `LinkRoute`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List linkRouteDescriptor = $convert.base64Decode(
    'CglMaW5rUm91dGUSGgoWTElOS19ST1VURV9VTlNQRUNJRklFRBAAEhQKEExJTktfUk9VVEVfQ0'
    'FCTEUQARISCg5MSU5LX1JPVVRFX0xBThACEhUKEUxJTktfUk9VVEVfV0VCUlRDEAMSFAoQTElO'
    'S19ST1VURV9SRUxBWRAEEhUKEUxJTktfUk9VVEVfQlJJREdFEAUSGAoUTElOS19ST1VURV9CTF'
    'VFVE9PVEgQBg==');

@$core.Deprecated('Use pairingStateDescriptor instead')
const PairingState$json = {
  '1': 'PairingState',
  '2': [
    {'1': 'PAIRING_STATE_UNSPECIFIED', '2': 0},
    {'1': 'PAIRING_STATE_OFFERED', '2': 1},
    {'1': 'PAIRING_STATE_CONFIRMING', '2': 2},
    {'1': 'PAIRING_STATE_PAIRED', '2': 3},
    {'1': 'PAIRING_STATE_REJECTED', '2': 4},
    {'1': 'PAIRING_STATE_EXPIRED', '2': 5},
    {'1': 'PAIRING_STATE_LOCKED', '2': 6},
  ],
};

/// Descriptor for `PairingState`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List pairingStateDescriptor = $convert.base64Decode(
    'CgxQYWlyaW5nU3RhdGUSHQoZUEFJUklOR19TVEFURV9VTlNQRUNJRklFRBAAEhkKFVBBSVJJTk'
    'dfU1RBVEVfT0ZGRVJFRBABEhwKGFBBSVJJTkdfU1RBVEVfQ09ORklSTUlORxACEhgKFFBBSVJJ'
    'TkdfU1RBVEVfUEFJUkVEEAMSGgoWUEFJUklOR19TVEFURV9SRUpFQ1RFRBAEEhkKFVBBSVJJTk'
    'dfU1RBVEVfRVhQSVJFRBAFEhgKFFBBSVJJTkdfU1RBVEVfTE9DS0VEEAY=');

@$core.Deprecated('Use restartReasonDescriptor instead')
const RestartReason$json = {
  '1': 'RestartReason',
  '2': [
    {'1': 'RESTART_REASON_UNSPECIFIED', '2': 0},
    {'1': 'RESTART_REASON_POWER', '2': 1},
    {'1': 'RESTART_REASON_USER', '2': 2},
    {'1': 'RESTART_REASON_UPDATE', '2': 3},
    {'1': 'RESTART_REASON_ROLLBACK', '2': 4},
    {'1': 'RESTART_REASON_FAULT', '2': 5},
    {'1': 'RESTART_REASON_WATCHDOG', '2': 6},
    {'1': 'RESTART_REASON_BROWNOUT', '2': 7},
  ],
};

/// Descriptor for `RestartReason`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List restartReasonDescriptor = $convert.base64Decode(
    'Cg1SZXN0YXJ0UmVhc29uEh4KGlJFU1RBUlRfUkVBU09OX1VOU1BFQ0lGSUVEEAASGAoUUkVTVE'
    'FSVF9SRUFTT05fUE9XRVIQARIXChNSRVNUQVJUX1JFQVNPTl9VU0VSEAISGQoVUkVTVEFSVF9S'
    'RUFTT05fVVBEQVRFEAMSGwoXUkVTVEFSVF9SRUFTT05fUk9MTEJBQ0sQBBIYChRSRVNUQVJUX1'
    'JFQVNPTl9GQVVMVBAFEhsKF1JFU1RBUlRfUkVBU09OX1dBVENIRE9HEAYSGwoXUkVTVEFSVF9S'
    'RUFTT05fQlJPV05PVVQQBw==');

@$core.Deprecated('Use startTestDescriptor instead')
const StartTest$json = {
  '1': 'StartTest',
  '2': [
    {'1': 'START_TEST_UNSPECIFIED', '2': 0},
    {'1': 'START_TEST_SCREEN', '2': 1},
    {'1': 'START_TEST_TOUCH', '2': 2},
    {'1': 'START_TEST_BUS', '2': 3},
    {'1': 'START_TEST_RADIO', '2': 4},
    {'1': 'START_TEST_POWER', '2': 5},
    {'1': 'START_TEST_MEMORY', '2': 6},
    {'1': 'START_TEST_SOFTWARE', '2': 7},
    {'1': 'START_TEST_MODULES', '2': 8},
  ],
};

/// Descriptor for `StartTest`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List startTestDescriptor = $convert.base64Decode(
    'CglTdGFydFRlc3QSGgoWU1RBUlRfVEVTVF9VTlNQRUNJRklFRBAAEhUKEVNUQVJUX1RFU1RfU0'
    'NSRUVOEAESFAoQU1RBUlRfVEVTVF9UT1VDSBACEhIKDlNUQVJUX1RFU1RfQlVTEAMSFAoQU1RB'
    'UlRfVEVTVF9SQURJTxAEEhQKEFNUQVJUX1RFU1RfUE9XRVIQBRIVChFTVEFSVF9URVNUX01FTU'
    '9SWRAGEhcKE1NUQVJUX1RFU1RfU09GVFdBUkUQBxIWChJTVEFSVF9URVNUX01PRFVMRVMQCA==');

@$core.Deprecated('Use controlRefDescriptor instead')
const ControlRef$json = {
  '1': 'ControlRef',
  '2': [
    {'1': 'module_uid', '3': 1, '4': 1, '5': 12, '10': 'moduleUid'},
    {
      '1': 'kind',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.ControlKind',
      '10': 'kind'
    },
    {'1': 'index', '3': 3, '4': 1, '5': 13, '10': 'index'},
  ],
};

/// Descriptor for `ControlRef`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List controlRefDescriptor = $convert.base64Decode(
    'CgpDb250cm9sUmVmEh0KCm1vZHVsZV91aWQYASABKAxSCW1vZHVsZVVpZBI2CgRraW5kGAIgAS'
    'gOMiIubW9vbmJhc2UuY29tbWFuZGVyLnYxLkNvbnRyb2xLaW5kUgRraW5kEhQKBWluZGV4GAMg'
    'ASgNUgVpbmRleA==');

@$core.Deprecated('Use moduleDescriptor instead')
const Module$json = {
  '1': 'Module',
  '2': [
    {'1': 'uid', '3': 1, '4': 1, '5': 12, '10': 'uid'},
    {
      '1': 'type',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.ModuleType',
      '10': 'type'
    },
    {
      '1': 'state',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.ModuleState',
      '10': 'state'
    },
    {
      '1': 'edge',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.Edge',
      '10': 'edge'
    },
    {'1': 'position', '3': 5, '4': 1, '5': 13, '10': 'position'},
    {'1': 'bay_uid', '3': 6, '4': 1, '5': 12, '10': 'bayUid'},
    {'1': 'bay_slot', '3': 7, '4': 1, '5': 13, '10': 'baySlot'},
    {'1': 'fw_version', '3': 8, '4': 1, '5': 13, '10': 'fwVersion'},
    {'1': 'hw_revision', '3': 9, '4': 1, '5': 13, '10': 'hwRevision'},
    {'1': 'key_count', '3': 10, '4': 1, '5': 13, '10': 'keyCount'},
    {'1': 'encoder_count', '3': 11, '4': 1, '5': 13, '10': 'encoderCount'},
    {'1': 'fader_count', '3': 12, '4': 1, '5': 13, '10': 'faderCount'},
  ],
};

/// Descriptor for `Module`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List moduleDescriptor = $convert.base64Decode(
    'CgZNb2R1bGUSEAoDdWlkGAEgASgMUgN1aWQSNQoEdHlwZRgCIAEoDjIhLm1vb25iYXNlLmNvbW'
    '1hbmRlci52MS5Nb2R1bGVUeXBlUgR0eXBlEjgKBXN0YXRlGAMgASgOMiIubW9vbmJhc2UuY29t'
    'bWFuZGVyLnYxLk1vZHVsZVN0YXRlUgVzdGF0ZRIvCgRlZGdlGAQgASgOMhsubW9vbmJhc2UuY2'
    '9tbWFuZGVyLnYxLkVkZ2VSBGVkZ2USGgoIcG9zaXRpb24YBSABKA1SCHBvc2l0aW9uEhcKB2Jh'
    'eV91aWQYBiABKAxSBmJheVVpZBIZCghiYXlfc2xvdBgHIAEoDVIHYmF5U2xvdBIdCgpmd192ZX'
    'JzaW9uGAggASgNUglmd1ZlcnNpb24SHwoLaHdfcmV2aXNpb24YCSABKA1SCmh3UmV2aXNpb24S'
    'GwoJa2V5X2NvdW50GAogASgNUghrZXlDb3VudBIjCg1lbmNvZGVyX2NvdW50GAsgASgNUgxlbm'
    'NvZGVyQ291bnQSHwoLZmFkZXJfY291bnQYDCABKA1SCmZhZGVyQ291bnQ=');

@$core.Deprecated('Use inventoryDescriptor instead')
const Inventory$json = {
  '1': 'Inventory',
  '2': [
    {
      '1': 'modules',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.moonbase.commander.v1.Module',
      '10': 'modules'
    },
    {'1': 'chain_broken', '3': 2, '4': 1, '5': 8, '10': 'chainBroken'},
  ],
};

/// Descriptor for `Inventory`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List inventoryDescriptor = $convert.base64Decode(
    'CglJbnZlbnRvcnkSNwoHbW9kdWxlcxgBIAMoCzIdLm1vb25iYXNlLmNvbW1hbmRlci52MS5Nb2'
    'R1bGVSB21vZHVsZXMSIQoMY2hhaW5fYnJva2VuGAIgASgIUgtjaGFpbkJyb2tlbg==');

@$core.Deprecated('Use moduleEventDescriptor instead')
const ModuleEvent$json = {
  '1': 'ModuleEvent',
  '2': [
    {
      '1': 'module',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.Module',
      '10': 'module'
    },
    {
      '1': 'fault',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.ModuleFault',
      '10': 'fault'
    },
  ],
};

/// Descriptor for `ModuleEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List moduleEventDescriptor = $convert.base64Decode(
    'CgtNb2R1bGVFdmVudBI1CgZtb2R1bGUYASABKAsyHS5tb29uYmFzZS5jb21tYW5kZXIudjEuTW'
    '9kdWxlUgZtb2R1bGUSOAoFZmF1bHQYAiABKA4yIi5tb29uYmFzZS5jb21tYW5kZXIudjEuTW9k'
    'dWxlRmF1bHRSBWZhdWx0');

@$core.Deprecated('Use identifyDescriptor instead')
const Identify$json = {
  '1': 'Identify',
  '2': [
    {'1': 'module_uid', '3': 1, '4': 1, '5': 12, '10': 'moduleUid'},
    {'1': 'duration_ms', '3': 2, '4': 1, '5': 13, '10': 'durationMs'},
  ],
};

/// Descriptor for `Identify`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List identifyDescriptor = $convert.base64Decode(
    'CghJZGVudGlmeRIdCgptb2R1bGVfdWlkGAEgASgMUgltb2R1bGVVaWQSHwoLZHVyYXRpb25fbX'
    'MYAiABKA1SCmR1cmF0aW9uTXM=');

@$core.Deprecated('Use moduleVersionDescriptor instead')
const ModuleVersion$json = {
  '1': 'ModuleVersion',
  '2': [
    {'1': 'module_uid', '3': 1, '4': 1, '5': 12, '10': 'moduleUid'},
    {'1': 'fw_version', '3': 2, '4': 1, '5': 13, '10': 'fwVersion'},
    {'1': 'build_commit', '3': 3, '4': 1, '5': 7, '10': 'buildCommit'},
    {'1': 'build_time', '3': 4, '4': 1, '5': 13, '10': 'buildTime'},
    {'1': 'build_modified', '3': 5, '4': 1, '5': 8, '10': 'buildModified'},
    {
      '1': 'previous_fw_version',
      '3': 6,
      '4': 1,
      '5': 13,
      '10': 'previousFwVersion'
    },
    {'1': 'running_copy', '3': 7, '4': 1, '5': 13, '10': 'runningCopy'},
    {'1': 'oldest_allowed', '3': 8, '4': 1, '5': 13, '10': 'oldestAllowed'},
    {
      '1': 'needed_fw_version',
      '3': 9,
      '4': 1,
      '5': 13,
      '10': 'neededFwVersion'
    },
    {'1': 'fader_fw_version', '3': 10, '4': 1, '5': 13, '10': 'faderFwVersion'},
    {'1': 'fader_protocol', '3': 11, '4': 1, '5': 13, '10': 'faderProtocol'},
    {'1': 'radio_fw_version', '3': 12, '4': 1, '5': 13, '10': 'radioFwVersion'},
  ],
};

/// Descriptor for `ModuleVersion`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List moduleVersionDescriptor = $convert.base64Decode(
    'Cg1Nb2R1bGVWZXJzaW9uEh0KCm1vZHVsZV91aWQYASABKAxSCW1vZHVsZVVpZBIdCgpmd192ZX'
    'JzaW9uGAIgASgNUglmd1ZlcnNpb24SIQoMYnVpbGRfY29tbWl0GAMgASgHUgtidWlsZENvbW1p'
    'dBIdCgpidWlsZF90aW1lGAQgASgNUglidWlsZFRpbWUSJQoOYnVpbGRfbW9kaWZpZWQYBSABKA'
    'hSDWJ1aWxkTW9kaWZpZWQSLgoTcHJldmlvdXNfZndfdmVyc2lvbhgGIAEoDVIRcHJldmlvdXNG'
    'd1ZlcnNpb24SIQoMcnVubmluZ19jb3B5GAcgASgNUgtydW5uaW5nQ29weRIlCg5vbGRlc3RfYW'
    'xsb3dlZBgIIAEoDVINb2xkZXN0QWxsb3dlZBIqChFuZWVkZWRfZndfdmVyc2lvbhgJIAEoDVIP'
    'bmVlZGVkRndWZXJzaW9uEigKEGZhZGVyX2Z3X3ZlcnNpb24YCiABKA1SDmZhZGVyRndWZXJzaW'
    '9uEiUKDmZhZGVyX3Byb3RvY29sGAsgASgNUg1mYWRlclByb3RvY29sEigKEHJhZGlvX2Z3X3Zl'
    'cnNpb24YDCABKA1SDnJhZGlvRndWZXJzaW9u');

@$core.Deprecated('Use versionsDescriptor instead')
const Versions$json = {
  '1': 'Versions',
  '2': [
    {
      '1': 'modules',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.moonbase.commander.v1.ModuleVersion',
      '10': 'modules'
    },
  ],
};

/// Descriptor for `Versions`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List versionsDescriptor = $convert.base64Decode(
    'CghWZXJzaW9ucxI+Cgdtb2R1bGVzGAEgAygLMiQubW9vbmJhc2UuY29tbWFuZGVyLnYxLk1vZH'
    'VsZVZlcnNpb25SB21vZHVsZXM=');

@$core.Deprecated('Use helloDescriptor instead')
const Hello$json = {
  '1': 'Hello',
  '2': [
    {
      '1': 'role',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.Role',
      '10': 'role'
    },
    {'1': 'device_uid', '3': 2, '4': 1, '5': 12, '10': 'deviceUid'},
    {'1': 'name', '3': 3, '4': 1, '5': 9, '10': 'name'},
    {'1': 'fw_version', '3': 4, '4': 1, '5': 13, '10': 'fwVersion'},
    {
      '1': 'link_mode',
      '3': 5,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.LinkMode',
      '10': 'linkMode'
    },
    {'1': 'protocol_version', '3': 6, '4': 1, '5': 13, '10': 'protocolVersion'},
    {
      '1': 'features',
      '3': 7,
      '4': 3,
      '5': 14,
      '6': '.moonbase.commander.v1.Feature',
      '10': 'features'
    },
  ],
};

/// Descriptor for `Hello`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List helloDescriptor = $convert.base64Decode(
    'CgVIZWxsbxIvCgRyb2xlGAEgASgOMhsubW9vbmJhc2UuY29tbWFuZGVyLnYxLlJvbGVSBHJvbG'
    'USHQoKZGV2aWNlX3VpZBgCIAEoDFIJZGV2aWNlVWlkEhIKBG5hbWUYAyABKAlSBG5hbWUSHQoK'
    'ZndfdmVyc2lvbhgEIAEoDVIJZndWZXJzaW9uEjwKCWxpbmtfbW9kZRgFIAEoDjIfLm1vb25iYX'
    'NlLmNvbW1hbmRlci52MS5MaW5rTW9kZVIIbGlua01vZGUSKQoQcHJvdG9jb2xfdmVyc2lvbhgG'
    'IAEoDVIPcHJvdG9jb2xWZXJzaW9uEjoKCGZlYXR1cmVzGAcgAygOMh4ubW9vbmJhc2UuY29tbW'
    'FuZGVyLnYxLkZlYXR1cmVSCGZlYXR1cmVz');

@$core.Deprecated('Use helloAckDescriptor instead')
const HelloAck$json = {
  '1': 'HelloAck',
  '2': [
    {'1': 'protocol_version', '3': 1, '4': 1, '5': 13, '10': 'protocolVersion'},
    {'1': 'accepted', '3': 2, '4': 1, '5': 8, '10': 'accepted'},
    {'1': 'unix_time_ms', '3': 3, '4': 1, '5': 4, '10': 'unixTimeMs'},
  ],
};

/// Descriptor for `HelloAck`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List helloAckDescriptor = $convert.base64Decode(
    'CghIZWxsb0FjaxIpChBwcm90b2NvbF92ZXJzaW9uGAEgASgNUg9wcm90b2NvbFZlcnNpb24SGg'
    'oIYWNjZXB0ZWQYAiABKAhSCGFjY2VwdGVkEiAKDHVuaXhfdGltZV9tcxgDIAEoBFIKdW5peFRp'
    'bWVNcw==');

@$core.Deprecated('Use resultDescriptor instead')
const Result$json = {
  '1': 'Result',
  '2': [
    {'1': 'request_seq', '3': 1, '4': 1, '5': 13, '10': 'requestSeq'},
    {
      '1': 'code',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.ResultCode',
      '10': 'code'
    },
    {'1': 'detail', '3': 3, '4': 1, '5': 13, '10': 'detail'},
  ],
};

/// Descriptor for `Result`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List resultDescriptor = $convert.base64Decode(
    'CgZSZXN1bHQSHwoLcmVxdWVzdF9zZXEYASABKA1SCnJlcXVlc3RTZXESNQoEY29kZRgCIAEoDj'
    'IhLm1vb25iYXNlLmNvbW1hbmRlci52MS5SZXN1bHRDb2RlUgRjb2RlEhYKBmRldGFpbBgDIAEo'
    'DVIGZGV0YWls');

@$core.Deprecated('Use requestDescriptor instead')
const Request$json = {
  '1': 'Request',
  '2': [
    {
      '1': 'kind',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.RequestKind',
      '10': 'kind'
    },
  ],
};

/// Descriptor for `Request`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List requestDescriptor = $convert.base64Decode(
    'CgdSZXF1ZXN0EjYKBGtpbmQYASABKA4yIi5tb29uYmFzZS5jb21tYW5kZXIudjEuUmVxdWVzdE'
    'tpbmRSBGtpbmQ=');

@$core.Deprecated('Use keyEventDescriptor instead')
const KeyEvent$json = {
  '1': 'KeyEvent',
  '2': [
    {
      '1': 'control',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.ControlRef',
      '10': 'control'
    },
    {'1': 'down', '3': 2, '4': 1, '5': 8, '10': 'down'},
    {'1': 'held', '3': 3, '4': 1, '5': 8, '10': 'held'},
    {'1': 'page', '3': 4, '4': 1, '5': 13, '10': 'page'},
  ],
};

/// Descriptor for `KeyEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List keyEventDescriptor = $convert.base64Decode(
    'CghLZXlFdmVudBI7Cgdjb250cm9sGAEgASgLMiEubW9vbmJhc2UuY29tbWFuZGVyLnYxLkNvbn'
    'Ryb2xSZWZSB2NvbnRyb2wSEgoEZG93bhgCIAEoCFIEZG93bhISCgRoZWxkGAMgASgIUgRoZWxk'
    'EhIKBHBhZ2UYBCABKA1SBHBhZ2U=');

@$core.Deprecated('Use encoderEventDescriptor instead')
const EncoderEvent$json = {
  '1': 'EncoderEvent',
  '2': [
    {
      '1': 'control',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.ControlRef',
      '10': 'control'
    },
    {'1': 'delta', '3': 2, '4': 1, '5': 17, '10': 'delta'},
    {'1': 'down', '3': 3, '4': 1, '5': 8, '10': 'down'},
  ],
};

/// Descriptor for `EncoderEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List encoderEventDescriptor = $convert.base64Decode(
    'CgxFbmNvZGVyRXZlbnQSOwoHY29udHJvbBgBIAEoCzIhLm1vb25iYXNlLmNvbW1hbmRlci52MS'
    '5Db250cm9sUmVmUgdjb250cm9sEhQKBWRlbHRhGAIgASgRUgVkZWx0YRISCgRkb3duGAMgASgI'
    'UgRkb3du');

@$core.Deprecated('Use faderEventDescriptor instead')
const FaderEvent$json = {
  '1': 'FaderEvent',
  '2': [
    {
      '1': 'control',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.ControlRef',
      '10': 'control'
    },
    {'1': 'position', '3': 2, '4': 1, '5': 13, '10': 'position'},
    {'1': 'touch', '3': 3, '4': 1, '5': 8, '10': 'touch'},
  ],
};

/// Descriptor for `FaderEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List faderEventDescriptor = $convert.base64Decode(
    'CgpGYWRlckV2ZW50EjsKB2NvbnRyb2wYASABKAsyIS5tb29uYmFzZS5jb21tYW5kZXIudjEuQ2'
    '9udHJvbFJlZlIHY29udHJvbBIaCghwb3NpdGlvbhgCIAEoDVIIcG9zaXRpb24SFAoFdG91Y2gY'
    'AyABKAhSBXRvdWNo');

@$core.Deprecated('Use keyValueDescriptor instead')
const KeyValue$json = {
  '1': 'KeyValue',
  '2': [
    {
      '1': 'state',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.KeyUiState',
      '10': 'state'
    },
    {'1': 'on_program', '3': 2, '4': 1, '5': 8, '10': 'onProgram'},
  ],
};

/// Descriptor for `KeyValue`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List keyValueDescriptor = $convert.base64Decode(
    'CghLZXlWYWx1ZRI3CgVzdGF0ZRgBIAEoDjIhLm1vb25iYXNlLmNvbW1hbmRlci52MS5LZXlVaV'
    'N0YXRlUgVzdGF0ZRIdCgpvbl9wcm9ncmFtGAIgASgIUglvblByb2dyYW0=');

@$core.Deprecated('Use encoderValueDescriptor instead')
const EncoderValue$json = {
  '1': 'EncoderValue',
  '2': [
    {'1': 'value', '3': 1, '4': 1, '5': 13, '10': 'value'},
    {
      '1': 'style',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.RingStyle',
      '10': 'style'
    },
    {'1': 'muted', '3': 3, '4': 1, '5': 8, '10': 'muted'},
  ],
};

/// Descriptor for `EncoderValue`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List encoderValueDescriptor = $convert.base64Decode(
    'CgxFbmNvZGVyVmFsdWUSFAoFdmFsdWUYASABKA1SBXZhbHVlEjYKBXN0eWxlGAIgASgOMiAubW'
    '9vbmJhc2UuY29tbWFuZGVyLnYxLlJpbmdTdHlsZVIFc3R5bGUSFAoFbXV0ZWQYAyABKAhSBW11'
    'dGVk');

@$core.Deprecated('Use faderValueDescriptor instead')
const FaderValue$json = {
  '1': 'FaderValue',
  '2': [
    {'1': 'position', '3': 1, '4': 1, '5': 13, '10': 'position'},
    {'1': 'muted', '3': 2, '4': 1, '5': 8, '10': 'muted'},
  ],
};

/// Descriptor for `FaderValue`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List faderValueDescriptor = $convert.base64Decode(
    'CgpGYWRlclZhbHVlEhoKCHBvc2l0aW9uGAEgASgNUghwb3NpdGlvbhIUCgVtdXRlZBgCIAEoCF'
    'IFbXV0ZWQ=');

@$core.Deprecated('Use controlStateDescriptor instead')
const ControlState$json = {
  '1': 'ControlState',
  '2': [
    {
      '1': 'control',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.ControlRef',
      '10': 'control'
    },
    {'1': 'page', '3': 2, '4': 1, '5': 13, '10': 'page'},
    {
      '1': 'key',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.KeyValue',
      '9': 0,
      '10': 'key'
    },
    {
      '1': 'encoder',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.EncoderValue',
      '9': 0,
      '10': 'encoder'
    },
    {
      '1': 'fader',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.FaderValue',
      '9': 0,
      '10': 'fader'
    },
    {'1': 'color', '3': 6, '4': 1, '5': 13, '9': 1, '10': 'color', '17': true},
    {'1': 'text', '3': 7, '4': 1, '5': 9, '10': 'text'},
  ],
  '8': [
    {'1': 'value'},
    {'1': '_color'},
  ],
};

/// Descriptor for `ControlState`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List controlStateDescriptor = $convert.base64Decode(
    'CgxDb250cm9sU3RhdGUSOwoHY29udHJvbBgBIAEoCzIhLm1vb25iYXNlLmNvbW1hbmRlci52MS'
    '5Db250cm9sUmVmUgdjb250cm9sEhIKBHBhZ2UYAiABKA1SBHBhZ2USMwoDa2V5GAMgASgLMh8u'
    'bW9vbmJhc2UuY29tbWFuZGVyLnYxLktleVZhbHVlSABSA2tleRI/CgdlbmNvZGVyGAQgASgLMi'
    'MubW9vbmJhc2UuY29tbWFuZGVyLnYxLkVuY29kZXJWYWx1ZUgAUgdlbmNvZGVyEjkKBWZhZGVy'
    'GAUgASgLMiEubW9vbmJhc2UuY29tbWFuZGVyLnYxLkZhZGVyVmFsdWVIAFIFZmFkZXISGQoFY2'
    '9sb3IYBiABKA1IAVIFY29sb3KIAQESEgoEdGV4dBgHIAEoCVIEdGV4dEIHCgV2YWx1ZUIICgZf'
    'Y29sb3I=');

@$core.Deprecated('Use stateUpdateDescriptor instead')
const StateUpdate$json = {
  '1': 'StateUpdate',
  '2': [
    {
      '1': 'controls',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.moonbase.commander.v1.ControlState',
      '10': 'controls'
    },
  ],
};

/// Descriptor for `StateUpdate`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List stateUpdateDescriptor = $convert.base64Decode(
    'CgtTdGF0ZVVwZGF0ZRI/Cghjb250cm9scxgBIAMoCzIjLm1vb25iYXNlLmNvbW1hbmRlci52MS'
    '5Db250cm9sU3RhdGVSCGNvbnRyb2xz');

@$core.Deprecated('Use levelDescriptor instead')
const Level$json = {
  '1': 'Level',
  '2': [
    {'1': 'slot', '3': 1, '4': 1, '5': 13, '10': 'slot'},
    {'1': 'left', '3': 2, '4': 1, '5': 13, '10': 'left'},
    {'1': 'right', '3': 3, '4': 1, '5': 13, '10': 'right'},
  ],
};

/// Descriptor for `Level`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List levelDescriptor = $convert.base64Decode(
    'CgVMZXZlbBISCgRzbG90GAEgASgNUgRzbG90EhIKBGxlZnQYAiABKA1SBGxlZnQSFAoFcmlnaH'
    'QYAyABKA1SBXJpZ2h0');

@$core.Deprecated('Use levelsDescriptor instead')
const Levels$json = {
  '1': 'Levels',
  '2': [
    {
      '1': 'levels',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.moonbase.commander.v1.Level',
      '10': 'levels'
    },
  ],
};

/// Descriptor for `Levels`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List levelsDescriptor = $convert.base64Decode(
    'CgZMZXZlbHMSNAoGbGV2ZWxzGAEgAygLMhwubW9vbmJhc2UuY29tbWFuZGVyLnYxLkxldmVsUg'
    'ZsZXZlbHM=');

@$core.Deprecated('Use outputDescriptor instead')
const Output$json = {
  '1': 'Output',
  '2': [
    {
      '1': 'state',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.OutputState',
      '10': 'state'
    },
    {'1': 'elapsed_s', '3': 2, '4': 1, '5': 13, '10': 'elapsedS'},
  ],
};

/// Descriptor for `Output`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List outputDescriptor = $convert.base64Decode(
    'CgZPdXRwdXQSOAoFc3RhdGUYASABKA4yIi5tb29uYmFzZS5jb21tYW5kZXIudjEuT3V0cHV0U3'
    'RhdGVSBXN0YXRlEhsKCWVsYXBzZWRfcxgCIAEoDVIIZWxhcHNlZFM=');

@$core.Deprecated('Use directorDescriptor instead')
const Director$json = {
  '1': 'Director',
  '2': [
    {
      '1': 'mode',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.DirectorMode',
      '10': 'mode'
    },
    {'1': 'paused', '3': 2, '4': 1, '5': 8, '10': 'paused'},
    {'1': 'reason', '3': 3, '4': 1, '5': 9, '10': 'reason'},
    {'1': 'countdown_ms', '3': 4, '4': 1, '5': 13, '10': 'countdownMs'},
  ],
};

/// Descriptor for `Director`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List directorDescriptor = $convert.base64Decode(
    'CghEaXJlY3RvchI3CgRtb2RlGAEgASgOMiMubW9vbmJhc2UuY29tbWFuZGVyLnYxLkRpcmVjdG'
    '9yTW9kZVIEbW9kZRIWCgZwYXVzZWQYAiABKAhSBnBhdXNlZBIWCgZyZWFzb24YAyABKAlSBnJl'
    'YXNvbhIhCgxjb3VudGRvd25fbXMYBCABKA1SC2NvdW50ZG93bk1z');

@$core.Deprecated('Use channelDescriptor instead')
const Channel$json = {
  '1': 'Channel',
  '2': [
    {'1': 'label', '3': 1, '4': 1, '5': 9, '10': 'label'},
    {'1': 'muted', '3': 2, '4': 1, '5': 8, '10': 'muted'},
    {'1': 'color', '3': 3, '4': 1, '5': 13, '10': 'color'},
  ],
};

/// Descriptor for `Channel`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List channelDescriptor = $convert.base64Decode(
    'CgdDaGFubmVsEhQKBWxhYmVsGAEgASgJUgVsYWJlbBIUCgVtdXRlZBgCIAEoCFIFbXV0ZWQSFA'
    'oFY29sb3IYAyABKA1SBWNvbG9y');

@$core.Deprecated('Use rehearsalDescriptor instead')
const Rehearsal$json = {
  '1': 'Rehearsal',
  '2': [
    {
      '1': 'stream',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.Output',
      '10': 'stream'
    },
    {
      '1': 'recording',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.Output',
      '10': 'recording'
    },
  ],
};

/// Descriptor for `Rehearsal`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List rehearsalDescriptor = $convert.base64Decode(
    'CglSZWhlYXJzYWwSNQoGc3RyZWFtGAEgASgLMh0ubW9vbmJhc2UuY29tbWFuZGVyLnYxLk91dH'
    'B1dFIGc3RyZWFtEjsKCXJlY29yZGluZxgCIAEoCzIdLm1vb25iYXNlLmNvbW1hbmRlci52MS5P'
    'dXRwdXRSCXJlY29yZGluZw==');

@$core.Deprecated('Use sessionStateDescriptor instead')
const SessionState$json = {
  '1': 'SessionState',
  '2': [
    {'1': 'active_scene', '3': 1, '4': 1, '5': 9, '10': 'activeScene'},
    {'1': 'next_scene', '3': 2, '4': 1, '5': 9, '10': 'nextScene'},
    {
      '1': 'stream',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.Output',
      '10': 'stream'
    },
    {
      '1': 'recording',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.Output',
      '10': 'recording'
    },
    {
      '1': 'director',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.Director',
      '10': 'director'
    },
    {
      '1': 'channels',
      '3': 6,
      '4': 3,
      '5': 11,
      '6': '.moonbase.commander.v1.Channel',
      '10': 'channels'
    },
    {
      '1': 'host_theme',
      '3': 7,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.Theme',
      '10': 'hostTheme'
    },
    {
      '1': 'rehearsal',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.Rehearsal',
      '10': 'rehearsal'
    },
  ],
};

/// Descriptor for `SessionState`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sessionStateDescriptor = $convert.base64Decode(
    'CgxTZXNzaW9uU3RhdGUSIQoMYWN0aXZlX3NjZW5lGAEgASgJUgthY3RpdmVTY2VuZRIdCgpuZX'
    'h0X3NjZW5lGAIgASgJUgluZXh0U2NlbmUSNQoGc3RyZWFtGAMgASgLMh0ubW9vbmJhc2UuY29t'
    'bWFuZGVyLnYxLk91dHB1dFIGc3RyZWFtEjsKCXJlY29yZGluZxgEIAEoCzIdLm1vb25iYXNlLm'
    'NvbW1hbmRlci52MS5PdXRwdXRSCXJlY29yZGluZxI7CghkaXJlY3RvchgFIAEoCzIfLm1vb25i'
    'YXNlLmNvbW1hbmRlci52MS5EaXJlY3RvclIIZGlyZWN0b3ISOgoIY2hhbm5lbHMYBiADKAsyHi'
    '5tb29uYmFzZS5jb21tYW5kZXIudjEuQ2hhbm5lbFIIY2hhbm5lbHMSOwoKaG9zdF90aGVtZRgH'
    'IAEoDjIcLm1vb25iYXNlLmNvbW1hbmRlci52MS5UaGVtZVIJaG9zdFRoZW1lEj4KCXJlaGVhcn'
    'NhbBgIIAEoCzIgLm1vb25iYXNlLmNvbW1hbmRlci52MS5SZWhlYXJzYWxSCXJlaGVhcnNhbA==');

@$core.Deprecated('Use actionDescriptor instead')
const Action$json = {
  '1': 'Action',
  '2': [
    {
      '1': 'kind',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.ActionKind',
      '10': 'kind'
    },
    {'1': 'target_id', '3': 2, '4': 1, '5': 9, '10': 'targetId'},
    {'1': 'number', '3': 3, '4': 1, '5': 13, '10': 'number'},
    {'1': 'parameter', '3': 4, '4': 1, '5': 9, '10': 'parameter'},
  ],
};

/// Descriptor for `Action`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List actionDescriptor = $convert.base64Decode(
    'CgZBY3Rpb24SNQoEa2luZBgBIAEoDjIhLm1vb25iYXNlLmNvbW1hbmRlci52MS5BY3Rpb25LaW'
    '5kUgRraW5kEhsKCXRhcmdldF9pZBgCIAEoCVIIdGFyZ2V0SWQSFgoGbnVtYmVyGAMgASgNUgZu'
    'dW1iZXISHAoJcGFyYW1ldGVyGAQgASgJUglwYXJhbWV0ZXI=');

@$core.Deprecated('Use valueRangeDescriptor instead')
const ValueRange$json = {
  '1': 'ValueRange',
  '2': [
    {'1': 'min', '3': 1, '4': 1, '5': 17, '10': 'min'},
    {'1': 'max', '3': 2, '4': 1, '5': 17, '10': 'max'},
    {'1': 'step', '3': 3, '4': 1, '5': 13, '10': 'step'},
    {
      '1': 'curve',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.Curve',
      '10': 'curve'
    },
  ],
};

/// Descriptor for `ValueRange`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List valueRangeDescriptor = $convert.base64Decode(
    'CgpWYWx1ZVJhbmdlEhAKA21pbhgBIAEoEVIDbWluEhAKA21heBgCIAEoEVIDbWF4EhIKBHN0ZX'
    'AYAyABKA1SBHN0ZXASMgoFY3VydmUYBCABKA4yHC5tb29uYmFzZS5jb21tYW5kZXIudjEuQ3Vy'
    'dmVSBWN1cnZl');

@$core.Deprecated('Use mappingDescriptor instead')
const Mapping$json = {
  '1': 'Mapping',
  '2': [
    {
      '1': 'control',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.ControlRef',
      '10': 'control'
    },
    {'1': 'page', '3': 2, '4': 1, '5': 13, '10': 'page'},
    {
      '1': 'gesture',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.Gesture',
      '10': 'gesture'
    },
    {
      '1': 'action',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.Action',
      '10': 'action'
    },
    {'1': 'label', '3': 5, '4': 1, '5': 9, '10': 'label'},
    {'1': 'color', '3': 6, '4': 1, '5': 13, '10': 'color'},
    {'1': 'hold_ms', '3': 7, '4': 1, '5': 13, '10': 'holdMs'},
    {
      '1': 'range',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.ValueRange',
      '10': 'range'
    },
  ],
};

/// Descriptor for `Mapping`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List mappingDescriptor = $convert.base64Decode(
    'CgdNYXBwaW5nEjsKB2NvbnRyb2wYASABKAsyIS5tb29uYmFzZS5jb21tYW5kZXIudjEuQ29udH'
    'JvbFJlZlIHY29udHJvbBISCgRwYWdlGAIgASgNUgRwYWdlEjgKB2dlc3R1cmUYAyABKA4yHi5t'
    'b29uYmFzZS5jb21tYW5kZXIudjEuR2VzdHVyZVIHZ2VzdHVyZRI1CgZhY3Rpb24YBCABKAsyHS'
    '5tb29uYmFzZS5jb21tYW5kZXIudjEuQWN0aW9uUgZhY3Rpb24SFAoFbGFiZWwYBSABKAlSBWxh'
    'YmVsEhQKBWNvbG9yGAYgASgNUgVjb2xvchIXCgdob2xkX21zGAcgASgNUgZob2xkTXMSNwoFcm'
    'FuZ2UYCCABKAsyIS5tb29uYmFzZS5jb21tYW5kZXIudjEuVmFsdWVSYW5nZVIFcmFuZ2U=');

@$core.Deprecated('Use keyFaceDescriptor instead')
const KeyFace$json = {
  '1': 'KeyFace',
  '2': [
    {
      '1': 'control',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.ControlRef',
      '10': 'control'
    },
    {'1': 'page', '3': 2, '4': 1, '5': 13, '10': 'page'},
    {
      '1': 'kind',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.FaceKind',
      '10': 'kind'
    },
    {'1': 'label', '3': 4, '4': 1, '5': 9, '10': 'label'},
    {'1': 'file_off', '3': 5, '4': 1, '5': 12, '10': 'fileOff'},
    {'1': 'file_on', '3': 6, '4': 1, '5': 12, '10': 'fileOn'},
    {
      '1': 'playback',
      '3': 7,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.Playback',
      '10': 'playback'
    },
    {'1': 'source_id', '3': 8, '4': 1, '5': 9, '10': 'sourceId'},
    {'1': 'refresh_ms', '3': 9, '4': 1, '5': 13, '10': 'refreshMs'},
    {'1': 'color', '3': 10, '4': 1, '5': 13, '10': 'color'},
  ],
};

/// Descriptor for `KeyFace`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List keyFaceDescriptor = $convert.base64Decode(
    'CgdLZXlGYWNlEjsKB2NvbnRyb2wYASABKAsyIS5tb29uYmFzZS5jb21tYW5kZXIudjEuQ29udH'
    'JvbFJlZlIHY29udHJvbBISCgRwYWdlGAIgASgNUgRwYWdlEjMKBGtpbmQYAyABKA4yHy5tb29u'
    'YmFzZS5jb21tYW5kZXIudjEuRmFjZUtpbmRSBGtpbmQSFAoFbGFiZWwYBCABKAlSBWxhYmVsEh'
    'kKCGZpbGVfb2ZmGAUgASgMUgdmaWxlT2ZmEhcKB2ZpbGVfb24YBiABKAxSBmZpbGVPbhI7Cghw'
    'bGF5YmFjaxgHIAEoDjIfLm1vb25iYXNlLmNvbW1hbmRlci52MS5QbGF5YmFja1IIcGxheWJhY2'
    'sSGwoJc291cmNlX2lkGAggASgJUghzb3VyY2VJZBIdCgpyZWZyZXNoX21zGAkgASgNUglyZWZy'
    'ZXNoTXMSFAoFY29sb3IYCiABKA1SBWNvbG9y');

@$core.Deprecated('Use widgetDescriptor instead')
const Widget$json = {
  '1': 'Widget',
  '2': [
    {
      '1': 'kind',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.WidgetKind',
      '10': 'kind'
    },
    {'1': 'column', '3': 2, '4': 1, '5': 13, '10': 'column'},
    {'1': 'row', '3': 3, '4': 1, '5': 13, '10': 'row'},
    {'1': 'columns', '3': 4, '4': 1, '5': 13, '10': 'columns'},
    {'1': 'rows', '3': 5, '4': 1, '5': 13, '10': 'rows'},
  ],
};

/// Descriptor for `Widget`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List widgetDescriptor = $convert.base64Decode(
    'CgZXaWRnZXQSNQoEa2luZBgBIAEoDjIhLm1vb25iYXNlLmNvbW1hbmRlci52MS5XaWRnZXRLaW'
    '5kUgRraW5kEhYKBmNvbHVtbhgCIAEoDVIGY29sdW1uEhAKA3JvdxgDIAEoDVIDcm93EhgKB2Nv'
    'bHVtbnMYBCABKA1SB2NvbHVtbnMSEgoEcm93cxgFIAEoDVIEcm93cw==');

@$core.Deprecated('Use profileDescriptor instead')
const Profile$json = {
  '1': 'Profile',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 13, '10': 'id'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {'1': 'revision', '3': 3, '4': 1, '5': 13, '10': 'revision'},
    {'1': 'color', '3': 4, '4': 1, '5': 13, '10': 'color'},
    {
      '1': 'mappings',
      '3': 5,
      '4': 3,
      '5': 11,
      '6': '.moonbase.commander.v1.Mapping',
      '10': 'mappings'
    },
    {
      '1': 'faces',
      '3': 6,
      '4': 3,
      '5': 11,
      '6': '.moonbase.commander.v1.KeyFace',
      '10': 'faces'
    },
    {'1': 'key_pages', '3': 7, '4': 1, '5': 13, '10': 'keyPages'},
    {
      '1': 'layout',
      '3': 8,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.SessionLayout',
      '10': 'layout'
    },
    {
      '1': 'widgets',
      '3': 9,
      '4': 3,
      '5': 11,
      '6': '.moonbase.commander.v1.Widget',
      '10': 'widgets'
    },
  ],
};

/// Descriptor for `Profile`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List profileDescriptor = $convert.base64Decode(
    'CgdQcm9maWxlEg4KAmlkGAEgASgNUgJpZBISCgRuYW1lGAIgASgJUgRuYW1lEhoKCHJldmlzaW'
    '9uGAMgASgNUghyZXZpc2lvbhIUCgVjb2xvchgEIAEoDVIFY29sb3ISOgoIbWFwcGluZ3MYBSAD'
    'KAsyHi5tb29uYmFzZS5jb21tYW5kZXIudjEuTWFwcGluZ1IIbWFwcGluZ3MSNAoFZmFjZXMYBi'
    'ADKAsyHi5tb29uYmFzZS5jb21tYW5kZXIudjEuS2V5RmFjZVIFZmFjZXMSGwoJa2V5X3BhZ2Vz'
    'GAcgASgNUghrZXlQYWdlcxI8CgZsYXlvdXQYCCABKA4yJC5tb29uYmFzZS5jb21tYW5kZXIudj'
    'EuU2Vzc2lvbkxheW91dFIGbGF5b3V0EjcKB3dpZGdldHMYCSADKAsyHS5tb29uYmFzZS5jb21t'
    'YW5kZXIudjEuV2lkZ2V0Ugd3aWRnZXRz');

@$core.Deprecated('Use profileInfoDescriptor instead')
const ProfileInfo$json = {
  '1': 'ProfileInfo',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 13, '10': 'id'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {'1': 'revision', '3': 3, '4': 1, '5': 13, '10': 'revision'},
    {'1': 'color', '3': 4, '4': 1, '5': 13, '10': 'color'},
  ],
};

/// Descriptor for `ProfileInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List profileInfoDescriptor = $convert.base64Decode(
    'CgtQcm9maWxlSW5mbxIOCgJpZBgBIAEoDVICaWQSEgoEbmFtZRgCIAEoCVIEbmFtZRIaCghyZX'
    'Zpc2lvbhgDIAEoDVIIcmV2aXNpb24SFAoFY29sb3IYBCABKA1SBWNvbG9y');

@$core.Deprecated('Use profileListDescriptor instead')
const ProfileList$json = {
  '1': 'ProfileList',
  '2': [
    {
      '1': 'profiles',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.moonbase.commander.v1.ProfileInfo',
      '10': 'profiles'
    },
    {'1': 'active_id', '3': 2, '4': 1, '5': 13, '10': 'activeId'},
  ],
};

/// Descriptor for `ProfileList`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List profileListDescriptor = $convert.base64Decode(
    'CgtQcm9maWxlTGlzdBI+Cghwcm9maWxlcxgBIAMoCzIiLm1vb25iYXNlLmNvbW1hbmRlci52MS'
    '5Qcm9maWxlSW5mb1IIcHJvZmlsZXMSGwoJYWN0aXZlX2lkGAIgASgNUghhY3RpdmVJZA==');

@$core.Deprecated('Use profileReadDescriptor instead')
const ProfileRead$json = {
  '1': 'ProfileRead',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 13, '10': 'id'},
  ],
};

/// Descriptor for `ProfileRead`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List profileReadDescriptor =
    $convert.base64Decode('CgtQcm9maWxlUmVhZBIOCgJpZBgBIAEoDVICaWQ=');

@$core.Deprecated('Use profileDeleteDescriptor instead')
const ProfileDelete$json = {
  '1': 'ProfileDelete',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 13, '10': 'id'},
  ],
};

/// Descriptor for `ProfileDelete`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List profileDeleteDescriptor =
    $convert.base64Decode('Cg1Qcm9maWxlRGVsZXRlEg4KAmlkGAEgASgNUgJpZA==');

@$core.Deprecated('Use profileActivateDescriptor instead')
const ProfileActivate$json = {
  '1': 'ProfileActivate',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 13, '10': 'id'},
  ],
};

/// Descriptor for `ProfileActivate`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List profileActivateDescriptor =
    $convert.base64Decode('Cg9Qcm9maWxlQWN0aXZhdGUSDgoCaWQYASABKA1SAmlk');

@$core.Deprecated('Use keyPageDescriptor instead')
const KeyPage$json = {
  '1': 'KeyPage',
  '2': [
    {'1': 'module_uid', '3': 1, '4': 1, '5': 12, '10': 'moduleUid'},
    {'1': 'page', '3': 2, '4': 1, '5': 13, '10': 'page'},
    {'1': 'visible', '3': 3, '4': 1, '5': 8, '10': 'visible'},
  ],
};

/// Descriptor for `KeyPage`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List keyPageDescriptor = $convert.base64Decode(
    'CgdLZXlQYWdlEh0KCm1vZHVsZV91aWQYASABKAxSCW1vZHVsZVVpZBISCgRwYWdlGAIgASgNUg'
    'RwYWdlEhgKB3Zpc2libGUYAyABKAhSB3Zpc2libGU=');

@$core.Deprecated('Use keyFileDescriptor instead')
const KeyFile$json = {
  '1': 'KeyFile',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 12, '10': 'id'},
    {
      '1': 'format',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.FileFormat',
      '10': 'format'
    },
    {'1': 'name', '3': 3, '4': 1, '5': 9, '10': 'name'},
    {'1': 'length', '3': 4, '4': 1, '5': 13, '10': 'length'},
  ],
};

/// Descriptor for `KeyFile`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List keyFileDescriptor = $convert.base64Decode(
    'CgdLZXlGaWxlEg4KAmlkGAEgASgMUgJpZBI5CgZmb3JtYXQYAiABKA4yIS5tb29uYmFzZS5jb2'
    '1tYW5kZXIudjEuRmlsZUZvcm1hdFIGZm9ybWF0EhIKBG5hbWUYAyABKAlSBG5hbWUSFgoGbGVu'
    'Z3RoGAQgASgNUgZsZW5ndGg=');

@$core.Deprecated('Use keyFileListDescriptor instead')
const KeyFileList$json = {
  '1': 'KeyFileList',
  '2': [
    {
      '1': 'files',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.moonbase.commander.v1.KeyFile',
      '10': 'files'
    },
    {'1': 'free_bytes', '3': 2, '4': 1, '5': 13, '10': 'freeBytes'},
    {'1': 'offset', '3': 3, '4': 1, '5': 13, '10': 'offset'},
    {'1': 'total', '3': 4, '4': 1, '5': 13, '10': 'total'},
  ],
};

/// Descriptor for `KeyFileList`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List keyFileListDescriptor = $convert.base64Decode(
    'CgtLZXlGaWxlTGlzdBI0CgVmaWxlcxgBIAMoCzIeLm1vb25iYXNlLmNvbW1hbmRlci52MS5LZX'
    'lGaWxlUgVmaWxlcxIdCgpmcmVlX2J5dGVzGAIgASgNUglmcmVlQnl0ZXMSFgoGb2Zmc2V0GAMg'
    'ASgNUgZvZmZzZXQSFAoFdG90YWwYBCABKA1SBXRvdGFs');

@$core.Deprecated('Use keyFileDeleteDescriptor instead')
const KeyFileDelete$json = {
  '1': 'KeyFileDelete',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 12, '10': 'id'},
  ],
};

/// Descriptor for `KeyFileDelete`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List keyFileDeleteDescriptor =
    $convert.base64Decode('Cg1LZXlGaWxlRGVsZXRlEg4KAmlkGAEgASgMUgJpZA==');

@$core.Deprecated('Use profileWriteDescriptor instead')
const ProfileWrite$json = {
  '1': 'ProfileWrite',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 13, '10': 'id'},
    {'1': 'base_revision', '3': 2, '4': 1, '5': 13, '10': 'baseRevision'},
    {'1': 'temporary', '3': 3, '4': 1, '5': 8, '10': 'temporary'},
  ],
};

/// Descriptor for `ProfileWrite`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List profileWriteDescriptor = $convert.base64Decode(
    'CgxQcm9maWxlV3JpdGUSDgoCaWQYASABKA1SAmlkEiMKDWJhc2VfcmV2aXNpb24YAiABKA1SDG'
    'Jhc2VSZXZpc2lvbhIcCgl0ZW1wb3JhcnkYAyABKAhSCXRlbXBvcmFyeQ==');

@$core.Deprecated('Use cameraStillDescriptor instead')
const CameraStill$json = {
  '1': 'CameraStill',
  '2': [
    {'1': 'source_id', '3': 1, '4': 1, '5': 9, '10': 'sourceId'},
    {'1': 'number', '3': 2, '4': 1, '5': 13, '10': 'number'},
  ],
};

/// Descriptor for `CameraStill`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List cameraStillDescriptor = $convert.base64Decode(
    'CgtDYW1lcmFTdGlsbBIbCglzb3VyY2VfaWQYASABKAlSCHNvdXJjZUlkEhYKBm51bWJlchgCIA'
    'EoDVIGbnVtYmVy');

@$core.Deprecated('Use firmwareImageDescriptor instead')
const FirmwareImage$json = {
  '1': 'FirmwareImage',
  '2': [
    {
      '1': 'module_type',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.ModuleType',
      '10': 'moduleType'
    },
    {'1': 'fw_version', '3': 2, '4': 1, '5': 13, '10': 'fwVersion'},
    {'1': 'signature', '3': 3, '4': 1, '5': 12, '10': 'signature'},
    {'1': 'oldest_allowed', '3': 4, '4': 1, '5': 13, '10': 'oldestAllowed'},
  ],
};

/// Descriptor for `FirmwareImage`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List firmwareImageDescriptor = $convert.base64Decode(
    'Cg1GaXJtd2FyZUltYWdlEkIKC21vZHVsZV90eXBlGAEgASgOMiEubW9vbmJhc2UuY29tbWFuZG'
    'VyLnYxLk1vZHVsZVR5cGVSCm1vZHVsZVR5cGUSHQoKZndfdmVyc2lvbhgCIAEoDVIJZndWZXJz'
    'aW9uEhwKCXNpZ25hdHVyZRgDIAEoDFIJc2lnbmF0dXJlEiUKDm9sZGVzdF9hbGxvd2VkGAQgAS'
    'gNUg1vbGRlc3RBbGxvd2Vk');

@$core.Deprecated('Use firmwareNotesDescriptor instead')
const FirmwareNotes$json = {
  '1': 'FirmwareNotes',
  '2': [
    {'1': 'fw_version', '3': 1, '4': 1, '5': 13, '10': 'fwVersion'},
    {'1': 'signature', '3': 2, '4': 1, '5': 12, '10': 'signature'},
    {'1': 'oldest_allowed', '3': 3, '4': 1, '5': 13, '10': 'oldestAllowed'},
  ],
};

/// Descriptor for `FirmwareNotes`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List firmwareNotesDescriptor = $convert.base64Decode(
    'Cg1GaXJtd2FyZU5vdGVzEh0KCmZ3X3ZlcnNpb24YASABKA1SCWZ3VmVyc2lvbhIcCglzaWduYX'
    'R1cmUYAiABKAxSCXNpZ25hdHVyZRIlCg5vbGRlc3RfYWxsb3dlZBgDIAEoDVINb2xkZXN0QWxs'
    'b3dlZA==');

@$core.Deprecated('Use transferBeginDescriptor instead')
const TransferBegin$json = {
  '1': 'TransferBegin',
  '2': [
    {'1': 'transfer_id', '3': 1, '4': 1, '5': 13, '10': 'transferId'},
    {'1': 'total_length', '3': 2, '4': 1, '5': 13, '10': 'totalLength'},
    {'1': 'crc32', '3': 3, '4': 1, '5': 13, '10': 'crc32'},
    {
      '1': 'key_file',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.KeyFile',
      '9': 0,
      '10': 'keyFile'
    },
    {
      '1': 'profile',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.ProfileWrite',
      '9': 0,
      '10': 'profile'
    },
    {
      '1': 'still',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.CameraStill',
      '9': 0,
      '10': 'still'
    },
    {
      '1': 'firmware',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.FirmwareImage',
      '9': 0,
      '10': 'firmware'
    },
    {
      '1': 'notes',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.FirmwareNotes',
      '9': 0,
      '10': 'notes'
    },
  ],
  '8': [
    {'1': 'content'},
  ],
};

/// Descriptor for `TransferBegin`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List transferBeginDescriptor = $convert.base64Decode(
    'Cg1UcmFuc2ZlckJlZ2luEh8KC3RyYW5zZmVyX2lkGAEgASgNUgp0cmFuc2ZlcklkEiEKDHRvdG'
    'FsX2xlbmd0aBgCIAEoDVILdG90YWxMZW5ndGgSFAoFY3JjMzIYAyABKA1SBWNyYzMyEjsKCGtl'
    'eV9maWxlGAQgASgLMh4ubW9vbmJhc2UuY29tbWFuZGVyLnYxLktleUZpbGVIAFIHa2V5RmlsZR'
    'I/Cgdwcm9maWxlGAUgASgLMiMubW9vbmJhc2UuY29tbWFuZGVyLnYxLlByb2ZpbGVXcml0ZUgA'
    'Ugdwcm9maWxlEjoKBXN0aWxsGAYgASgLMiIubW9vbmJhc2UuY29tbWFuZGVyLnYxLkNhbWVyYV'
    'N0aWxsSABSBXN0aWxsEkIKCGZpcm13YXJlGAcgASgLMiQubW9vbmJhc2UuY29tbWFuZGVyLnYx'
    'LkZpcm13YXJlSW1hZ2VIAFIIZmlybXdhcmUSPAoFbm90ZXMYCCABKAsyJC5tb29uYmFzZS5jb2'
    '1tYW5kZXIudjEuRmlybXdhcmVOb3Rlc0gAUgVub3Rlc0IJCgdjb250ZW50');

@$core.Deprecated('Use transferProgressDescriptor instead')
const TransferProgress$json = {
  '1': 'TransferProgress',
  '2': [
    {'1': 'transfer_id', '3': 1, '4': 1, '5': 13, '10': 'transferId'},
    {'1': 'received', '3': 2, '4': 1, '5': 13, '10': 'received'},
    {'1': 'window', '3': 3, '4': 1, '5': 13, '10': 'window'},
  ],
};

/// Descriptor for `TransferProgress`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List transferProgressDescriptor = $convert.base64Decode(
    'ChBUcmFuc2ZlclByb2dyZXNzEh8KC3RyYW5zZmVyX2lkGAEgASgNUgp0cmFuc2ZlcklkEhoKCH'
    'JlY2VpdmVkGAIgASgNUghyZWNlaXZlZBIWCgZ3aW5kb3cYAyABKA1SBndpbmRvdw==');

@$core.Deprecated('Use transferEndDescriptor instead')
const TransferEnd$json = {
  '1': 'TransferEnd',
  '2': [
    {'1': 'transfer_id', '3': 1, '4': 1, '5': 13, '10': 'transferId'},
    {
      '1': 'code',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.ResultCode',
      '10': 'code'
    },
  ],
};

/// Descriptor for `TransferEnd`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List transferEndDescriptor = $convert.base64Decode(
    'CgtUcmFuc2ZlckVuZBIfCgt0cmFuc2Zlcl9pZBgBIAEoDVIKdHJhbnNmZXJJZBI1CgRjb2RlGA'
    'IgASgOMiEubW9vbmJhc2UuY29tbWFuZGVyLnYxLlJlc3VsdENvZGVSBGNvZGU=');

@$core.Deprecated('Use firmwareInstallDescriptor instead')
const FirmwareInstall$json = {
  '1': 'FirmwareInstall',
  '2': [
    {'1': 'module_uid', '3': 1, '4': 1, '5': 12, '10': 'moduleUid'},
    {'1': 'fw_version', '3': 2, '4': 1, '5': 13, '10': 'fwVersion'},
  ],
};

/// Descriptor for `FirmwareInstall`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List firmwareInstallDescriptor = $convert.base64Decode(
    'Cg9GaXJtd2FyZUluc3RhbGwSHQoKbW9kdWxlX3VpZBgBIAEoDFIJbW9kdWxlVWlkEh0KCmZ3X3'
    'ZlcnNpb24YAiABKA1SCWZ3VmVyc2lvbg==');

@$core.Deprecated('Use firmwareStatusDescriptor instead')
const FirmwareStatus$json = {
  '1': 'FirmwareStatus',
  '2': [
    {'1': 'module_uid', '3': 1, '4': 1, '5': 12, '10': 'moduleUid'},
    {
      '1': 'state',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.UpdateState',
      '10': 'state'
    },
    {'1': 'percent', '3': 3, '4': 1, '5': 13, '10': 'percent'},
    {'1': 'fw_version', '3': 4, '4': 1, '5': 13, '10': 'fwVersion'},
  ],
};

/// Descriptor for `FirmwareStatus`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List firmwareStatusDescriptor = $convert.base64Decode(
    'Cg5GaXJtd2FyZVN0YXR1cxIdCgptb2R1bGVfdWlkGAEgASgMUgltb2R1bGVVaWQSOAoFc3RhdG'
    'UYAiABKA4yIi5tb29uYmFzZS5jb21tYW5kZXIudjEuVXBkYXRlU3RhdGVSBXN0YXRlEhgKB3Bl'
    'cmNlbnQYAyABKA1SB3BlcmNlbnQSHQoKZndfdmVyc2lvbhgEIAEoDVIJZndWZXJzaW9u');

@$core.Deprecated('Use releaseNoteDescriptor instead')
const ReleaseNote$json = {
  '1': 'ReleaseNote',
  '2': [
    {'1': 'title_pl', '3': 1, '4': 1, '5': 9, '10': 'titlePl'},
    {'1': 'title_en', '3': 2, '4': 1, '5': 9, '10': 'titleEn'},
    {'1': 'text_pl', '3': 3, '4': 1, '5': 9, '10': 'textPl'},
    {'1': 'text_en', '3': 4, '4': 1, '5': 9, '10': 'textEn'},
    {
      '1': 'show',
      '3': 5,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.TourTopic',
      '10': 'show'
    },
  ],
};

/// Descriptor for `ReleaseNote`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List releaseNoteDescriptor = $convert.base64Decode(
    'CgtSZWxlYXNlTm90ZRIZCgh0aXRsZV9wbBgBIAEoCVIHdGl0bGVQbBIZCgh0aXRsZV9lbhgCIA'
    'EoCVIHdGl0bGVFbhIXCgd0ZXh0X3BsGAMgASgJUgZ0ZXh0UGwSFwoHdGV4dF9lbhgEIAEoCVIG'
    'dGV4dEVuEjQKBHNob3cYBSABKA4yIC5tb29uYmFzZS5jb21tYW5kZXIudjEuVG91clRvcGljUg'
    'RzaG93');

@$core.Deprecated('Use releaseNotesDescriptor instead')
const ReleaseNotes$json = {
  '1': 'ReleaseNotes',
  '2': [
    {'1': 'fw_version', '3': 1, '4': 1, '5': 13, '10': 'fwVersion'},
    {'1': 'released', '3': 2, '4': 1, '5': 13, '10': 'released'},
    {'1': 'oldest_allowed', '3': 3, '4': 1, '5': 13, '10': 'oldestAllowed'},
    {
      '1': 'notes',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.moonbase.commander.v1.ReleaseNote',
      '10': 'notes'
    },
  ],
};

/// Descriptor for `ReleaseNotes`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List releaseNotesDescriptor = $convert.base64Decode(
    'CgxSZWxlYXNlTm90ZXMSHQoKZndfdmVyc2lvbhgBIAEoDVIJZndWZXJzaW9uEhoKCHJlbGVhc2'
    'VkGAIgASgNUghyZWxlYXNlZBIlCg5vbGRlc3RfYWxsb3dlZBgDIAEoDVINb2xkZXN0QWxsb3dl'
    'ZBI4CgVub3RlcxgEIAMoCzIiLm1vb25iYXNlLmNvbW1hbmRlci52MS5SZWxlYXNlTm90ZVIFbm'
    '90ZXM=');

@$core.Deprecated('Use firmwareOfferDescriptor instead')
const FirmwareOffer$json = {
  '1': 'FirmwareOffer',
  '2': [
    {'1': 'fw_version', '3': 1, '4': 1, '5': 13, '10': 'fwVersion'},
    {'1': 'duration_s', '3': 2, '4': 1, '5': 13, '10': 'durationS'},
    {'1': 'module_count', '3': 3, '4': 1, '5': 13, '10': 'moduleCount'},
    {'1': 'host_name', '3': 4, '4': 1, '5': 9, '10': 'hostName'},
  ],
};

/// Descriptor for `FirmwareOffer`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List firmwareOfferDescriptor = $convert.base64Decode(
    'Cg1GaXJtd2FyZU9mZmVyEh0KCmZ3X3ZlcnNpb24YASABKA1SCWZ3VmVyc2lvbhIdCgpkdXJhdG'
    'lvbl9zGAIgASgNUglkdXJhdGlvblMSIQoMbW9kdWxlX2NvdW50GAMgASgNUgttb2R1bGVDb3Vu'
    'dBIbCglob3N0X25hbWUYBCABKAlSCGhvc3ROYW1l');

@$core.Deprecated('Use firmwareAnswerDescriptor instead')
const FirmwareAnswer$json = {
  '1': 'FirmwareAnswer',
  '2': [
    {'1': 'fw_version', '3': 1, '4': 1, '5': 13, '10': 'fwVersion'},
    {'1': 'accepted', '3': 2, '4': 1, '5': 8, '10': 'accepted'},
  ],
};

/// Descriptor for `FirmwareAnswer`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List firmwareAnswerDescriptor = $convert.base64Decode(
    'Cg5GaXJtd2FyZUFuc3dlchIdCgpmd192ZXJzaW9uGAEgASgNUglmd1ZlcnNpb24SGgoIYWNjZX'
    'B0ZWQYAiABKAhSCGFjY2VwdGVk');

@$core.Deprecated('Use firmwareGoBackDescriptor instead')
const FirmwareGoBack$json = {
  '1': 'FirmwareGoBack',
};

/// Descriptor for `FirmwareGoBack`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List firmwareGoBackDescriptor =
    $convert.base64Decode('Cg5GaXJtd2FyZUdvQmFjaw==');

@$core.Deprecated('Use powerContractDescriptor instead')
const PowerContract$json = {
  '1': 'PowerContract',
  '2': [
    {'1': 'millivolts', '3': 1, '4': 1, '5': 13, '10': 'millivolts'},
    {'1': 'milliamps', '3': 2, '4': 1, '5': 13, '10': 'milliamps'},
  ],
};

/// Descriptor for `PowerContract`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List powerContractDescriptor = $convert.base64Decode(
    'Cg1Qb3dlckNvbnRyYWN0Eh4KCm1pbGxpdm9sdHMYASABKA1SCm1pbGxpdm9sdHMSHAoJbWlsbG'
    'lhbXBzGAIgASgNUgltaWxsaWFtcHM=');

@$core.Deprecated('Use edgePowerDescriptor instead')
const EdgePower$json = {
  '1': 'EdgePower',
  '2': [
    {
      '1': 'edge',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.Edge',
      '10': 'edge'
    },
    {'1': 'enabled', '3': 2, '4': 1, '5': 8, '10': 'enabled'},
    {'1': 'budget_percent', '3': 3, '4': 1, '5': 13, '10': 'budgetPercent'},
  ],
};

/// Descriptor for `EdgePower`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List edgePowerDescriptor = $convert.base64Decode(
    'CglFZGdlUG93ZXISLwoEZWRnZRgBIAEoDjIbLm1vb25iYXNlLmNvbW1hbmRlci52MS5FZGdlUg'
    'RlZGdlEhgKB2VuYWJsZWQYAiABKAhSB2VuYWJsZWQSJQoOYnVkZ2V0X3BlcmNlbnQYAyABKA1S'
    'DWJ1ZGdldFBlcmNlbnQ=');

@$core.Deprecated('Use powerStatusDescriptor instead')
const PowerStatus$json = {
  '1': 'PowerStatus',
  '2': [
    {
      '1': 'state',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.PowerState',
      '10': 'state'
    },
    {
      '1': 'port',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.PortKind',
      '10': 'port'
    },
    {
      '1': 'contract',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.PowerContract',
      '10': 'contract'
    },
    {'1': 'min_supply_watts', '3': 4, '4': 1, '5': 13, '10': 'minSupplyWatts'},
    {
      '1': 'edges',
      '3': 5,
      '4': 3,
      '5': 11,
      '6': '.moonbase.commander.v1.EdgePower',
      '10': 'edges'
    },
  ],
};

/// Descriptor for `PowerStatus`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List powerStatusDescriptor = $convert.base64Decode(
    'CgtQb3dlclN0YXR1cxI3CgVzdGF0ZRgBIAEoDjIhLm1vb25iYXNlLmNvbW1hbmRlci52MS5Qb3'
    'dlclN0YXRlUgVzdGF0ZRIzCgRwb3J0GAIgASgOMh8ubW9vbmJhc2UuY29tbWFuZGVyLnYxLlBv'
    'cnRLaW5kUgRwb3J0EkAKCGNvbnRyYWN0GAMgASgLMiQubW9vbmJhc2UuY29tbWFuZGVyLnYxLl'
    'Bvd2VyQ29udHJhY3RSCGNvbnRyYWN0EigKEG1pbl9zdXBwbHlfd2F0dHMYBCABKA1SDm1pblN1'
    'cHBseVdhdHRzEjYKBWVkZ2VzGAUgAygLMiAubW9vbmJhc2UuY29tbWFuZGVyLnYxLkVkZ2VQb3'
    'dlclIFZWRnZXM=');

@$core.Deprecated('Use batteryStatusDescriptor instead')
const BatteryStatus$json = {
  '1': 'BatteryStatus',
  '2': [
    {'1': 'module_uid', '3': 1, '4': 1, '5': 12, '10': 'moduleUid'},
    {'1': 'percent', '3': 2, '4': 1, '5': 13, '10': 'percent'},
    {
      '1': 'state',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.BatteryState',
      '10': 'state'
    },
    {'1': 'eta_minutes', '3': 4, '4': 1, '5': 13, '10': 'etaMinutes'},
    {
      '1': 'charge_speed',
      '3': 5,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.ChargeSpeed',
      '10': 'chargeSpeed'
    },
  ],
};

/// Descriptor for `BatteryStatus`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List batteryStatusDescriptor = $convert.base64Decode(
    'Cg1CYXR0ZXJ5U3RhdHVzEh0KCm1vZHVsZV91aWQYASABKAxSCW1vZHVsZVVpZBIYCgdwZXJjZW'
    '50GAIgASgNUgdwZXJjZW50EjkKBXN0YXRlGAMgASgOMiMubW9vbmJhc2UuY29tbWFuZGVyLnYx'
    'LkJhdHRlcnlTdGF0ZVIFc3RhdGUSHwoLZXRhX21pbnV0ZXMYBCABKA1SCmV0YU1pbnV0ZXMSRQ'
    'oMY2hhcmdlX3NwZWVkGAUgASgOMiIubW9vbmJhc2UuY29tbWFuZGVyLnYxLkNoYXJnZVNwZWVk'
    'UgtjaGFyZ2VTcGVlZA==');

@$core.Deprecated('Use settingsDescriptor instead')
const Settings$json = {
  '1': 'Settings',
  '2': [
    {
      '1': 'brightness_percent',
      '3': 1,
      '4': 1,
      '5': 13,
      '9': 0,
      '10': 'brightnessPercent',
      '17': true
    },
    {
      '1': 'brightness_auto',
      '3': 2,
      '4': 1,
      '5': 8,
      '9': 1,
      '10': 'brightnessAuto',
      '17': true
    },
    {'1': 'sounds', '3': 3, '4': 1, '5': 8, '9': 2, '10': 'sounds', '17': true},
    {
      '1': 'language',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.Language',
      '9': 3,
      '10': 'language',
      '17': true
    },
    {
      '1': 'deck_full_charge',
      '3': 5,
      '4': 1,
      '5': 8,
      '9': 4,
      '10': 'deckFullCharge',
      '17': true
    },
    {
      '1': 'deck_sleep_minutes',
      '3': 6,
      '4': 1,
      '5': 13,
      '9': 5,
      '10': 'deckSleepMinutes',
      '17': true
    },
    {
      '1': 'raw_measurements',
      '3': 7,
      '4': 1,
      '5': 8,
      '9': 6,
      '10': 'rawMeasurements',
      '17': true
    },
    {
      '1': 'device_name',
      '3': 8,
      '4': 1,
      '5': 9,
      '9': 7,
      '10': 'deviceName',
      '17': true
    },
    {
      '1': 'theme',
      '3': 9,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.Theme',
      '9': 8,
      '10': 'theme',
      '17': true
    },
    {
      '1': 'deck_idle',
      '3': 10,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.DeckIdle',
      '9': 9,
      '10': 'deckIdle',
      '17': true
    },
    {
      '1': 'deck_idle_minutes',
      '3': 11,
      '4': 1,
      '5': 13,
      '9': 10,
      '10': 'deckIdleMinutes',
      '17': true
    },
    {
      '1': 'deck_shows_percent',
      '3': 12,
      '4': 1,
      '5': 8,
      '9': 11,
      '10': 'deckShowsPercent',
      '17': true
    },
    {
      '1': 'deck_shows_time',
      '3': 13,
      '4': 1,
      '5': 8,
      '9': 12,
      '10': 'deckShowsTime',
      '17': true
    },
    {
      '1': 'deck_shows_speed',
      '3': 14,
      '4': 1,
      '5': 8,
      '9': 13,
      '10': 'deckShowsSpeed',
      '17': true
    },
    {
      '1': 'start_style',
      '3': 15,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.StartStyle',
      '9': 14,
      '10': 'startStyle',
      '17': true
    },
    {
      '1': 'deck_start',
      '3': 16,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.DeckStart',
      '9': 15,
      '10': 'deckStart',
      '17': true
    },
    {
      '1': 'fader_sweep',
      '3': 17,
      '4': 1,
      '5': 8,
      '9': 16,
      '10': 'faderSweep',
      '17': true
    },
    {
      '1': 'start_sound',
      '3': 18,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.StartSound',
      '9': 17,
      '10': 'startSound',
      '17': true
    },
    {
      '1': 'demo_content',
      '3': 20,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.DemoContent',
      '9': 18,
      '10': 'demoContent',
      '17': true
    },
    {
      '1': 'demo_sound',
      '3': 21,
      '4': 1,
      '5': 8,
      '9': 19,
      '10': 'demoSound',
      '17': true
    },
    {'1': 'hints', '3': 22, '4': 1, '5': 8, '9': 20, '10': 'hints', '17': true},
    {
      '1': 'reduce_motion',
      '3': 23,
      '4': 1,
      '5': 8,
      '9': 21,
      '10': 'reduceMotion',
      '17': true
    },
    {
      '1': 'key_captions',
      '3': 24,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.KeyCaptions',
      '9': 22,
      '10': 'keyCaptions',
      '17': true
    },
    {
      '1': 'brightness_sensitivity',
      '3': 25,
      '4': 1,
      '5': 13,
      '9': 23,
      '10': 'brightnessSensitivity',
      '17': true
    },
  ],
  '8': [
    {'1': '_brightness_percent'},
    {'1': '_brightness_auto'},
    {'1': '_sounds'},
    {'1': '_language'},
    {'1': '_deck_full_charge'},
    {'1': '_deck_sleep_minutes'},
    {'1': '_raw_measurements'},
    {'1': '_device_name'},
    {'1': '_theme'},
    {'1': '_deck_idle'},
    {'1': '_deck_idle_minutes'},
    {'1': '_deck_shows_percent'},
    {'1': '_deck_shows_time'},
    {'1': '_deck_shows_speed'},
    {'1': '_start_style'},
    {'1': '_deck_start'},
    {'1': '_fader_sweep'},
    {'1': '_start_sound'},
    {'1': '_demo_content'},
    {'1': '_demo_sound'},
    {'1': '_hints'},
    {'1': '_reduce_motion'},
    {'1': '_key_captions'},
    {'1': '_brightness_sensitivity'},
  ],
  '9': [
    {'1': 19, '2': 20},
  ],
};

/// Descriptor for `Settings`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List settingsDescriptor = $convert.base64Decode(
    'CghTZXR0aW5ncxIyChJicmlnaHRuZXNzX3BlcmNlbnQYASABKA1IAFIRYnJpZ2h0bmVzc1Blcm'
    'NlbnSIAQESLAoPYnJpZ2h0bmVzc19hdXRvGAIgASgISAFSDmJyaWdodG5lc3NBdXRviAEBEhsK'
    'BnNvdW5kcxgDIAEoCEgCUgZzb3VuZHOIAQESQAoIbGFuZ3VhZ2UYBCABKA4yHy5tb29uYmFzZS'
    '5jb21tYW5kZXIudjEuTGFuZ3VhZ2VIA1IIbGFuZ3VhZ2WIAQESLQoQZGVja19mdWxsX2NoYXJn'
    'ZRgFIAEoCEgEUg5kZWNrRnVsbENoYXJnZYgBARIxChJkZWNrX3NsZWVwX21pbnV0ZXMYBiABKA'
    '1IBVIQZGVja1NsZWVwTWludXRlc4gBARIuChByYXdfbWVhc3VyZW1lbnRzGAcgASgISAZSD3Jh'
    'd01lYXN1cmVtZW50c4gBARIkCgtkZXZpY2VfbmFtZRgIIAEoCUgHUgpkZXZpY2VOYW1liAEBEj'
    'cKBXRoZW1lGAkgASgOMhwubW9vbmJhc2UuY29tbWFuZGVyLnYxLlRoZW1lSAhSBXRoZW1liAEB'
    'EkEKCWRlY2tfaWRsZRgKIAEoDjIfLm1vb25iYXNlLmNvbW1hbmRlci52MS5EZWNrSWRsZUgJUg'
    'hkZWNrSWRsZYgBARIvChFkZWNrX2lkbGVfbWludXRlcxgLIAEoDUgKUg9kZWNrSWRsZU1pbnV0'
    'ZXOIAQESMQoSZGVja19zaG93c19wZXJjZW50GAwgASgISAtSEGRlY2tTaG93c1BlcmNlbnSIAQ'
    'ESKwoPZGVja19zaG93c190aW1lGA0gASgISAxSDWRlY2tTaG93c1RpbWWIAQESLQoQZGVja19z'
    'aG93c19zcGVlZBgOIAEoCEgNUg5kZWNrU2hvd3NTcGVlZIgBARJHCgtzdGFydF9zdHlsZRgPIA'
    'EoDjIhLm1vb25iYXNlLmNvbW1hbmRlci52MS5TdGFydFN0eWxlSA5SCnN0YXJ0U3R5bGWIAQES'
    'RAoKZGVja19zdGFydBgQIAEoDjIgLm1vb25iYXNlLmNvbW1hbmRlci52MS5EZWNrU3RhcnRID1'
    'IJZGVja1N0YXJ0iAEBEiQKC2ZhZGVyX3N3ZWVwGBEgASgISBBSCmZhZGVyU3dlZXCIAQESRwoL'
    'c3RhcnRfc291bmQYEiABKA4yIS5tb29uYmFzZS5jb21tYW5kZXIudjEuU3RhcnRTb3VuZEgRUg'
    'pzdGFydFNvdW5kiAEBEkoKDGRlbW9fY29udGVudBgUIAEoDjIiLm1vb25iYXNlLmNvbW1hbmRl'
    'ci52MS5EZW1vQ29udGVudEgSUgtkZW1vQ29udGVudIgBARIiCgpkZW1vX3NvdW5kGBUgASgISB'
    'NSCWRlbW9Tb3VuZIgBARIZCgVoaW50cxgWIAEoCEgUUgVoaW50c4gBARIoCg1yZWR1Y2VfbW90'
    'aW9uGBcgASgISBVSDHJlZHVjZU1vdGlvbogBARJKCgxrZXlfY2FwdGlvbnMYGCABKA4yIi5tb2'
    '9uYmFzZS5jb21tYW5kZXIudjEuS2V5Q2FwdGlvbnNIFlILa2V5Q2FwdGlvbnOIAQESOgoWYnJp'
    'Z2h0bmVzc19zZW5zaXRpdml0eRgZIAEoDUgXUhVicmlnaHRuZXNzU2Vuc2l0aXZpdHmIAQFCFQ'
    'oTX2JyaWdodG5lc3NfcGVyY2VudEISChBfYnJpZ2h0bmVzc19hdXRvQgkKB19zb3VuZHNCCwoJ'
    'X2xhbmd1YWdlQhMKEV9kZWNrX2Z1bGxfY2hhcmdlQhUKE19kZWNrX3NsZWVwX21pbnV0ZXNCEw'
    'oRX3Jhd19tZWFzdXJlbWVudHNCDgoMX2RldmljZV9uYW1lQggKBl90aGVtZUIMCgpfZGVja19p'
    'ZGxlQhQKEl9kZWNrX2lkbGVfbWludXRlc0IVChNfZGVja19zaG93c19wZXJjZW50QhIKEF9kZW'
    'NrX3Nob3dzX3RpbWVCEwoRX2RlY2tfc2hvd3Nfc3BlZWRCDgoMX3N0YXJ0X3N0eWxlQg0KC19k'
    'ZWNrX3N0YXJ0Qg4KDF9mYWRlcl9zd2VlcEIOCgxfc3RhcnRfc291bmRCDwoNX2RlbW9fY29udG'
    'VudEINCgtfZGVtb19zb3VuZEIICgZfaGludHNCEAoOX3JlZHVjZV9tb3Rpb25CDwoNX2tleV9j'
    'YXB0aW9uc0IZChdfYnJpZ2h0bmVzc19zZW5zaXRpdml0eUoECBMQFA==');

@$core.Deprecated('Use faderCalibrateDescriptor instead')
const FaderCalibrate$json = {
  '1': 'FaderCalibrate',
  '2': [
    {
      '1': 'control',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.ControlRef',
      '10': 'control'
    },
  ],
};

/// Descriptor for `FaderCalibrate`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List faderCalibrateDescriptor = $convert.base64Decode(
    'Cg5GYWRlckNhbGlicmF0ZRI7Cgdjb250cm9sGAEgASgLMiEubW9vbmJhc2UuY29tbWFuZGVyLn'
    'YxLkNvbnRyb2xSZWZSB2NvbnRyb2w=');

@$core.Deprecated('Use factoryResetDescriptor instead')
const FactoryReset$json = {
  '1': 'FactoryReset',
  '2': [
    {'1': 'settings', '3': 2, '4': 1, '5': 8, '10': 'settings'},
    {'1': 'profiles', '3': 3, '4': 1, '5': 8, '10': 'profiles'},
    {'1': 'pairings', '3': 4, '4': 1, '5': 8, '10': 'pairings'},
    {'1': 'decks', '3': 5, '4': 1, '5': 8, '10': 'decks'},
  ],
  '9': [
    {'1': 1, '2': 2},
  ],
};

/// Descriptor for `FactoryReset`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List factoryResetDescriptor = $convert.base64Decode(
    'CgxGYWN0b3J5UmVzZXQSGgoIc2V0dGluZ3MYAiABKAhSCHNldHRpbmdzEhoKCHByb2ZpbGVzGA'
    'MgASgIUghwcm9maWxlcxIaCghwYWlyaW5ncxgEIAEoCFIIcGFpcmluZ3MSFAoFZGVja3MYBSAB'
    'KAhSBWRlY2tzSgQIARAC');

@$core.Deprecated('Use demoStartDescriptor instead')
const DemoStart$json = {
  '1': 'DemoStart',
  '2': [
    {
      '1': 'content',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.DemoContent',
      '10': 'content'
    },
    {'1': 'sound', '3': 2, '4': 1, '5': 8, '10': 'sound'},
    {'1': 'shop_mode', '3': 3, '4': 1, '5': 8, '10': 'shopMode'},
  ],
};

/// Descriptor for `DemoStart`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List demoStartDescriptor = $convert.base64Decode(
    'CglEZW1vU3RhcnQSPAoHY29udGVudBgBIAEoDjIiLm1vb25iYXNlLmNvbW1hbmRlci52MS5EZW'
    '1vQ29udGVudFIHY29udGVudBIUCgVzb3VuZBgCIAEoCFIFc291bmQSGwoJc2hvcF9tb2RlGAMg'
    'ASgIUghzaG9wTW9kZQ==');

@$core.Deprecated('Use demoStopDescriptor instead')
const DemoStop$json = {
  '1': 'DemoStop',
};

/// Descriptor for `DemoStop`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List demoStopDescriptor =
    $convert.base64Decode('CghEZW1vU3RvcA==');

@$core.Deprecated('Use demoControlDescriptor instead')
const DemoControl$json = {
  '1': 'DemoControl',
  '2': [
    {
      '1': 'scene',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.DemoScene',
      '9': 0,
      '10': 'scene'
    },
    {
      '1': 'faders',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.DemoFaders',
      '9': 0,
      '10': 'faders'
    },
    {'1': 'next', '3': 3, '4': 1, '5': 8, '9': 0, '10': 'next'},
    {'1': 'play', '3': 4, '4': 1, '5': 8, '9': 0, '10': 'play'},
  ],
  '8': [
    {'1': 'control'},
  ],
};

/// Descriptor for `DemoControl`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List demoControlDescriptor = $convert.base64Decode(
    'CgtEZW1vQ29udHJvbBI4CgVzY2VuZRgBIAEoDjIgLm1vb25iYXNlLmNvbW1hbmRlci52MS5EZW'
    '1vU2NlbmVIAFIFc2NlbmUSOwoGZmFkZXJzGAIgASgOMiEubW9vbmJhc2UuY29tbWFuZGVyLnYx'
    'LkRlbW9GYWRlcnNIAFIGZmFkZXJzEhQKBG5leHQYAyABKAhIAFIEbmV4dBIUCgRwbGF5GAQgAS'
    'gISABSBHBsYXlCCQoHY29udHJvbA==');

@$core.Deprecated('Use demoStateDescriptor instead')
const DemoState$json = {
  '1': 'DemoState',
  '2': [
    {
      '1': 'content',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.DemoContent',
      '10': 'content'
    },
    {
      '1': 'scene',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.DemoScene',
      '10': 'scene'
    },
    {'1': 'step', '3': 3, '4': 1, '5': 13, '10': 'step'},
    {'1': 'sound', '3': 4, '4': 1, '5': 8, '10': 'sound'},
    {'1': 'shop_mode', '3': 5, '4': 1, '5': 8, '10': 'shopMode'},
    {'1': 'shop_code_set', '3': 6, '4': 1, '5': 8, '10': 'shopCodeSet'},
    {
      '1': 'faders',
      '3': 7,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.DemoFaders',
      '10': 'faders'
    },
  ],
};

/// Descriptor for `DemoState`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List demoStateDescriptor = $convert.base64Decode(
    'CglEZW1vU3RhdGUSPAoHY29udGVudBgBIAEoDjIiLm1vb25iYXNlLmNvbW1hbmRlci52MS5EZW'
    '1vQ29udGVudFIHY29udGVudBI2CgVzY2VuZRgCIAEoDjIgLm1vb25iYXNlLmNvbW1hbmRlci52'
    'MS5EZW1vU2NlbmVSBXNjZW5lEhIKBHN0ZXAYAyABKA1SBHN0ZXASFAoFc291bmQYBCABKAhSBX'
    'NvdW5kEhsKCXNob3BfbW9kZRgFIAEoCFIIc2hvcE1vZGUSIgoNc2hvcF9jb2RlX3NldBgGIAEo'
    'CFILc2hvcENvZGVTZXQSOQoGZmFkZXJzGAcgASgOMiEubW9vbmJhc2UuY29tbWFuZGVyLnYxLk'
    'RlbW9GYWRlcnNSBmZhZGVycw==');

@$core.Deprecated('Use unlockChallengeDescriptor instead')
const UnlockChallenge$json = {
  '1': 'UnlockChallenge',
  '2': [
    {'1': 'nonce', '3': 1, '4': 1, '5': 12, '10': 'nonce'},
    {'1': 'salt', '3': 2, '4': 1, '5': 12, '10': 'salt'},
    {'1': 'service_nonce', '3': 3, '4': 1, '5': 12, '10': 'serviceNonce'},
    {'1': 'pause_s', '3': 4, '4': 1, '5': 13, '10': 'pauseS'},
  ],
};

/// Descriptor for `UnlockChallenge`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List unlockChallengeDescriptor = $convert.base64Decode(
    'Cg9VbmxvY2tDaGFsbGVuZ2USFAoFbm9uY2UYASABKAxSBW5vbmNlEhIKBHNhbHQYAiABKAxSBH'
    'NhbHQSIwoNc2VydmljZV9ub25jZRgDIAEoDFIMc2VydmljZU5vbmNlEhcKB3BhdXNlX3MYBCAB'
    'KA1SBnBhdXNlUw==');

@$core.Deprecated('Use pairingProofDescriptor instead')
const PairingProof$json = {
  '1': 'PairingProof',
  '2': [
    {'1': 'pairing_id', '3': 1, '4': 1, '5': 12, '10': 'pairingId'},
    {'1': 'mac', '3': 2, '4': 1, '5': 12, '10': 'mac'},
  ],
};

/// Descriptor for `PairingProof`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pairingProofDescriptor = $convert.base64Decode(
    'CgxQYWlyaW5nUHJvb2YSHQoKcGFpcmluZ19pZBgBIAEoDFIJcGFpcmluZ0lkEhAKA21hYxgCIA'
    'EoDFIDbWFj');

@$core.Deprecated('Use lockStateDescriptor instead')
const LockState$json = {
  '1': 'LockState',
  '2': [
    {
      '1': 'kind',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.LockKind',
      '10': 'kind'
    },
    {'1': 'minutes', '3': 2, '4': 1, '5': 13, '10': 'minutes'},
    {'1': 'locked', '3': 3, '4': 1, '5': 8, '10': 'locked'},
    {'1': 'trusted', '3': 4, '4': 1, '5': 8, '10': 'trusted'},
  ],
};

/// Descriptor for `LockState`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List lockStateDescriptor = $convert.base64Decode(
    'CglMb2NrU3RhdGUSMwoEa2luZBgBIAEoDjIfLm1vb25iYXNlLmNvbW1hbmRlci52MS5Mb2NrS2'
    'luZFIEa2luZBIYCgdtaW51dGVzGAIgASgNUgdtaW51dGVzEhYKBmxvY2tlZBgDIAEoCFIGbG9j'
    'a2VkEhgKB3RydXN0ZWQYBCABKAhSB3RydXN0ZWQ=');

@$core.Deprecated('Use lockCodeStatusDescriptor instead')
const LockCodeStatus$json = {
  '1': 'LockCodeStatus',
  '2': [
    {
      '1': 'state',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.LockCodeState',
      '10': 'state'
    },
    {'1': 'seconds_left', '3': 2, '4': 1, '5': 13, '10': 'secondsLeft'},
  ],
};

/// Descriptor for `LockCodeStatus`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List lockCodeStatusDescriptor = $convert.base64Decode(
    'Cg5Mb2NrQ29kZVN0YXR1cxI6CgVzdGF0ZRgBIAEoDjIkLm1vb25iYXNlLmNvbW1hbmRlci52MS'
    '5Mb2NrQ29kZVN0YXRlUgVzdGF0ZRIhCgxzZWNvbmRzX2xlZnQYAiABKA1SC3NlY29uZHNMZWZ0');

@$core.Deprecated('Use lockChangeDescriptor instead')
const LockChange$json = {
  '1': 'LockChange',
  '2': [
    {
      '1': 'minutes',
      '3': 1,
      '4': 1,
      '5': 13,
      '9': 0,
      '10': 'minutes',
      '17': true
    },
    {'1': 'now', '3': 2, '4': 1, '5': 8, '10': 'now'},
  ],
  '8': [
    {'1': '_minutes'},
  ],
};

/// Descriptor for `LockChange`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List lockChangeDescriptor = $convert.base64Decode(
    'CgpMb2NrQ2hhbmdlEh0KB21pbnV0ZXMYASABKA1IAFIHbWludXRlc4gBARIQCgNub3cYAiABKA'
    'hSA25vd0IKCghfbWludXRlcw==');

@$core.Deprecated('Use unlockDescriptor instead')
const Unlock$json = {
  '1': 'Unlock',
  '2': [
    {
      '1': 'pairing',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.PairingProof',
      '9': 0,
      '10': 'pairing'
    },
    {'1': 'recovery', '3': 2, '4': 1, '5': 12, '9': 0, '10': 'recovery'},
    {'1': 'service', '3': 3, '4': 1, '5': 12, '9': 0, '10': 'service'},
    {'1': 'keep_lock', '3': 4, '4': 1, '5': 8, '10': 'keepLock'},
  ],
  '8': [
    {'1': 'proof'},
  ],
};

/// Descriptor for `Unlock`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List unlockDescriptor = $convert.base64Decode(
    'CgZVbmxvY2sSPwoHcGFpcmluZxgBIAEoCzIjLm1vb25iYXNlLmNvbW1hbmRlci52MS5QYWlyaW'
    '5nUHJvb2ZIAFIHcGFpcmluZxIcCghyZWNvdmVyeRgCIAEoDEgAUghyZWNvdmVyeRIaCgdzZXJ2'
    'aWNlGAMgASgMSABSB3NlcnZpY2USGwoJa2VlcF9sb2NrGAQgASgIUghrZWVwTG9ja0IHCgVwcm'
    '9vZg==');

@$core.Deprecated('Use tourStateDescriptor instead')
const TourState$json = {
  '1': 'TourState',
  '2': [
    {
      '1': 'topic',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.TourTopic',
      '10': 'topic'
    },
    {'1': 'step', '3': 2, '4': 1, '5': 13, '10': 'step'},
    {'1': 'steps', '3': 3, '4': 1, '5': 13, '10': 'steps'},
  ],
};

/// Descriptor for `TourState`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List tourStateDescriptor = $convert.base64Decode(
    'CglUb3VyU3RhdGUSNgoFdG9waWMYASABKA4yIC5tb29uYmFzZS5jb21tYW5kZXIudjEuVG91cl'
    'RvcGljUgV0b3BpYxISCgRzdGVwGAIgASgNUgRzdGVwEhQKBXN0ZXBzGAMgASgNUgVzdGVwcw==');

@$core.Deprecated('Use tourStopDescriptor instead')
const TourStop$json = {
  '1': 'TourStop',
};

/// Descriptor for `TourStop`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List tourStopDescriptor =
    $convert.base64Decode('CghUb3VyU3RvcA==');

@$core.Deprecated('Use tourStartDescriptor instead')
const TourStart$json = {
  '1': 'TourStart',
  '2': [
    {'1': 'whole', '3': 1, '4': 1, '5': 8, '10': 'whole'},
  ],
};

/// Descriptor for `TourStart`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List tourStartDescriptor =
    $convert.base64Decode('CglUb3VyU3RhcnQSFAoFd2hvbGUYASABKAhSBXdob2xl');

@$core.Deprecated('Use projectRequestDescriptor instead')
const ProjectRequest$json = {
  '1': 'ProjectRequest',
  '2': [
    {
      '1': 'kind',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.ProjectKind',
      '10': 'kind'
    },
    {'1': 'open', '3': 2, '4': 1, '5': 8, '10': 'open'},
  ],
};

/// Descriptor for `ProjectRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List projectRequestDescriptor = $convert.base64Decode(
    'Cg5Qcm9qZWN0UmVxdWVzdBI2CgRraW5kGAEgASgOMiIubW9vbmJhc2UuY29tbWFuZGVyLnYxLl'
    'Byb2plY3RLaW5kUgRraW5kEhIKBG9wZW4YAiABKAhSBG9wZW4=');

@$core.Deprecated('Use projectStatusDescriptor instead')
const ProjectStatus$json = {
  '1': 'ProjectStatus',
  '2': [
    {
      '1': 'kind',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.ProjectKind',
      '10': 'kind'
    },
    {
      '1': 'phase',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.ProjectPhase',
      '10': 'phase'
    },
  ],
};

/// Descriptor for `ProjectStatus`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List projectStatusDescriptor = $convert.base64Decode(
    'Cg1Qcm9qZWN0U3RhdHVzEjYKBGtpbmQYASABKA4yIi5tb29uYmFzZS5jb21tYW5kZXIudjEuUH'
    'JvamVjdEtpbmRSBGtpbmQSOQoFcGhhc2UYAiABKA4yIy5tb29uYmFzZS5jb21tYW5kZXIudjEu'
    'UHJvamVjdFBoYXNlUgVwaGFzZQ==');

@$core.Deprecated('Use projectOfferDescriptor instead')
const ProjectOffer$json = {
  '1': 'ProjectOffer',
  '2': [
    {
      '1': 'kind',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.ProjectKind',
      '10': 'kind'
    },
    {'1': 'open', '3': 2, '4': 1, '5': 8, '10': 'open'},
  ],
};

/// Descriptor for `ProjectOffer`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List projectOfferDescriptor = $convert.base64Decode(
    'CgxQcm9qZWN0T2ZmZXISNgoEa2luZBgBIAEoDjIiLm1vb25iYXNlLmNvbW1hbmRlci52MS5Qcm'
    '9qZWN0S2luZFIEa2luZBISCgRvcGVuGAIgASgIUgRvcGVu');

@$core.Deprecated('Use wifiNetworkDescriptor instead')
const WifiNetwork$json = {
  '1': 'WifiNetwork',
  '2': [
    {'1': 'ssid', '3': 1, '4': 1, '5': 9, '10': 'ssid'},
    {'1': 'rssi_dbm', '3': 2, '4': 1, '5': 17, '10': 'rssiDbm'},
    {'1': 'secured', '3': 3, '4': 1, '5': 8, '10': 'secured'},
    {'1': 'saved', '3': 4, '4': 1, '5': 8, '10': 'saved'},
  ],
};

/// Descriptor for `WifiNetwork`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List wifiNetworkDescriptor = $convert.base64Decode(
    'CgtXaWZpTmV0d29yaxISCgRzc2lkGAEgASgJUgRzc2lkEhkKCHJzc2lfZGJtGAIgASgRUgdyc3'
    'NpRGJtEhgKB3NlY3VyZWQYAyABKAhSB3NlY3VyZWQSFAoFc2F2ZWQYBCABKAhSBXNhdmVk');

@$core.Deprecated('Use wifiScanDescriptor instead')
const WifiScan$json = {
  '1': 'WifiScan',
  '2': [
    {
      '1': 'networks',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.moonbase.commander.v1.WifiNetwork',
      '10': 'networks'
    },
  ],
};

/// Descriptor for `WifiScan`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List wifiScanDescriptor = $convert.base64Decode(
    'CghXaWZpU2NhbhI+CghuZXR3b3JrcxgBIAMoCzIiLm1vb25iYXNlLmNvbW1hbmRlci52MS5XaW'
    'ZpTmV0d29ya1IIbmV0d29ya3M=');

@$core.Deprecated('Use wifiJoinDescriptor instead')
const WifiJoin$json = {
  '1': 'WifiJoin',
  '2': [
    {'1': 'ssid', '3': 1, '4': 1, '5': 9, '10': 'ssid'},
    {'1': 'password', '3': 2, '4': 1, '5': 9, '10': 'password'},
  ],
};

/// Descriptor for `WifiJoin`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List wifiJoinDescriptor = $convert.base64Decode(
    'CghXaWZpSm9pbhISCgRzc2lkGAEgASgJUgRzc2lkEhoKCHBhc3N3b3JkGAIgASgJUghwYXNzd2'
    '9yZA==');

@$core.Deprecated('Use wifiForgetDescriptor instead')
const WifiForget$json = {
  '1': 'WifiForget',
  '2': [
    {'1': 'ssid', '3': 1, '4': 1, '5': 9, '10': 'ssid'},
  ],
};

/// Descriptor for `WifiForget`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List wifiForgetDescriptor =
    $convert.base64Decode('CgpXaWZpRm9yZ2V0EhIKBHNzaWQYASABKAlSBHNzaWQ=');

@$core.Deprecated('Use wifiStatusDescriptor instead')
const WifiStatus$json = {
  '1': 'WifiStatus',
  '2': [
    {'1': 'connected', '3': 1, '4': 1, '5': 8, '10': 'connected'},
    {'1': 'ssid', '3': 2, '4': 1, '5': 9, '10': 'ssid'},
    {'1': 'rssi_dbm', '3': 3, '4': 1, '5': 17, '10': 'rssiDbm'},
    {'1': 'address', '3': 4, '4': 1, '5': 9, '10': 'address'},
    {
      '1': 'route',
      '3': 5,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.LinkRoute',
      '10': 'route'
    },
  ],
};

/// Descriptor for `WifiStatus`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List wifiStatusDescriptor = $convert.base64Decode(
    'CgpXaWZpU3RhdHVzEhwKCWNvbm5lY3RlZBgBIAEoCFIJY29ubmVjdGVkEhIKBHNzaWQYAiABKA'
    'lSBHNzaWQSGQoIcnNzaV9kYm0YAyABKBFSB3Jzc2lEYm0SGAoHYWRkcmVzcxgEIAEoCVIHYWRk'
    'cmVzcxI2CgVyb3V0ZRgFIAEoDjIgLm1vb25iYXNlLmNvbW1hbmRlci52MS5MaW5rUm91dGVSBX'
    'JvdXRl');

@$core.Deprecated('Use routeSettingsDescriptor instead')
const RouteSettings$json = {
  '1': 'RouteSettings',
  '2': [
    {
      '1': 'order',
      '3': 1,
      '4': 3,
      '5': 14,
      '6': '.moonbase.commander.v1.LinkRoute',
      '10': 'order'
    },
    {
      '1': 'disabled',
      '3': 2,
      '4': 3,
      '5': 14,
      '6': '.moonbase.commander.v1.LinkRoute',
      '10': 'disabled'
    },
  ],
};

/// Descriptor for `RouteSettings`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List routeSettingsDescriptor = $convert.base64Decode(
    'Cg1Sb3V0ZVNldHRpbmdzEjYKBW9yZGVyGAEgAygOMiAubW9vbmJhc2UuY29tbWFuZGVyLnYxLk'
    'xpbmtSb3V0ZVIFb3JkZXISPAoIZGlzYWJsZWQYAiADKA4yIC5tb29uYmFzZS5jb21tYW5kZXIu'
    'djEuTGlua1JvdXRlUghkaXNhYmxlZA==');

@$core.Deprecated('Use pairingOfferDescriptor instead')
const PairingOffer$json = {
  '1': 'PairingOffer',
  '2': [
    {'1': 'public_key', '3': 1, '4': 1, '5': 12, '10': 'publicKey'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
  ],
};

/// Descriptor for `PairingOffer`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pairingOfferDescriptor = $convert.base64Decode(
    'CgxQYWlyaW5nT2ZmZXISHQoKcHVibGljX2tleRgBIAEoDFIJcHVibGljS2V5EhIKBG5hbWUYAi'
    'ABKAlSBG5hbWU=');

@$core.Deprecated('Use pairingStatusDescriptor instead')
const PairingStatus$json = {
  '1': 'PairingStatus',
  '2': [
    {
      '1': 'state',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.PairingState',
      '10': 'state'
    },
    {'1': 'seconds_left', '3': 2, '4': 1, '5': 13, '10': 'secondsLeft'},
  ],
};

/// Descriptor for `PairingStatus`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pairingStatusDescriptor = $convert.base64Decode(
    'Cg1QYWlyaW5nU3RhdHVzEjkKBXN0YXRlGAEgASgOMiMubW9vbmJhc2UuY29tbWFuZGVyLnYxLl'
    'BhaXJpbmdTdGF0ZVIFc3RhdGUSIQoMc2Vjb25kc19sZWZ0GAIgASgNUgtzZWNvbmRzTGVmdA==');

@$core.Deprecated('Use pairingDescriptor instead')
const Pairing$json = {
  '1': 'Pairing',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 12, '10': 'id'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {'1': 'last_seen_ms', '3': 3, '4': 1, '5': 4, '10': 'lastSeenMs'},
  ],
};

/// Descriptor for `Pairing`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pairingDescriptor = $convert.base64Decode(
    'CgdQYWlyaW5nEg4KAmlkGAEgASgMUgJpZBISCgRuYW1lGAIgASgJUgRuYW1lEiAKDGxhc3Rfc2'
    'Vlbl9tcxgDIAEoBFIKbGFzdFNlZW5Ncw==');

@$core.Deprecated('Use pairingListDescriptor instead')
const PairingList$json = {
  '1': 'PairingList',
  '2': [
    {
      '1': 'pairings',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.moonbase.commander.v1.Pairing',
      '10': 'pairings'
    },
  ],
};

/// Descriptor for `PairingList`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pairingListDescriptor = $convert.base64Decode(
    'CgtQYWlyaW5nTGlzdBI6CghwYWlyaW5ncxgBIAMoCzIeLm1vb25iYXNlLmNvbW1hbmRlci52MS'
    '5QYWlyaW5nUghwYWlyaW5ncw==');

@$core.Deprecated('Use pairingRemoveDescriptor instead')
const PairingRemove$json = {
  '1': 'PairingRemove',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 12, '10': 'id'},
  ],
};

/// Descriptor for `PairingRemove`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pairingRemoveDescriptor =
    $convert.base64Decode('Cg1QYWlyaW5nUmVtb3ZlEg4KAmlkGAEgASgMUgJpZA==');

@$core.Deprecated('Use moduleDiagnosticsDescriptor instead')
const ModuleDiagnostics$json = {
  '1': 'ModuleDiagnostics',
  '2': [
    {'1': 'module_uid', '3': 1, '4': 1, '5': 12, '10': 'moduleUid'},
    {'1': 'frames', '3': 2, '4': 1, '5': 13, '10': 'frames'},
    {'1': 'crc_errors', '3': 3, '4': 1, '5': 13, '10': 'crcErrors'},
    {'1': 'retries', '3': 4, '4': 1, '5': 13, '10': 'retries'},
  ],
};

/// Descriptor for `ModuleDiagnostics`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List moduleDiagnosticsDescriptor = $convert.base64Decode(
    'ChFNb2R1bGVEaWFnbm9zdGljcxIdCgptb2R1bGVfdWlkGAEgASgMUgltb2R1bGVVaWQSFgoGZn'
    'JhbWVzGAIgASgNUgZmcmFtZXMSHQoKY3JjX2Vycm9ycxgDIAEoDVIJY3JjRXJyb3JzEhgKB3Jl'
    'dHJpZXMYBCABKA1SB3JldHJpZXM=');

@$core.Deprecated('Use diagnosticsDescriptor instead')
const Diagnostics$json = {
  '1': 'Diagnostics',
  '2': [
    {'1': 'uptime_s', '3': 1, '4': 1, '5': 13, '10': 'uptimeS'},
    {'1': 'free_heap', '3': 2, '4': 1, '5': 13, '10': 'freeHeap'},
    {'1': 'frames_in', '3': 3, '4': 1, '5': 13, '10': 'framesIn'},
    {'1': 'frames_out', '3': 4, '4': 1, '5': 13, '10': 'framesOut'},
    {'1': 'crc_errors', '3': 5, '4': 1, '5': 13, '10': 'crcErrors'},
    {
      '1': 'modules',
      '3': 6,
      '4': 3,
      '5': 11,
      '6': '.moonbase.commander.v1.ModuleDiagnostics',
      '10': 'modules'
    },
  ],
};

/// Descriptor for `Diagnostics`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List diagnosticsDescriptor = $convert.base64Decode(
    'CgtEaWFnbm9zdGljcxIZCgh1cHRpbWVfcxgBIAEoDVIHdXB0aW1lUxIbCglmcmVlX2hlYXAYAi'
    'ABKA1SCGZyZWVIZWFwEhsKCWZyYW1lc19pbhgDIAEoDVIIZnJhbWVzSW4SHQoKZnJhbWVzX291'
    'dBgEIAEoDVIJZnJhbWVzT3V0Eh0KCmNyY19lcnJvcnMYBSABKA1SCWNyY0Vycm9ycxJCCgdtb2'
    'R1bGVzGAYgAygLMigubW9vbmJhc2UuY29tbWFuZGVyLnYxLk1vZHVsZURpYWdub3N0aWNzUgdt'
    'b2R1bGVz');

@$core.Deprecated('Use deviceLogDescriptor instead')
const DeviceLog$json = {
  '1': 'DeviceLog',
  '2': [
    {'1': 'uptime_s', '3': 1, '4': 1, '5': 13, '10': 'uptimeS'},
    {
      '1': 'last_restart',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.RestartReason',
      '10': 'lastRestart'
    },
    {
      '1': 'last_restart_time',
      '3': 3,
      '4': 1,
      '5': 13,
      '10': 'lastRestartTime'
    },
    {
      '1': 'restarts_after_fault',
      '3': 4,
      '4': 1,
      '5': 13,
      '10': 'restartsAfterFault'
    },
    {
      '1': 'last_failed_test',
      '3': 5,
      '4': 1,
      '5': 14,
      '6': '.moonbase.commander.v1.StartTest',
      '10': 'lastFailedTest'
    },
    {
      '1': 'last_failed_test_time',
      '3': 6,
      '4': 1,
      '5': 13,
      '10': 'lastFailedTestTime'
    },
    {'1': 'rollbacks', '3': 7, '4': 1, '5': 13, '10': 'rollbacks'},
    {
      '1': 'hardware_test_time',
      '3': 8,
      '4': 1,
      '5': 13,
      '10': 'hardwareTestTime'
    },
    {
      '1': 'hardware_test_warnings',
      '3': 9,
      '4': 1,
      '5': 13,
      '10': 'hardwareTestWarnings'
    },
  ],
};

/// Descriptor for `DeviceLog`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deviceLogDescriptor = $convert.base64Decode(
    'CglEZXZpY2VMb2cSGQoIdXB0aW1lX3MYASABKA1SB3VwdGltZVMSRwoMbGFzdF9yZXN0YXJ0GA'
    'IgASgOMiQubW9vbmJhc2UuY29tbWFuZGVyLnYxLlJlc3RhcnRSZWFzb25SC2xhc3RSZXN0YXJ0'
    'EioKEWxhc3RfcmVzdGFydF90aW1lGAMgASgNUg9sYXN0UmVzdGFydFRpbWUSMAoUcmVzdGFydH'
    'NfYWZ0ZXJfZmF1bHQYBCABKA1SEnJlc3RhcnRzQWZ0ZXJGYXVsdBJKChBsYXN0X2ZhaWxlZF90'
    'ZXN0GAUgASgOMiAubW9vbmJhc2UuY29tbWFuZGVyLnYxLlN0YXJ0VGVzdFIObGFzdEZhaWxlZF'
    'Rlc3QSMQoVbGFzdF9mYWlsZWRfdGVzdF90aW1lGAYgASgNUhJsYXN0RmFpbGVkVGVzdFRpbWUS'
    'HAoJcm9sbGJhY2tzGAcgASgNUglyb2xsYmFja3MSLAoSaGFyZHdhcmVfdGVzdF90aW1lGAggAS'
    'gNUhBoYXJkd2FyZVRlc3RUaW1lEjQKFmhhcmR3YXJlX3Rlc3Rfd2FybmluZ3MYCSABKA1SFGhh'
    'cmR3YXJlVGVzdFdhcm5pbmdz');

@$core.Deprecated('Use pingDescriptor instead')
const Ping$json = {
  '1': 'Ping',
  '2': [
    {'1': 'number', '3': 1, '4': 1, '5': 13, '10': 'number'},
    {'1': 'reply', '3': 2, '4': 1, '5': 8, '10': 'reply'},
  ],
};

/// Descriptor for `Ping`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pingDescriptor = $convert.base64Decode(
    'CgRQaW5nEhYKBm51bWJlchgBIAEoDVIGbnVtYmVyEhQKBXJlcGx5GAIgASgIUgVyZXBseQ==');

@$core.Deprecated('Use commanderMessageDescriptor instead')
const CommanderMessage$json = {
  '1': 'CommanderMessage',
  '2': [
    {
      '1': 'hello',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.Hello',
      '9': 0,
      '10': 'hello'
    },
    {
      '1': 'hello_ack',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.HelloAck',
      '9': 0,
      '10': 'helloAck'
    },
    {
      '1': 'result',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.Result',
      '9': 0,
      '10': 'result'
    },
    {
      '1': 'request',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.Request',
      '9': 0,
      '10': 'request'
    },
    {
      '1': 'ping',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.Ping',
      '9': 0,
      '10': 'ping'
    },
    {
      '1': 'key_event',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.KeyEvent',
      '9': 0,
      '10': 'keyEvent'
    },
    {
      '1': 'encoder_event',
      '3': 11,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.EncoderEvent',
      '9': 0,
      '10': 'encoderEvent'
    },
    {
      '1': 'fader_event',
      '3': 12,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.FaderEvent',
      '9': 0,
      '10': 'faderEvent'
    },
    {
      '1': 'key_page',
      '3': 13,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.KeyPage',
      '9': 0,
      '10': 'keyPage'
    },
    {
      '1': 'state_update',
      '3': 20,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.StateUpdate',
      '9': 0,
      '10': 'stateUpdate'
    },
    {
      '1': 'levels',
      '3': 21,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.Levels',
      '9': 0,
      '10': 'levels'
    },
    {
      '1': 'session_state',
      '3': 22,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.SessionState',
      '9': 0,
      '10': 'sessionState'
    },
    {
      '1': 'inventory',
      '3': 30,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.Inventory',
      '9': 0,
      '10': 'inventory'
    },
    {
      '1': 'module_event',
      '3': 31,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.ModuleEvent',
      '9': 0,
      '10': 'moduleEvent'
    },
    {
      '1': 'identify',
      '3': 32,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.Identify',
      '9': 0,
      '10': 'identify'
    },
    {
      '1': 'versions',
      '3': 33,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.Versions',
      '9': 0,
      '10': 'versions'
    },
    {
      '1': 'profile_list',
      '3': 40,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.ProfileList',
      '9': 0,
      '10': 'profileList'
    },
    {
      '1': 'profile_read',
      '3': 41,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.ProfileRead',
      '9': 0,
      '10': 'profileRead'
    },
    {
      '1': 'profile_delete',
      '3': 42,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.ProfileDelete',
      '9': 0,
      '10': 'profileDelete'
    },
    {
      '1': 'profile_activate',
      '3': 43,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.ProfileActivate',
      '9': 0,
      '10': 'profileActivate'
    },
    {
      '1': 'transfer_begin',
      '3': 50,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.TransferBegin',
      '9': 0,
      '10': 'transferBegin'
    },
    {
      '1': 'transfer_progress',
      '3': 51,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.TransferProgress',
      '9': 0,
      '10': 'transferProgress'
    },
    {
      '1': 'transfer_end',
      '3': 52,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.TransferEnd',
      '9': 0,
      '10': 'transferEnd'
    },
    {
      '1': 'key_file_list',
      '3': 53,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.KeyFileList',
      '9': 0,
      '10': 'keyFileList'
    },
    {
      '1': 'key_file_delete',
      '3': 54,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.KeyFileDelete',
      '9': 0,
      '10': 'keyFileDelete'
    },
    {
      '1': 'firmware_install',
      '3': 60,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.FirmwareInstall',
      '9': 0,
      '10': 'firmwareInstall'
    },
    {
      '1': 'firmware_status',
      '3': 61,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.FirmwareStatus',
      '9': 0,
      '10': 'firmwareStatus'
    },
    {
      '1': 'firmware_offer',
      '3': 62,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.FirmwareOffer',
      '9': 0,
      '10': 'firmwareOffer'
    },
    {
      '1': 'firmware_answer',
      '3': 63,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.FirmwareAnswer',
      '9': 0,
      '10': 'firmwareAnswer'
    },
    {
      '1': 'firmware_go_back',
      '3': 64,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.FirmwareGoBack',
      '9': 0,
      '10': 'firmwareGoBack'
    },
    {
      '1': 'power_status',
      '3': 70,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.PowerStatus',
      '9': 0,
      '10': 'powerStatus'
    },
    {
      '1': 'battery_status',
      '3': 71,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.BatteryStatus',
      '9': 0,
      '10': 'batteryStatus'
    },
    {
      '1': 'settings',
      '3': 80,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.Settings',
      '9': 0,
      '10': 'settings'
    },
    {
      '1': 'fader_calibrate',
      '3': 81,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.FaderCalibrate',
      '9': 0,
      '10': 'faderCalibrate'
    },
    {
      '1': 'factory_reset',
      '3': 82,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.FactoryReset',
      '9': 0,
      '10': 'factoryReset'
    },
    {
      '1': 'wifi_scan',
      '3': 90,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.WifiScan',
      '9': 0,
      '10': 'wifiScan'
    },
    {
      '1': 'wifi_join',
      '3': 91,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.WifiJoin',
      '9': 0,
      '10': 'wifiJoin'
    },
    {
      '1': 'wifi_forget',
      '3': 92,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.WifiForget',
      '9': 0,
      '10': 'wifiForget'
    },
    {
      '1': 'wifi_status',
      '3': 93,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.WifiStatus',
      '9': 0,
      '10': 'wifiStatus'
    },
    {
      '1': 'route_settings',
      '3': 94,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.RouteSettings',
      '9': 0,
      '10': 'routeSettings'
    },
    {
      '1': 'pairing_offer',
      '3': 100,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.PairingOffer',
      '9': 0,
      '10': 'pairingOffer'
    },
    {
      '1': 'pairing_status',
      '3': 101,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.PairingStatus',
      '9': 0,
      '10': 'pairingStatus'
    },
    {
      '1': 'pairing_list',
      '3': 102,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.PairingList',
      '9': 0,
      '10': 'pairingList'
    },
    {
      '1': 'pairing_remove',
      '3': 103,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.PairingRemove',
      '9': 0,
      '10': 'pairingRemove'
    },
    {
      '1': 'diagnostics',
      '3': 110,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.Diagnostics',
      '9': 0,
      '10': 'diagnostics'
    },
    {
      '1': 'device_log',
      '3': 111,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.DeviceLog',
      '9': 0,
      '10': 'deviceLog'
    },
    {
      '1': 'demo_start',
      '3': 120,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.DemoStart',
      '9': 0,
      '10': 'demoStart'
    },
    {
      '1': 'demo_stop',
      '3': 121,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.DemoStop',
      '9': 0,
      '10': 'demoStop'
    },
    {
      '1': 'demo_state',
      '3': 122,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.DemoState',
      '9': 0,
      '10': 'demoState'
    },
    {
      '1': 'tour_state',
      '3': 123,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.TourState',
      '9': 0,
      '10': 'tourState'
    },
    {
      '1': 'project_request',
      '3': 124,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.ProjectRequest',
      '9': 0,
      '10': 'projectRequest'
    },
    {
      '1': 'project_status',
      '3': 125,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.ProjectStatus',
      '9': 0,
      '10': 'projectStatus'
    },
    {
      '1': 'unlock_challenge',
      '3': 126,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.UnlockChallenge',
      '9': 0,
      '10': 'unlockChallenge'
    },
    {
      '1': 'unlock',
      '3': 127,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.Unlock',
      '9': 0,
      '10': 'unlock'
    },
    {
      '1': 'tour_stop',
      '3': 128,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.TourStop',
      '9': 0,
      '10': 'tourStop'
    },
    {
      '1': 'lock_state',
      '3': 129,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.LockState',
      '9': 0,
      '10': 'lockState'
    },
    {
      '1': 'project_offer',
      '3': 130,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.ProjectOffer',
      '9': 0,
      '10': 'projectOffer'
    },
    {
      '1': 'tour_start',
      '3': 131,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.TourStart',
      '9': 0,
      '10': 'tourStart'
    },
    {
      '1': 'lock_change',
      '3': 132,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.LockChange',
      '9': 0,
      '10': 'lockChange'
    },
    {
      '1': 'demo_control',
      '3': 133,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.DemoControl',
      '9': 0,
      '10': 'demoControl'
    },
    {
      '1': 'lock_code_status',
      '3': 134,
      '4': 1,
      '5': 11,
      '6': '.moonbase.commander.v1.LockCodeStatus',
      '9': 0,
      '10': 'lockCodeStatus'
    },
  ],
  '8': [
    {'1': 'body'},
  ],
};

/// Descriptor for `CommanderMessage`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List commanderMessageDescriptor = $convert.base64Decode(
    'ChBDb21tYW5kZXJNZXNzYWdlEjQKBWhlbGxvGAEgASgLMhwubW9vbmJhc2UuY29tbWFuZGVyLn'
    'YxLkhlbGxvSABSBWhlbGxvEj4KCWhlbGxvX2FjaxgCIAEoCzIfLm1vb25iYXNlLmNvbW1hbmRl'
    'ci52MS5IZWxsb0Fja0gAUghoZWxsb0FjaxI3CgZyZXN1bHQYAyABKAsyHS5tb29uYmFzZS5jb2'
    '1tYW5kZXIudjEuUmVzdWx0SABSBnJlc3VsdBI6CgdyZXF1ZXN0GAQgASgLMh4ubW9vbmJhc2Uu'
    'Y29tbWFuZGVyLnYxLlJlcXVlc3RIAFIHcmVxdWVzdBIxCgRwaW5nGAUgASgLMhsubW9vbmJhc2'
    'UuY29tbWFuZGVyLnYxLlBpbmdIAFIEcGluZxI+CglrZXlfZXZlbnQYCiABKAsyHy5tb29uYmFz'
    'ZS5jb21tYW5kZXIudjEuS2V5RXZlbnRIAFIIa2V5RXZlbnQSSgoNZW5jb2Rlcl9ldmVudBgLIA'
    'EoCzIjLm1vb25iYXNlLmNvbW1hbmRlci52MS5FbmNvZGVyRXZlbnRIAFIMZW5jb2RlckV2ZW50'
    'EkQKC2ZhZGVyX2V2ZW50GAwgASgLMiEubW9vbmJhc2UuY29tbWFuZGVyLnYxLkZhZGVyRXZlbn'
    'RIAFIKZmFkZXJFdmVudBI7CghrZXlfcGFnZRgNIAEoCzIeLm1vb25iYXNlLmNvbW1hbmRlci52'
    'MS5LZXlQYWdlSABSB2tleVBhZ2USRwoMc3RhdGVfdXBkYXRlGBQgASgLMiIubW9vbmJhc2UuY2'
    '9tbWFuZGVyLnYxLlN0YXRlVXBkYXRlSABSC3N0YXRlVXBkYXRlEjcKBmxldmVscxgVIAEoCzId'
    'Lm1vb25iYXNlLmNvbW1hbmRlci52MS5MZXZlbHNIAFIGbGV2ZWxzEkoKDXNlc3Npb25fc3RhdG'
    'UYFiABKAsyIy5tb29uYmFzZS5jb21tYW5kZXIudjEuU2Vzc2lvblN0YXRlSABSDHNlc3Npb25T'
    'dGF0ZRJACglpbnZlbnRvcnkYHiABKAsyIC5tb29uYmFzZS5jb21tYW5kZXIudjEuSW52ZW50b3'
    'J5SABSCWludmVudG9yeRJHCgxtb2R1bGVfZXZlbnQYHyABKAsyIi5tb29uYmFzZS5jb21tYW5k'
    'ZXIudjEuTW9kdWxlRXZlbnRIAFILbW9kdWxlRXZlbnQSPQoIaWRlbnRpZnkYICABKAsyHy5tb2'
    '9uYmFzZS5jb21tYW5kZXIudjEuSWRlbnRpZnlIAFIIaWRlbnRpZnkSPQoIdmVyc2lvbnMYISAB'
    'KAsyHy5tb29uYmFzZS5jb21tYW5kZXIudjEuVmVyc2lvbnNIAFIIdmVyc2lvbnMSRwoMcHJvZm'
    'lsZV9saXN0GCggASgLMiIubW9vbmJhc2UuY29tbWFuZGVyLnYxLlByb2ZpbGVMaXN0SABSC3By'
    'b2ZpbGVMaXN0EkcKDHByb2ZpbGVfcmVhZBgpIAEoCzIiLm1vb25iYXNlLmNvbW1hbmRlci52MS'
    '5Qcm9maWxlUmVhZEgAUgtwcm9maWxlUmVhZBJNCg5wcm9maWxlX2RlbGV0ZRgqIAEoCzIkLm1v'
    'b25iYXNlLmNvbW1hbmRlci52MS5Qcm9maWxlRGVsZXRlSABSDXByb2ZpbGVEZWxldGUSUwoQcH'
    'JvZmlsZV9hY3RpdmF0ZRgrIAEoCzImLm1vb25iYXNlLmNvbW1hbmRlci52MS5Qcm9maWxlQWN0'
    'aXZhdGVIAFIPcHJvZmlsZUFjdGl2YXRlEk0KDnRyYW5zZmVyX2JlZ2luGDIgASgLMiQubW9vbm'
    'Jhc2UuY29tbWFuZGVyLnYxLlRyYW5zZmVyQmVnaW5IAFINdHJhbnNmZXJCZWdpbhJWChF0cmFu'
    'c2Zlcl9wcm9ncmVzcxgzIAEoCzInLm1vb25iYXNlLmNvbW1hbmRlci52MS5UcmFuc2ZlclByb2'
    'dyZXNzSABSEHRyYW5zZmVyUHJvZ3Jlc3MSRwoMdHJhbnNmZXJfZW5kGDQgASgLMiIubW9vbmJh'
    'c2UuY29tbWFuZGVyLnYxLlRyYW5zZmVyRW5kSABSC3RyYW5zZmVyRW5kEkgKDWtleV9maWxlX2'
    'xpc3QYNSABKAsyIi5tb29uYmFzZS5jb21tYW5kZXIudjEuS2V5RmlsZUxpc3RIAFILa2V5Rmls'
    'ZUxpc3QSTgoPa2V5X2ZpbGVfZGVsZXRlGDYgASgLMiQubW9vbmJhc2UuY29tbWFuZGVyLnYxLk'
    'tleUZpbGVEZWxldGVIAFINa2V5RmlsZURlbGV0ZRJTChBmaXJtd2FyZV9pbnN0YWxsGDwgASgL'
    'MiYubW9vbmJhc2UuY29tbWFuZGVyLnYxLkZpcm13YXJlSW5zdGFsbEgAUg9maXJtd2FyZUluc3'
    'RhbGwSUAoPZmlybXdhcmVfc3RhdHVzGD0gASgLMiUubW9vbmJhc2UuY29tbWFuZGVyLnYxLkZp'
    'cm13YXJlU3RhdHVzSABSDmZpcm13YXJlU3RhdHVzEk0KDmZpcm13YXJlX29mZmVyGD4gASgLMi'
    'QubW9vbmJhc2UuY29tbWFuZGVyLnYxLkZpcm13YXJlT2ZmZXJIAFINZmlybXdhcmVPZmZlchJQ'
    'Cg9maXJtd2FyZV9hbnN3ZXIYPyABKAsyJS5tb29uYmFzZS5jb21tYW5kZXIudjEuRmlybXdhcm'
    'VBbnN3ZXJIAFIOZmlybXdhcmVBbnN3ZXISUQoQZmlybXdhcmVfZ29fYmFjaxhAIAEoCzIlLm1v'
    'b25iYXNlLmNvbW1hbmRlci52MS5GaXJtd2FyZUdvQmFja0gAUg5maXJtd2FyZUdvQmFjaxJHCg'
    'xwb3dlcl9zdGF0dXMYRiABKAsyIi5tb29uYmFzZS5jb21tYW5kZXIudjEuUG93ZXJTdGF0dXNI'
    'AFILcG93ZXJTdGF0dXMSTQoOYmF0dGVyeV9zdGF0dXMYRyABKAsyJC5tb29uYmFzZS5jb21tYW'
    '5kZXIudjEuQmF0dGVyeVN0YXR1c0gAUg1iYXR0ZXJ5U3RhdHVzEj0KCHNldHRpbmdzGFAgASgL'
    'Mh8ubW9vbmJhc2UuY29tbWFuZGVyLnYxLlNldHRpbmdzSABSCHNldHRpbmdzElAKD2ZhZGVyX2'
    'NhbGlicmF0ZRhRIAEoCzIlLm1vb25iYXNlLmNvbW1hbmRlci52MS5GYWRlckNhbGlicmF0ZUgA'
    'Ug5mYWRlckNhbGlicmF0ZRJKCg1mYWN0b3J5X3Jlc2V0GFIgASgLMiMubW9vbmJhc2UuY29tbW'
    'FuZGVyLnYxLkZhY3RvcnlSZXNldEgAUgxmYWN0b3J5UmVzZXQSPgoJd2lmaV9zY2FuGFogASgL'
    'Mh8ubW9vbmJhc2UuY29tbWFuZGVyLnYxLldpZmlTY2FuSABSCHdpZmlTY2FuEj4KCXdpZmlfam'
    '9pbhhbIAEoCzIfLm1vb25iYXNlLmNvbW1hbmRlci52MS5XaWZpSm9pbkgAUgh3aWZpSm9pbhJE'
    'Cgt3aWZpX2ZvcmdldBhcIAEoCzIhLm1vb25iYXNlLmNvbW1hbmRlci52MS5XaWZpRm9yZ2V0SA'
    'BSCndpZmlGb3JnZXQSRAoLd2lmaV9zdGF0dXMYXSABKAsyIS5tb29uYmFzZS5jb21tYW5kZXIu'
    'djEuV2lmaVN0YXR1c0gAUgp3aWZpU3RhdHVzEk0KDnJvdXRlX3NldHRpbmdzGF4gASgLMiQubW'
    '9vbmJhc2UuY29tbWFuZGVyLnYxLlJvdXRlU2V0dGluZ3NIAFINcm91dGVTZXR0aW5ncxJKCg1w'
    'YWlyaW5nX29mZmVyGGQgASgLMiMubW9vbmJhc2UuY29tbWFuZGVyLnYxLlBhaXJpbmdPZmZlck'
    'gAUgxwYWlyaW5nT2ZmZXISTQoOcGFpcmluZ19zdGF0dXMYZSABKAsyJC5tb29uYmFzZS5jb21t'
    'YW5kZXIudjEuUGFpcmluZ1N0YXR1c0gAUg1wYWlyaW5nU3RhdHVzEkcKDHBhaXJpbmdfbGlzdB'
    'hmIAEoCzIiLm1vb25iYXNlLmNvbW1hbmRlci52MS5QYWlyaW5nTGlzdEgAUgtwYWlyaW5nTGlz'
    'dBJNCg5wYWlyaW5nX3JlbW92ZRhnIAEoCzIkLm1vb25iYXNlLmNvbW1hbmRlci52MS5QYWlyaW'
    '5nUmVtb3ZlSABSDXBhaXJpbmdSZW1vdmUSRgoLZGlhZ25vc3RpY3MYbiABKAsyIi5tb29uYmFz'
    'ZS5jb21tYW5kZXIudjEuRGlhZ25vc3RpY3NIAFILZGlhZ25vc3RpY3MSQQoKZGV2aWNlX2xvZx'
    'hvIAEoCzIgLm1vb25iYXNlLmNvbW1hbmRlci52MS5EZXZpY2VMb2dIAFIJZGV2aWNlTG9nEkEK'
    'CmRlbW9fc3RhcnQYeCABKAsyIC5tb29uYmFzZS5jb21tYW5kZXIudjEuRGVtb1N0YXJ0SABSCW'
    'RlbW9TdGFydBI+CglkZW1vX3N0b3AYeSABKAsyHy5tb29uYmFzZS5jb21tYW5kZXIudjEuRGVt'
    'b1N0b3BIAFIIZGVtb1N0b3ASQQoKZGVtb19zdGF0ZRh6IAEoCzIgLm1vb25iYXNlLmNvbW1hbm'
    'Rlci52MS5EZW1vU3RhdGVIAFIJZGVtb1N0YXRlEkEKCnRvdXJfc3RhdGUYeyABKAsyIC5tb29u'
    'YmFzZS5jb21tYW5kZXIudjEuVG91clN0YXRlSABSCXRvdXJTdGF0ZRJQCg9wcm9qZWN0X3JlcX'
    'Vlc3QYfCABKAsyJS5tb29uYmFzZS5jb21tYW5kZXIudjEuUHJvamVjdFJlcXVlc3RIAFIOcHJv'
    'amVjdFJlcXVlc3QSTQoOcHJvamVjdF9zdGF0dXMYfSABKAsyJC5tb29uYmFzZS5jb21tYW5kZX'
    'IudjEuUHJvamVjdFN0YXR1c0gAUg1wcm9qZWN0U3RhdHVzElMKEHVubG9ja19jaGFsbGVuZ2UY'
    'fiABKAsyJi5tb29uYmFzZS5jb21tYW5kZXIudjEuVW5sb2NrQ2hhbGxlbmdlSABSD3VubG9ja0'
    'NoYWxsZW5nZRI3CgZ1bmxvY2sYfyABKAsyHS5tb29uYmFzZS5jb21tYW5kZXIudjEuVW5sb2Nr'
    'SABSBnVubG9jaxI/Cgl0b3VyX3N0b3AYgAEgASgLMh8ubW9vbmJhc2UuY29tbWFuZGVyLnYxLl'
    'RvdXJTdG9wSABSCHRvdXJTdG9wEkIKCmxvY2tfc3RhdGUYgQEgASgLMiAubW9vbmJhc2UuY29t'
    'bWFuZGVyLnYxLkxvY2tTdGF0ZUgAUglsb2NrU3RhdGUSSwoNcHJvamVjdF9vZmZlchiCASABKA'
    'syIy5tb29uYmFzZS5jb21tYW5kZXIudjEuUHJvamVjdE9mZmVySABSDHByb2plY3RPZmZlchJC'
    'Cgp0b3VyX3N0YXJ0GIMBIAEoCzIgLm1vb25iYXNlLmNvbW1hbmRlci52MS5Ub3VyU3RhcnRIAF'
    'IJdG91clN0YXJ0EkUKC2xvY2tfY2hhbmdlGIQBIAEoCzIhLm1vb25iYXNlLmNvbW1hbmRlci52'
    'MS5Mb2NrQ2hhbmdlSABSCmxvY2tDaGFuZ2USSAoMZGVtb19jb250cm9sGIUBIAEoCzIiLm1vb2'
    '5iYXNlLmNvbW1hbmRlci52MS5EZW1vQ29udHJvbEgAUgtkZW1vQ29udHJvbBJSChBsb2NrX2Nv'
    'ZGVfc3RhdHVzGIYBIAEoCzIlLm1vb25iYXNlLmNvbW1hbmRlci52MS5Mb2NrQ29kZVN0YXR1c0'
    'gAUg5sb2NrQ29kZVN0YXR1c0IGCgRib2R5');
