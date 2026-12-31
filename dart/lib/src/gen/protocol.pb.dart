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

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import 'protocol.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'protocol.pbenum.dart';

/// One physical control. The UID belongs to the module, not to its place in the row.
class ControlRef extends $pb.GeneratedMessage {
  factory ControlRef({
    $core.List<$core.int>? moduleUid,
    ControlKind? kind,
    $core.int? index,
  }) {
    final result = ControlRef._();
    if (moduleUid != null) result.moduleUid = moduleUid;
    if (kind != null) result.kind = kind;
    if (index != null) result.index = index;
    return result;
  }

  ControlRef._();

  factory ControlRef.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ControlRef()..mergeFromBuffer(data, registry);
  factory ControlRef.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ControlRef()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ControlRef',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: ControlRef.$_createMessage)
    ..a<$core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'moduleUid', $pb.PbFieldType.OY)
    ..aE<ControlKind>(2, _omitFieldNames ? '' : 'kind',
        enumValues: ControlKind.values)
    ..aI(3, _omitFieldNames ? '' : 'index', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ControlRef clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ControlRef copyWith(void Function(ControlRef) updates) =>
      super.copyWith((message) => updates(message as ControlRef)) as ControlRef;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ControlRef() / ControlRef.new instead')
  static ControlRef create() => ControlRef._();
  static $pb.GeneratedMessage $_createMessage() => ControlRef._();
  @$core.override
  ControlRef createEmptyInstance() => ControlRef._();
  @$core.pragma('dart2js:noInline')
  static ControlRef getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ControlRef>(ControlRef.$_createMessage);
  static ControlRef? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get moduleUid => $_getN(0);
  @$pb.TagNumber(1)
  set moduleUid($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasModuleUid() => $_has(0);
  @$pb.TagNumber(1)
  void clearModuleUid() => $_clearField(1);

  @$pb.TagNumber(2)
  ControlKind get kind => $_getN(1);
  @$pb.TagNumber(2)
  set kind(ControlKind value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasKind() => $_has(1);
  @$pb.TagNumber(2)
  void clearKind() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get index => $_getIZ(2);
  @$pb.TagNumber(3)
  set index($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasIndex() => $_has(2);
  @$pb.TagNumber(3)
  void clearIndex() => $_clearField(3);
}

class Module extends $pb.GeneratedMessage {
  factory Module({
    $core.List<$core.int>? uid,
    ModuleType? type,
    ModuleState? state,
    Edge? edge,
    $core.int? position,
    $core.List<$core.int>? bayUid,
    $core.int? baySlot,
    $core.int? fwVersion,
    $core.int? hwRevision,
    $core.int? keyCount,
    $core.int? encoderCount,
    $core.int? faderCount,
  }) {
    final result = Module._();
    if (uid != null) result.uid = uid;
    if (type != null) result.type = type;
    if (state != null) result.state = state;
    if (edge != null) result.edge = edge;
    if (position != null) result.position = position;
    if (bayUid != null) result.bayUid = bayUid;
    if (baySlot != null) result.baySlot = baySlot;
    if (fwVersion != null) result.fwVersion = fwVersion;
    if (hwRevision != null) result.hwRevision = hwRevision;
    if (keyCount != null) result.keyCount = keyCount;
    if (encoderCount != null) result.encoderCount = encoderCount;
    if (faderCount != null) result.faderCount = faderCount;
    return result;
  }

  Module._();

  factory Module.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Module()..mergeFromBuffer(data, registry);
  factory Module.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Module()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Module',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: Module.$_createMessage)
    ..a<$core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'uid', $pb.PbFieldType.OY)
    ..aE<ModuleType>(2, _omitFieldNames ? '' : 'type',
        enumValues: ModuleType.values)
    ..aE<ModuleState>(3, _omitFieldNames ? '' : 'state',
        enumValues: ModuleState.values)
    ..aE<Edge>(4, _omitFieldNames ? '' : 'edge', enumValues: Edge.values)
    ..aI(5, _omitFieldNames ? '' : 'position', fieldType: $pb.PbFieldType.OU3)
    ..a<$core.List<$core.int>>(
        6, _omitFieldNames ? '' : 'bayUid', $pb.PbFieldType.OY)
    ..aI(7, _omitFieldNames ? '' : 'baySlot', fieldType: $pb.PbFieldType.OU3)
    ..aI(8, _omitFieldNames ? '' : 'fwVersion', fieldType: $pb.PbFieldType.OU3)
    ..aI(9, _omitFieldNames ? '' : 'hwRevision', fieldType: $pb.PbFieldType.OU3)
    ..aI(10, _omitFieldNames ? '' : 'keyCount', fieldType: $pb.PbFieldType.OU3)
    ..aI(11, _omitFieldNames ? '' : 'encoderCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(12, _omitFieldNames ? '' : 'faderCount',
        fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Module clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Module copyWith(void Function(Module) updates) =>
      super.copyWith((message) => updates(message as Module)) as Module;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Module() / Module.new instead')
  static Module create() => Module._();
  static $pb.GeneratedMessage $_createMessage() => Module._();
  @$core.override
  Module createEmptyInstance() => Module._();
  @$core.pragma('dart2js:noInline')
  static Module getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Module>(Module.$_createMessage);
  static Module? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get uid => $_getN(0);
  @$pb.TagNumber(1)
  set uid($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUid() => $_has(0);
  @$pb.TagNumber(1)
  void clearUid() => $_clearField(1);

  @$pb.TagNumber(2)
  ModuleType get type => $_getN(1);
  @$pb.TagNumber(2)
  set type(ModuleType value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasType() => $_has(1);
  @$pb.TagNumber(2)
  void clearType() => $_clearField(2);

  @$pb.TagNumber(3)
  ModuleState get state => $_getN(2);
  @$pb.TagNumber(3)
  set state(ModuleState value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasState() => $_has(2);
  @$pb.TagNumber(3)
  void clearState() => $_clearField(3);

  @$pb.TagNumber(4)
  Edge get edge => $_getN(3);
  @$pb.TagNumber(4)
  set edge(Edge value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasEdge() => $_has(3);
  @$pb.TagNumber(4)
  void clearEdge() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get position => $_getIZ(4);
  @$pb.TagNumber(5)
  set position($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasPosition() => $_has(4);
  @$pb.TagNumber(5)
  void clearPosition() => $_clearField(5);

  /// Set for a module that sits in a bay: the UID of the bay and its slot.
  @$pb.TagNumber(6)
  $core.List<$core.int> get bayUid => $_getN(5);
  @$pb.TagNumber(6)
  set bayUid($core.List<$core.int> value) => $_setBytes(5, value);
  @$pb.TagNumber(6)
  $core.bool hasBayUid() => $_has(5);
  @$pb.TagNumber(6)
  void clearBayUid() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.int get baySlot => $_getIZ(6);
  @$pb.TagNumber(7)
  set baySlot($core.int value) => $_setUnsignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasBaySlot() => $_has(6);
  @$pb.TagNumber(7)
  void clearBaySlot() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.int get fwVersion => $_getIZ(7);
  @$pb.TagNumber(8)
  set fwVersion($core.int value) => $_setUnsignedInt32(7, value);
  @$pb.TagNumber(8)
  $core.bool hasFwVersion() => $_has(7);
  @$pb.TagNumber(8)
  void clearFwVersion() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.int get hwRevision => $_getIZ(8);
  @$pb.TagNumber(9)
  set hwRevision($core.int value) => $_setUnsignedInt32(8, value);
  @$pb.TagNumber(9)
  $core.bool hasHwRevision() => $_has(8);
  @$pb.TagNumber(9)
  void clearHwRevision() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.int get keyCount => $_getIZ(9);
  @$pb.TagNumber(10)
  set keyCount($core.int value) => $_setUnsignedInt32(9, value);
  @$pb.TagNumber(10)
  $core.bool hasKeyCount() => $_has(9);
  @$pb.TagNumber(10)
  void clearKeyCount() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.int get encoderCount => $_getIZ(10);
  @$pb.TagNumber(11)
  set encoderCount($core.int value) => $_setUnsignedInt32(10, value);
  @$pb.TagNumber(11)
  $core.bool hasEncoderCount() => $_has(10);
  @$pb.TagNumber(11)
  void clearEncoderCount() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.int get faderCount => $_getIZ(11);
  @$pb.TagNumber(12)
  set faderCount($core.int value) => $_setUnsignedInt32(11, value);
  @$pb.TagNumber(12)
  $core.bool hasFaderCount() => $_has(11);
  @$pb.TagNumber(12)
  void clearFaderCount() => $_clearField(12);
}

class Inventory extends $pb.GeneratedMessage {
  factory Inventory({
    $core.Iterable<Module>? modules,
    $core.bool? chainBroken,
  }) {
    final result = Inventory._();
    if (modules != null) result.modules.addAll(modules);
    if (chainBroken != null) result.chainBroken = chainBroken;
    return result;
  }

  Inventory._();

  factory Inventory.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Inventory()..mergeFromBuffer(data, registry);
  factory Inventory.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Inventory()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Inventory',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: Inventory.$_createMessage)
    ..pPM<Module>(1, _omitFieldNames ? '' : 'modules',
        subBuilder: Module.$_createMessage)
    ..aOB(2, _omitFieldNames ? '' : 'chainBroken')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Inventory clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Inventory copyWith(void Function(Inventory) updates) =>
      super.copyWith((message) => updates(message as Inventory)) as Inventory;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Inventory() / Inventory.new instead')
  static Inventory create() => Inventory._();
  static $pb.GeneratedMessage $_createMessage() => Inventory._();
  @$core.override
  Inventory createEmptyInstance() => Inventory._();
  @$core.pragma('dart2js:noInline')
  static Inventory getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Inventory>(Inventory.$_createMessage);
  static Inventory? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<Module> get modules => $_getList(0);

  @$pb.TagNumber(2)
  $core.bool get chainBroken => $_getBF(1);
  @$pb.TagNumber(2)
  set chainBroken($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasChainBroken() => $_has(1);
  @$pb.TagNumber(2)
  void clearChainBroken() => $_clearField(2);
}

/// A module was attached, detached, changed its state or failed.
class ModuleEvent extends $pb.GeneratedMessage {
  factory ModuleEvent({
    Module? module,
    ModuleFault? fault,
  }) {
    final result = ModuleEvent._();
    if (module != null) result.module = module;
    if (fault != null) result.fault = fault;
    return result;
  }

  ModuleEvent._();

  factory ModuleEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ModuleEvent()..mergeFromBuffer(data, registry);
  factory ModuleEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ModuleEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ModuleEvent',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: ModuleEvent.$_createMessage)
    ..aOM<Module>(1, _omitFieldNames ? '' : 'module',
        subBuilder: Module.$_createMessage)
    ..aE<ModuleFault>(2, _omitFieldNames ? '' : 'fault',
        enumValues: ModuleFault.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ModuleEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ModuleEvent copyWith(void Function(ModuleEvent) updates) =>
      super.copyWith((message) => updates(message as ModuleEvent))
          as ModuleEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ModuleEvent() / ModuleEvent.new instead')
  static ModuleEvent create() => ModuleEvent._();
  static $pb.GeneratedMessage $_createMessage() => ModuleEvent._();
  @$core.override
  ModuleEvent createEmptyInstance() => ModuleEvent._();
  @$core.pragma('dart2js:noInline')
  static ModuleEvent getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ModuleEvent>(
          ModuleEvent.$_createMessage);
  static ModuleEvent? _defaultInstance;

  @$pb.TagNumber(1)
  Module get module => $_getN(0);
  @$pb.TagNumber(1)
  set module(Module value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasModule() => $_has(0);
  @$pb.TagNumber(1)
  void clearModule() => $_clearField(1);
  @$pb.TagNumber(1)
  Module ensureModule() => $_ensure(0);

  @$pb.TagNumber(2)
  ModuleFault get fault => $_getN(1);
  @$pb.TagNumber(2)
  set fault(ModuleFault value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasFault() => $_has(1);
  @$pb.TagNumber(2)
  void clearFault() => $_clearField(2);
}

/// Blink the module so that a person can find it.
class Identify extends $pb.GeneratedMessage {
  factory Identify({
    $core.List<$core.int>? moduleUid,
    $core.int? durationMs,
  }) {
    final result = Identify._();
    if (moduleUid != null) result.moduleUid = moduleUid;
    if (durationMs != null) result.durationMs = durationMs;
    return result;
  }

  Identify._();

  factory Identify.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Identify()..mergeFromBuffer(data, registry);
  factory Identify.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Identify()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Identify',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: Identify.$_createMessage)
    ..a<$core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'moduleUid', $pb.PbFieldType.OY)
    ..aI(2, _omitFieldNames ? '' : 'durationMs', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Identify clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Identify copyWith(void Function(Identify) updates) =>
      super.copyWith((message) => updates(message as Identify)) as Identify;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Identify() / Identify.new instead')
  static Identify create() => Identify._();
  static $pb.GeneratedMessage $_createMessage() => Identify._();
  @$core.override
  Identify createEmptyInstance() => Identify._();
  @$core.pragma('dart2js:noInline')
  static Identify getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Identify>(Identify.$_createMessage);
  static Identify? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get moduleUid => $_getN(0);
  @$pb.TagNumber(1)
  set moduleUid($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasModuleUid() => $_has(0);
  @$pb.TagNumber(1)
  void clearModuleUid() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get durationMs => $_getIZ(1);
  @$pb.TagNumber(2)
  set durationMs($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDurationMs() => $_has(1);
  @$pb.TagNumber(2)
  void clearDurationMs() => $_clearField(2);
}

/// What runs in one module. Versions as in Hello.fw_version, 0 = unknown or none.
class ModuleVersion extends $pb.GeneratedMessage {
  factory ModuleVersion({
    $core.List<$core.int>? moduleUid,
    $core.int? fwVersion,
    $core.int? buildCommit,
    $core.int? buildTime,
    $core.bool? buildModified,
    $core.int? previousFwVersion,
    $core.int? runningCopy,
    $core.int? oldestAllowed,
    $core.int? neededFwVersion,
    $core.int? faderFwVersion,
    $core.int? faderProtocol,
    $core.int? radioFwVersion,
  }) {
    final result = ModuleVersion._();
    if (moduleUid != null) result.moduleUid = moduleUid;
    if (fwVersion != null) result.fwVersion = fwVersion;
    if (buildCommit != null) result.buildCommit = buildCommit;
    if (buildTime != null) result.buildTime = buildTime;
    if (buildModified != null) result.buildModified = buildModified;
    if (previousFwVersion != null) result.previousFwVersion = previousFwVersion;
    if (runningCopy != null) result.runningCopy = runningCopy;
    if (oldestAllowed != null) result.oldestAllowed = oldestAllowed;
    if (neededFwVersion != null) result.neededFwVersion = neededFwVersion;
    if (faderFwVersion != null) result.faderFwVersion = faderFwVersion;
    if (faderProtocol != null) result.faderProtocol = faderProtocol;
    if (radioFwVersion != null) result.radioFwVersion = radioFwVersion;
    return result;
  }

  ModuleVersion._();

  factory ModuleVersion.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ModuleVersion()..mergeFromBuffer(data, registry);
  factory ModuleVersion.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ModuleVersion()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ModuleVersion',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: ModuleVersion.$_createMessage)
    ..a<$core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'moduleUid', $pb.PbFieldType.OY)
    ..aI(2, _omitFieldNames ? '' : 'fwVersion', fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'buildCommit',
        fieldType: $pb.PbFieldType.OF3)
    ..aI(4, _omitFieldNames ? '' : 'buildTime', fieldType: $pb.PbFieldType.OU3)
    ..aOB(5, _omitFieldNames ? '' : 'buildModified')
    ..aI(6, _omitFieldNames ? '' : 'previousFwVersion',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(7, _omitFieldNames ? '' : 'runningCopy',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(8, _omitFieldNames ? '' : 'oldestAllowed',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(9, _omitFieldNames ? '' : 'neededFwVersion',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(10, _omitFieldNames ? '' : 'faderFwVersion',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(11, _omitFieldNames ? '' : 'faderProtocol',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(12, _omitFieldNames ? '' : 'radioFwVersion',
        fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ModuleVersion clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ModuleVersion copyWith(void Function(ModuleVersion) updates) =>
      super.copyWith((message) => updates(message as ModuleVersion))
          as ModuleVersion;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ModuleVersion() / ModuleVersion.new instead')
  static ModuleVersion create() => ModuleVersion._();
  static $pb.GeneratedMessage $_createMessage() => ModuleVersion._();
  @$core.override
  ModuleVersion createEmptyInstance() => ModuleVersion._();
  @$core.pragma('dart2js:noInline')
  static ModuleVersion getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ModuleVersion>(
          ModuleVersion.$_createMessage);
  static ModuleVersion? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get moduleUid => $_getN(0);
  @$pb.TagNumber(1)
  set moduleUid($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasModuleUid() => $_has(0);
  @$pb.TagNumber(1)
  void clearModuleUid() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get fwVersion => $_getIZ(1);
  @$pb.TagNumber(2)
  set fwVersion($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFwVersion() => $_has(1);
  @$pb.TagNumber(2)
  void clearFwVersion() => $_clearField(2);

  /// The commit of the build: its first 8 hexadecimal digits as a number, and its time (Unix, seconds).
  @$pb.TagNumber(3)
  $core.int get buildCommit => $_getIZ(2);
  @$pb.TagNumber(3)
  set buildCommit($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasBuildCommit() => $_has(2);
  @$pb.TagNumber(3)
  void clearBuildCommit() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get buildTime => $_getIZ(3);
  @$pb.TagNumber(4)
  set buildTime($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasBuildTime() => $_has(3);
  @$pb.TagNumber(4)
  void clearBuildTime() => $_clearField(4);

  /// Built from files that differ from the commit.
  @$pb.TagNumber(5)
  $core.bool get buildModified => $_getBF(4);
  @$pb.TagNumber(5)
  set buildModified($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasBuildModified() => $_has(4);
  @$pb.TagNumber(5)
  void clearBuildModified() => $_clearField(5);

  /// The program in the other copy, if it is whole and signed.
  @$pb.TagNumber(6)
  $core.int get previousFwVersion => $_getIZ(5);
  @$pb.TagNumber(6)
  set previousFwVersion($core.int value) => $_setUnsignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasPreviousFwVersion() => $_has(5);
  @$pb.TagNumber(6)
  void clearPreviousFwVersion() => $_clearField(6);

  /// Number of the copy that runs, from 0. For a service report, not for a user.
  @$pb.TagNumber(7)
  $core.int get runningCopy => $_getIZ(6);
  @$pb.TagNumber(7)
  set runningCopy($core.int value) => $_setUnsignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasRunningCopy() => $_has(6);
  @$pb.TagNumber(7)
  void clearRunningCopy() => $_clearField(7);

  /// Nothing older than this can be installed any more.
  @$pb.TagNumber(8)
  $core.int get oldestAllowed => $_getIZ(7);
  @$pb.TagNumber(8)
  set oldestAllowed($core.int value) => $_setUnsignedInt32(7, value);
  @$pb.TagNumber(8)
  $core.bool hasOldestAllowed() => $_has(7);
  @$pb.TagNumber(8)
  void clearOldestAllowed() => $_clearField(8);

  /// The core works with this version of the module or a newer one. An older one is due for an update.
  @$pb.TagNumber(9)
  $core.int get neededFwVersion => $_getIZ(8);
  @$pb.TagNumber(9)
  set neededFwVersion($core.int value) => $_setUnsignedInt32(8, value);
  @$pb.TagNumber(9)
  $core.bool hasNeededFwVersion() => $_has(8);
  @$pb.TagNumber(9)
  void clearNeededFwVersion() => $_clearField(9);

  /// Strips: the FaderBuddy behind the module. The protocol is (major << 8) | minor.
  @$pb.TagNumber(10)
  $core.int get faderFwVersion => $_getIZ(9);
  @$pb.TagNumber(10)
  set faderFwVersion($core.int value) => $_setUnsignedInt32(9, value);
  @$pb.TagNumber(10)
  $core.bool hasFaderFwVersion() => $_has(9);
  @$pb.TagNumber(10)
  void clearFaderFwVersion() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.int get faderProtocol => $_getIZ(10);
  @$pb.TagNumber(11)
  set faderProtocol($core.int value) => $_setUnsignedInt32(10, value);
  @$pb.TagNumber(11)
  $core.bool hasFaderProtocol() => $_has(10);
  @$pb.TagNumber(11)
  void clearFaderProtocol() => $_clearField(11);

  /// Core: its ESP32-C6.
  @$pb.TagNumber(12)
  $core.int get radioFwVersion => $_getIZ(11);
  @$pb.TagNumber(12)
  set radioFwVersion($core.int value) => $_setUnsignedInt32(11, value);
  @$pb.TagNumber(12)
  $core.bool hasRadioFwVersion() => $_has(11);
  @$pb.TagNumber(12)
  void clearRadioFwVersion() => $_clearField(12);
}

class Versions extends $pb.GeneratedMessage {
  factory Versions({
    $core.Iterable<ModuleVersion>? modules,
  }) {
    final result = Versions._();
    if (modules != null) result.modules.addAll(modules);
    return result;
  }

  Versions._();

  factory Versions.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Versions()..mergeFromBuffer(data, registry);
  factory Versions.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Versions()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Versions',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: Versions.$_createMessage)
    ..pPM<ModuleVersion>(1, _omitFieldNames ? '' : 'modules',
        subBuilder: ModuleVersion.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Versions clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Versions copyWith(void Function(Versions) updates) =>
      super.copyWith((message) => updates(message as Versions)) as Versions;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Versions() / Versions.new instead')
  static Versions create() => Versions._();
  static $pb.GeneratedMessage $_createMessage() => Versions._();
  @$core.override
  Versions createEmptyInstance() => Versions._();
  @$core.pragma('dart2js:noInline')
  static Versions getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Versions>(Versions.$_createMessage);
  static Versions? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<ModuleVersion> get modules => $_getList(0);
}

class Hello extends $pb.GeneratedMessage {
  factory Hello({
    Role? role,
    $core.List<$core.int>? deviceUid,
    $core.String? name,
    $core.int? fwVersion,
    LinkMode? linkMode,
    $core.int? protocolVersion,
    $core.Iterable<Feature>? features,
  }) {
    final result = Hello._();
    if (role != null) result.role = role;
    if (deviceUid != null) result.deviceUid = deviceUid;
    if (name != null) result.name = name;
    if (fwVersion != null) result.fwVersion = fwVersion;
    if (linkMode != null) result.linkMode = linkMode;
    if (protocolVersion != null) result.protocolVersion = protocolVersion;
    if (features != null) result.features.addAll(features);
    return result;
  }

  Hello._();

  factory Hello.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Hello()..mergeFromBuffer(data, registry);
  factory Hello.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Hello()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Hello',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: Hello.$_createMessage)
    ..aE<Role>(1, _omitFieldNames ? '' : 'role', enumValues: Role.values)
    ..a<$core.List<$core.int>>(
        2, _omitFieldNames ? '' : 'deviceUid', $pb.PbFieldType.OY)
    ..aOS(3, _omitFieldNames ? '' : 'name')
    ..aI(4, _omitFieldNames ? '' : 'fwVersion', fieldType: $pb.PbFieldType.OU3)
    ..aE<LinkMode>(5, _omitFieldNames ? '' : 'linkMode',
        enumValues: LinkMode.values)
    ..aI(6, _omitFieldNames ? '' : 'protocolVersion',
        fieldType: $pb.PbFieldType.OU3)
    ..pc<Feature>(7, _omitFieldNames ? '' : 'features', $pb.PbFieldType.KE,
        valueOf: Feature.valueOf,
        enumValues: Feature.values,
        defaultEnumValue: Feature.FEATURE_UNSPECIFIED)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Hello clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Hello copyWith(void Function(Hello) updates) =>
      super.copyWith((message) => updates(message as Hello)) as Hello;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Hello() / Hello.new instead')
  static Hello create() => Hello._();
  static $pb.GeneratedMessage $_createMessage() => Hello._();
  @$core.override
  Hello createEmptyInstance() => Hello._();
  @$core.pragma('dart2js:noInline')
  static Hello getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Hello>(Hello.$_createMessage);
  static Hello? _defaultInstance;

  @$pb.TagNumber(1)
  Role get role => $_getN(0);
  @$pb.TagNumber(1)
  set role(Role value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasRole() => $_has(0);
  @$pb.TagNumber(1)
  void clearRole() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.List<$core.int> get deviceUid => $_getN(1);
  @$pb.TagNumber(2)
  set deviceUid($core.List<$core.int> value) => $_setBytes(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDeviceUid() => $_has(1);
  @$pb.TagNumber(2)
  void clearDeviceUid() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get name => $_getSZ(2);
  @$pb.TagNumber(3)
  set name($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasName() => $_has(2);
  @$pb.TagNumber(3)
  void clearName() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get fwVersion => $_getIZ(3);
  @$pb.TagNumber(4)
  set fwVersion($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasFwVersion() => $_has(3);
  @$pb.TagNumber(4)
  void clearFwVersion() => $_clearField(4);

  @$pb.TagNumber(5)
  LinkMode get linkMode => $_getN(4);
  @$pb.TagNumber(5)
  set linkMode(LinkMode value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasLinkMode() => $_has(4);
  @$pb.TagNumber(5)
  void clearLinkMode() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get protocolVersion => $_getIZ(5);
  @$pb.TagNumber(6)
  set protocolVersion($core.int value) => $_setUnsignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasProtocolVersion() => $_has(5);
  @$pb.TagNumber(6)
  void clearProtocolVersion() => $_clearField(6);

  @$pb.TagNumber(7)
  $pb.PbList<Feature> get features => $_getList(6);
}

class HelloAck extends $pb.GeneratedMessage {
  factory HelloAck({
    $core.int? protocolVersion,
    $core.bool? accepted,
    $fixnum.Int64? unixTimeMs,
  }) {
    final result = HelloAck._();
    if (protocolVersion != null) result.protocolVersion = protocolVersion;
    if (accepted != null) result.accepted = accepted;
    if (unixTimeMs != null) result.unixTimeMs = unixTimeMs;
    return result;
  }

  HelloAck._();

  factory HelloAck.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HelloAck()..mergeFromBuffer(data, registry);
  factory HelloAck.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HelloAck()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'HelloAck',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: HelloAck.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'protocolVersion',
        fieldType: $pb.PbFieldType.OU3)
    ..aOB(2, _omitFieldNames ? '' : 'accepted')
    ..a<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'unixTimeMs', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HelloAck clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HelloAck copyWith(void Function(HelloAck) updates) =>
      super.copyWith((message) => updates(message as HelloAck)) as HelloAck;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use HelloAck() / HelloAck.new instead')
  static HelloAck create() => HelloAck._();
  static $pb.GeneratedMessage $_createMessage() => HelloAck._();
  @$core.override
  HelloAck createEmptyInstance() => HelloAck._();
  @$core.pragma('dart2js:noInline')
  static HelloAck getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<HelloAck>(HelloAck.$_createMessage);
  static HelloAck? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get protocolVersion => $_getIZ(0);
  @$pb.TagNumber(1)
  set protocolVersion($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProtocolVersion() => $_has(0);
  @$pb.TagNumber(1)
  void clearProtocolVersion() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get accepted => $_getBF(1);
  @$pb.TagNumber(2)
  set accepted($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAccepted() => $_has(1);
  @$pb.TagNumber(2)
  void clearAccepted() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get unixTimeMs => $_getI64(2);
  @$pb.TagNumber(3)
  set unixTimeMs($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasUnixTimeMs() => $_has(2);
  @$pb.TagNumber(3)
  void clearUnixTimeMs() => $_clearField(3);
}

/// Answer to the frame with this envelope seq.
class Result extends $pb.GeneratedMessage {
  factory Result({
    $core.int? requestSeq,
    ResultCode? code,
    $core.int? detail,
  }) {
    final result = Result._();
    if (requestSeq != null) result.requestSeq = requestSeq;
    if (code != null) result.code = code;
    if (detail != null) result.detail = detail;
    return result;
  }

  Result._();

  factory Result.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Result()..mergeFromBuffer(data, registry);
  factory Result.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Result()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Result',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: Result.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'requestSeq', fieldType: $pb.PbFieldType.OU3)
    ..aE<ResultCode>(2, _omitFieldNames ? '' : 'code',
        enumValues: ResultCode.values)
    ..aI(3, _omitFieldNames ? '' : 'detail', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Result clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Result copyWith(void Function(Result) updates) =>
      super.copyWith((message) => updates(message as Result)) as Result;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Result() / Result.new instead')
  static Result create() => Result._();
  static $pb.GeneratedMessage $_createMessage() => Result._();
  @$core.override
  Result createEmptyInstance() => Result._();
  @$core.pragma('dart2js:noInline')
  static Result getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Result>(Result.$_createMessage);
  static Result? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get requestSeq => $_getIZ(0);
  @$pb.TagNumber(1)
  set requestSeq($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRequestSeq() => $_has(0);
  @$pb.TagNumber(1)
  void clearRequestSeq() => $_clearField(1);

  @$pb.TagNumber(2)
  ResultCode get code => $_getN(1);
  @$pb.TagNumber(2)
  set code(ResultCode value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasCode() => $_has(1);
  @$pb.TagNumber(2)
  void clearCode() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get detail => $_getIZ(2);
  @$pb.TagNumber(3)
  set detail($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDetail() => $_has(2);
  @$pb.TagNumber(3)
  void clearDetail() => $_clearField(3);
}

/// Ask the device to send the message of this kind.
class Request extends $pb.GeneratedMessage {
  factory Request({
    RequestKind? kind,
  }) {
    final result = Request._();
    if (kind != null) result.kind = kind;
    return result;
  }

  Request._();

  factory Request.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Request()..mergeFromBuffer(data, registry);
  factory Request.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Request()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Request',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: Request.$_createMessage)
    ..aE<RequestKind>(1, _omitFieldNames ? '' : 'kind',
        enumValues: RequestKind.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Request clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Request copyWith(void Function(Request) updates) =>
      super.copyWith((message) => updates(message as Request)) as Request;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Request() / Request.new instead')
  static Request create() => Request._();
  static $pb.GeneratedMessage $_createMessage() => Request._();
  @$core.override
  Request createEmptyInstance() => Request._();
  @$core.pragma('dart2js:noInline')
  static Request getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Request>(Request.$_createMessage);
  static Request? _defaultInstance;

  @$pb.TagNumber(1)
  RequestKind get kind => $_getN(0);
  @$pb.TagNumber(1)
  set kind(RequestKind value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasKind() => $_has(0);
  @$pb.TagNumber(1)
  void clearKind() => $_clearField(1);
}

class KeyEvent extends $pb.GeneratedMessage {
  factory KeyEvent({
    ControlRef? control,
    $core.bool? down,
    $core.bool? held,
    $core.int? page,
  }) {
    final result = KeyEvent._();
    if (control != null) result.control = control;
    if (down != null) result.down = down;
    if (held != null) result.held = held;
    if (page != null) result.page = page;
    return result;
  }

  KeyEvent._();

  factory KeyEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      KeyEvent()..mergeFromBuffer(data, registry);
  factory KeyEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      KeyEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'KeyEvent',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: KeyEvent.$_createMessage)
    ..aOM<ControlRef>(1, _omitFieldNames ? '' : 'control',
        subBuilder: ControlRef.$_createMessage)
    ..aOB(2, _omitFieldNames ? '' : 'down')
    ..aOB(3, _omitFieldNames ? '' : 'held')
    ..aI(4, _omitFieldNames ? '' : 'page', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  KeyEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  KeyEvent copyWith(void Function(KeyEvent) updates) =>
      super.copyWith((message) => updates(message as KeyEvent)) as KeyEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use KeyEvent() / KeyEvent.new instead')
  static KeyEvent create() => KeyEvent._();
  static $pb.GeneratedMessage $_createMessage() => KeyEvent._();
  @$core.override
  KeyEvent createEmptyInstance() => KeyEvent._();
  @$core.pragma('dart2js:noInline')
  static KeyEvent getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<KeyEvent>(KeyEvent.$_createMessage);
  static KeyEvent? _defaultInstance;

  @$pb.TagNumber(1)
  ControlRef get control => $_getN(0);
  @$pb.TagNumber(1)
  set control(ControlRef value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasControl() => $_has(0);
  @$pb.TagNumber(1)
  void clearControl() => $_clearField(1);
  @$pb.TagNumber(1)
  ControlRef ensureControl() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.bool get down => $_getBF(1);
  @$pb.TagNumber(2)
  set down($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDown() => $_has(1);
  @$pb.TagNumber(2)
  void clearDown() => $_clearField(2);

  /// The hold time of the mapping has passed. Sent once, between down and up.
  @$pb.TagNumber(3)
  $core.bool get held => $_getBF(2);
  @$pb.TagNumber(3)
  set held($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasHeld() => $_has(2);
  @$pb.TagNumber(3)
  void clearHeld() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get page => $_getIZ(3);
  @$pb.TagNumber(4)
  set page($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPage() => $_has(3);
  @$pb.TagNumber(4)
  void clearPage() => $_clearField(4);
}

class EncoderEvent extends $pb.GeneratedMessage {
  factory EncoderEvent({
    ControlRef? control,
    $core.int? delta,
    $core.bool? down,
  }) {
    final result = EncoderEvent._();
    if (control != null) result.control = control;
    if (delta != null) result.delta = delta;
    if (down != null) result.down = down;
    return result;
  }

  EncoderEvent._();

  factory EncoderEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EncoderEvent()..mergeFromBuffer(data, registry);
  factory EncoderEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EncoderEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'EncoderEvent',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: EncoderEvent.$_createMessage)
    ..aOM<ControlRef>(1, _omitFieldNames ? '' : 'control',
        subBuilder: ControlRef.$_createMessage)
    ..aI(2, _omitFieldNames ? '' : 'delta', fieldType: $pb.PbFieldType.OS3)
    ..aOB(3, _omitFieldNames ? '' : 'down')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EncoderEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EncoderEvent copyWith(void Function(EncoderEvent) updates) =>
      super.copyWith((message) => updates(message as EncoderEvent))
          as EncoderEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use EncoderEvent() / EncoderEvent.new instead')
  static EncoderEvent create() => EncoderEvent._();
  static $pb.GeneratedMessage $_createMessage() => EncoderEvent._();
  @$core.override
  EncoderEvent createEmptyInstance() => EncoderEvent._();
  @$core.pragma('dart2js:noInline')
  static EncoderEvent getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<EncoderEvent>(
          EncoderEvent.$_createMessage);
  static EncoderEvent? _defaultInstance;

  @$pb.TagNumber(1)
  ControlRef get control => $_getN(0);
  @$pb.TagNumber(1)
  set control(ControlRef value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasControl() => $_has(0);
  @$pb.TagNumber(1)
  void clearControl() => $_clearField(1);
  @$pb.TagNumber(1)
  ControlRef ensureControl() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.int get delta => $_getIZ(1);
  @$pb.TagNumber(2)
  set delta($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDelta() => $_has(1);
  @$pb.TagNumber(2)
  void clearDelta() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get down => $_getBF(2);
  @$pb.TagNumber(3)
  set down($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDown() => $_has(2);
  @$pb.TagNumber(3)
  void clearDown() => $_clearField(3);
}

class FaderEvent extends $pb.GeneratedMessage {
  factory FaderEvent({
    ControlRef? control,
    $core.int? position,
    $core.bool? touch,
  }) {
    final result = FaderEvent._();
    if (control != null) result.control = control;
    if (position != null) result.position = position;
    if (touch != null) result.touch = touch;
    return result;
  }

  FaderEvent._();

  factory FaderEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FaderEvent()..mergeFromBuffer(data, registry);
  factory FaderEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FaderEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'FaderEvent',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: FaderEvent.$_createMessage)
    ..aOM<ControlRef>(1, _omitFieldNames ? '' : 'control',
        subBuilder: ControlRef.$_createMessage)
    ..aI(2, _omitFieldNames ? '' : 'position', fieldType: $pb.PbFieldType.OU3)
    ..aOB(3, _omitFieldNames ? '' : 'touch')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FaderEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FaderEvent copyWith(void Function(FaderEvent) updates) =>
      super.copyWith((message) => updates(message as FaderEvent)) as FaderEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use FaderEvent() / FaderEvent.new instead')
  static FaderEvent create() => FaderEvent._();
  static $pb.GeneratedMessage $_createMessage() => FaderEvent._();
  @$core.override
  FaderEvent createEmptyInstance() => FaderEvent._();
  @$core.pragma('dart2js:noInline')
  static FaderEvent getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<FaderEvent>(FaderEvent.$_createMessage);
  static FaderEvent? _defaultInstance;

  @$pb.TagNumber(1)
  ControlRef get control => $_getN(0);
  @$pb.TagNumber(1)
  set control(ControlRef value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasControl() => $_has(0);
  @$pb.TagNumber(1)
  void clearControl() => $_clearField(1);
  @$pb.TagNumber(1)
  ControlRef ensureControl() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.int get position => $_getIZ(1);
  @$pb.TagNumber(2)
  set position($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPosition() => $_has(1);
  @$pb.TagNumber(2)
  void clearPosition() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get touch => $_getBF(2);
  @$pb.TagNumber(3)
  set touch($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTouch() => $_has(2);
  @$pb.TagNumber(3)
  void clearTouch() => $_clearField(3);
}

class KeyValue extends $pb.GeneratedMessage {
  factory KeyValue({
    KeyUiState? state,
    $core.bool? onProgram,
  }) {
    final result = KeyValue._();
    if (state != null) result.state = state;
    if (onProgram != null) result.onProgram = onProgram;
    return result;
  }

  KeyValue._();

  factory KeyValue.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      KeyValue()..mergeFromBuffer(data, registry);
  factory KeyValue.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      KeyValue()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'KeyValue',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: KeyValue.$_createMessage)
    ..aE<KeyUiState>(1, _omitFieldNames ? '' : 'state',
        enumValues: KeyUiState.values)
    ..aOB(2, _omitFieldNames ? '' : 'onProgram')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  KeyValue clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  KeyValue copyWith(void Function(KeyValue) updates) =>
      super.copyWith((message) => updates(message as KeyValue)) as KeyValue;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use KeyValue() / KeyValue.new instead')
  static KeyValue create() => KeyValue._();
  static $pb.GeneratedMessage $_createMessage() => KeyValue._();
  @$core.override
  KeyValue createEmptyInstance() => KeyValue._();
  @$core.pragma('dart2js:noInline')
  static KeyValue getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<KeyValue>(KeyValue.$_createMessage);
  static KeyValue? _defaultInstance;

  @$pb.TagNumber(1)
  KeyUiState get state => $_getN(0);
  @$pb.TagNumber(1)
  set state(KeyUiState value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasState() => $_has(0);
  @$pb.TagNumber(1)
  void clearState() => $_clearField(1);

  /// The camera of this key is on Program: green frame.
  @$pb.TagNumber(2)
  $core.bool get onProgram => $_getBF(1);
  @$pb.TagNumber(2)
  set onProgram($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasOnProgram() => $_has(1);
  @$pb.TagNumber(2)
  void clearOnProgram() => $_clearField(2);
}

class EncoderValue extends $pb.GeneratedMessage {
  factory EncoderValue({
    $core.int? value,
    RingStyle? style,
    $core.bool? muted,
  }) {
    final result = EncoderValue._();
    if (value != null) result.value = value;
    if (style != null) result.style = style;
    if (muted != null) result.muted = muted;
    return result;
  }

  EncoderValue._();

  factory EncoderValue.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EncoderValue()..mergeFromBuffer(data, registry);
  factory EncoderValue.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EncoderValue()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'EncoderValue',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: EncoderValue.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'value', fieldType: $pb.PbFieldType.OU3)
    ..aE<RingStyle>(2, _omitFieldNames ? '' : 'style',
        enumValues: RingStyle.values)
    ..aOB(3, _omitFieldNames ? '' : 'muted')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EncoderValue clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EncoderValue copyWith(void Function(EncoderValue) updates) =>
      super.copyWith((message) => updates(message as EncoderValue))
          as EncoderValue;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use EncoderValue() / EncoderValue.new instead')
  static EncoderValue create() => EncoderValue._();
  static $pb.GeneratedMessage $_createMessage() => EncoderValue._();
  @$core.override
  EncoderValue createEmptyInstance() => EncoderValue._();
  @$core.pragma('dart2js:noInline')
  static EncoderValue getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<EncoderValue>(
          EncoderValue.$_createMessage);
  static EncoderValue? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get value => $_getIZ(0);
  @$pb.TagNumber(1)
  set value($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasValue() => $_has(0);
  @$pb.TagNumber(1)
  void clearValue() => $_clearField(1);

  @$pb.TagNumber(2)
  RingStyle get style => $_getN(1);
  @$pb.TagNumber(2)
  set style(RingStyle value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasStyle() => $_has(1);
  @$pb.TagNumber(2)
  void clearStyle() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get muted => $_getBF(2);
  @$pb.TagNumber(3)
  set muted($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMuted() => $_has(2);
  @$pb.TagNumber(3)
  void clearMuted() => $_clearField(3);
}

class FaderValue extends $pb.GeneratedMessage {
  factory FaderValue({
    $core.int? position,
    $core.bool? muted,
  }) {
    final result = FaderValue._();
    if (position != null) result.position = position;
    if (muted != null) result.muted = muted;
    return result;
  }

  FaderValue._();

  factory FaderValue.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FaderValue()..mergeFromBuffer(data, registry);
  factory FaderValue.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FaderValue()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'FaderValue',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: FaderValue.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'position', fieldType: $pb.PbFieldType.OU3)
    ..aOB(2, _omitFieldNames ? '' : 'muted')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FaderValue clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FaderValue copyWith(void Function(FaderValue) updates) =>
      super.copyWith((message) => updates(message as FaderValue)) as FaderValue;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use FaderValue() / FaderValue.new instead')
  static FaderValue create() => FaderValue._();
  static $pb.GeneratedMessage $_createMessage() => FaderValue._();
  @$core.override
  FaderValue createEmptyInstance() => FaderValue._();
  @$core.pragma('dart2js:noInline')
  static FaderValue getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<FaderValue>(FaderValue.$_createMessage);
  static FaderValue? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get position => $_getIZ(0);
  @$pb.TagNumber(1)
  set position($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPosition() => $_has(0);
  @$pb.TagNumber(1)
  void clearPosition() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get muted => $_getBF(1);
  @$pb.TagNumber(2)
  set muted($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMuted() => $_has(1);
  @$pb.TagNumber(2)
  void clearMuted() => $_clearField(2);
}

enum ControlState_Value { key, encoder, fader, notSet }

class ControlState extends $pb.GeneratedMessage {
  factory ControlState({
    ControlRef? control,
    $core.int? page,
    KeyValue? key,
    EncoderValue? encoder,
    FaderValue? fader,
    $core.int? color,
    $core.String? text,
  }) {
    final result = ControlState._();
    if (control != null) result.control = control;
    if (page != null) result.page = page;
    if (key != null) result.key = key;
    if (encoder != null) result.encoder = encoder;
    if (fader != null) result.fader = fader;
    if (color != null) result.color = color;
    if (text != null) result.text = text;
    return result;
  }

  ControlState._();

  factory ControlState.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ControlState()..mergeFromBuffer(data, registry);
  factory ControlState.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ControlState()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, ControlState_Value>
      _ControlState_ValueByTag = {
    3: ControlState_Value.key,
    4: ControlState_Value.encoder,
    5: ControlState_Value.fader,
    0: ControlState_Value.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ControlState',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: ControlState.$_createMessage)
    ..oo(0, [3, 4, 5])
    ..aOM<ControlRef>(1, _omitFieldNames ? '' : 'control',
        subBuilder: ControlRef.$_createMessage)
    ..aI(2, _omitFieldNames ? '' : 'page', fieldType: $pb.PbFieldType.OU3)
    ..aOM<KeyValue>(3, _omitFieldNames ? '' : 'key',
        subBuilder: KeyValue.$_createMessage)
    ..aOM<EncoderValue>(4, _omitFieldNames ? '' : 'encoder',
        subBuilder: EncoderValue.$_createMessage)
    ..aOM<FaderValue>(5, _omitFieldNames ? '' : 'fader',
        subBuilder: FaderValue.$_createMessage)
    ..aI(6, _omitFieldNames ? '' : 'color', fieldType: $pb.PbFieldType.OU3)
    ..aOS(7, _omitFieldNames ? '' : 'text')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ControlState clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ControlState copyWith(void Function(ControlState) updates) =>
      super.copyWith((message) => updates(message as ControlState))
          as ControlState;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ControlState() / ControlState.new instead')
  static ControlState create() => ControlState._();
  static $pb.GeneratedMessage $_createMessage() => ControlState._();
  @$core.override
  ControlState createEmptyInstance() => ControlState._();
  @$core.pragma('dart2js:noInline')
  static ControlState getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ControlState>(
          ControlState.$_createMessage);
  static ControlState? _defaultInstance;

  @$pb.TagNumber(3)
  @$pb.TagNumber(4)
  @$pb.TagNumber(5)
  ControlState_Value whichValue() => _ControlState_ValueByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(3)
  @$pb.TagNumber(4)
  @$pb.TagNumber(5)
  void clearValue() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  ControlRef get control => $_getN(0);
  @$pb.TagNumber(1)
  set control(ControlRef value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasControl() => $_has(0);
  @$pb.TagNumber(1)
  void clearControl() => $_clearField(1);
  @$pb.TagNumber(1)
  ControlRef ensureControl() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.int get page => $_getIZ(1);
  @$pb.TagNumber(2)
  set page($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPage() => $_has(1);
  @$pb.TagNumber(2)
  void clearPage() => $_clearField(2);

  @$pb.TagNumber(3)
  KeyValue get key => $_getN(2);
  @$pb.TagNumber(3)
  set key(KeyValue value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasKey() => $_has(2);
  @$pb.TagNumber(3)
  void clearKey() => $_clearField(3);
  @$pb.TagNumber(3)
  KeyValue ensureKey() => $_ensure(2);

  @$pb.TagNumber(4)
  EncoderValue get encoder => $_getN(3);
  @$pb.TagNumber(4)
  set encoder(EncoderValue value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasEncoder() => $_has(3);
  @$pb.TagNumber(4)
  void clearEncoder() => $_clearField(4);
  @$pb.TagNumber(4)
  EncoderValue ensureEncoder() => $_ensure(3);

  @$pb.TagNumber(5)
  FaderValue get fader => $_getN(4);
  @$pb.TagNumber(5)
  set fader(FaderValue value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasFader() => $_has(4);
  @$pb.TagNumber(5)
  void clearFader() => $_clearField(5);
  @$pb.TagNumber(5)
  FaderValue ensureFader() => $_ensure(4);

  /// 0xRRGGBB. Missing: the colour of the mapping.
  @$pb.TagNumber(6)
  $core.int get color => $_getIZ(5);
  @$pb.TagNumber(6)
  set color($core.int value) => $_setUnsignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasColor() => $_has(5);
  @$pb.TagNumber(6)
  void clearColor() => $_clearField(6);

  /// Text of the value for the overlay of the 7 inch screen, for example "-6.0 dB".
  @$pb.TagNumber(7)
  $core.String get text => $_getSZ(6);
  @$pb.TagNumber(7)
  set text($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasText() => $_has(6);
  @$pb.TagNumber(7)
  void clearText() => $_clearField(7);
}

class StateUpdate extends $pb.GeneratedMessage {
  factory StateUpdate({
    $core.Iterable<ControlState>? controls,
  }) {
    final result = StateUpdate._();
    if (controls != null) result.controls.addAll(controls);
    return result;
  }

  StateUpdate._();

  factory StateUpdate.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StateUpdate()..mergeFromBuffer(data, registry);
  factory StateUpdate.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StateUpdate()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'StateUpdate',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: StateUpdate.$_createMessage)
    ..pPM<ControlState>(1, _omitFieldNames ? '' : 'controls',
        subBuilder: ControlState.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StateUpdate clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StateUpdate copyWith(void Function(StateUpdate) updates) =>
      super.copyWith((message) => updates(message as StateUpdate))
          as StateUpdate;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use StateUpdate() / StateUpdate.new instead')
  static StateUpdate create() => StateUpdate._();
  static $pb.GeneratedMessage $_createMessage() => StateUpdate._();
  @$core.override
  StateUpdate createEmptyInstance() => StateUpdate._();
  @$core.pragma('dart2js:noInline')
  static StateUpdate getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<StateUpdate>(
          StateUpdate.$_createMessage);
  static StateUpdate? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<ControlState> get controls => $_getList(0);
}

class Level extends $pb.GeneratedMessage {
  factory Level({
    $core.int? slot,
    $core.int? left,
    $core.int? right,
  }) {
    final result = Level._();
    if (slot != null) result.slot = slot;
    if (left != null) result.left = left;
    if (right != null) result.right = right;
    return result;
  }

  Level._();

  factory Level.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Level()..mergeFromBuffer(data, registry);
  factory Level.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Level()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Level',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: Level.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'slot', fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'left', fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'right', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Level clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Level copyWith(void Function(Level) updates) =>
      super.copyWith((message) => updates(message as Level)) as Level;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Level() / Level.new instead')
  static Level create() => Level._();
  static $pb.GeneratedMessage $_createMessage() => Level._();
  @$core.override
  Level createEmptyInstance() => Level._();
  @$core.pragma('dart2js:noInline')
  static Level getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Level>(Level.$_createMessage);
  static Level? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get slot => $_getIZ(0);
  @$pb.TagNumber(1)
  set slot($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSlot() => $_has(0);
  @$pb.TagNumber(1)
  void clearSlot() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get left => $_getIZ(1);
  @$pb.TagNumber(2)
  set left($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLeft() => $_has(1);
  @$pb.TagNumber(2)
  void clearLeft() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get right => $_getIZ(2);
  @$pb.TagNumber(3)
  set right($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRight() => $_has(2);
  @$pb.TagNumber(3)
  void clearRight() => $_clearField(3);
}

/// Lossy, up to 30 times a second. Slots are those of SessionState.channels.
class Levels extends $pb.GeneratedMessage {
  factory Levels({
    $core.Iterable<Level>? levels,
  }) {
    final result = Levels._();
    if (levels != null) result.levels.addAll(levels);
    return result;
  }

  Levels._();

  factory Levels.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Levels()..mergeFromBuffer(data, registry);
  factory Levels.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Levels()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Levels',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: Levels.$_createMessage)
    ..pPM<Level>(1, _omitFieldNames ? '' : 'levels',
        subBuilder: Level.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Levels clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Levels copyWith(void Function(Levels) updates) =>
      super.copyWith((message) => updates(message as Levels)) as Levels;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Levels() / Levels.new instead')
  static Levels create() => Levels._();
  static $pb.GeneratedMessage $_createMessage() => Levels._();
  @$core.override
  Levels createEmptyInstance() => Levels._();
  @$core.pragma('dart2js:noInline')
  static Levels getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Levels>(Levels.$_createMessage);
  static Levels? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<Level> get levels => $_getList(0);
}

class Output extends $pb.GeneratedMessage {
  factory Output({
    OutputState? state,
    $core.int? elapsedS,
  }) {
    final result = Output._();
    if (state != null) result.state = state;
    if (elapsedS != null) result.elapsedS = elapsedS;
    return result;
  }

  Output._();

  factory Output.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Output()..mergeFromBuffer(data, registry);
  factory Output.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Output()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Output',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: Output.$_createMessage)
    ..aE<OutputState>(1, _omitFieldNames ? '' : 'state',
        enumValues: OutputState.values)
    ..aI(2, _omitFieldNames ? '' : 'elapsedS', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Output clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Output copyWith(void Function(Output) updates) =>
      super.copyWith((message) => updates(message as Output)) as Output;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Output() / Output.new instead')
  static Output create() => Output._();
  static $pb.GeneratedMessage $_createMessage() => Output._();
  @$core.override
  Output createEmptyInstance() => Output._();
  @$core.pragma('dart2js:noInline')
  static Output getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Output>(Output.$_createMessage);
  static Output? _defaultInstance;

  @$pb.TagNumber(1)
  OutputState get state => $_getN(0);
  @$pb.TagNumber(1)
  set state(OutputState value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasState() => $_has(0);
  @$pb.TagNumber(1)
  void clearState() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get elapsedS => $_getIZ(1);
  @$pb.TagNumber(2)
  set elapsedS($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasElapsedS() => $_has(1);
  @$pb.TagNumber(2)
  void clearElapsedS() => $_clearField(2);
}

class Director extends $pb.GeneratedMessage {
  factory Director({
    DirectorMode? mode,
    $core.bool? paused,
    $core.String? reason,
    $core.int? countdownMs,
  }) {
    final result = Director._();
    if (mode != null) result.mode = mode;
    if (paused != null) result.paused = paused;
    if (reason != null) result.reason = reason;
    if (countdownMs != null) result.countdownMs = countdownMs;
    return result;
  }

  Director._();

  factory Director.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Director()..mergeFromBuffer(data, registry);
  factory Director.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Director()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Director',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: Director.$_createMessage)
    ..aE<DirectorMode>(1, _omitFieldNames ? '' : 'mode',
        enumValues: DirectorMode.values)
    ..aOB(2, _omitFieldNames ? '' : 'paused')
    ..aOS(3, _omitFieldNames ? '' : 'reason')
    ..aI(4, _omitFieldNames ? '' : 'countdownMs',
        fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Director clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Director copyWith(void Function(Director) updates) =>
      super.copyWith((message) => updates(message as Director)) as Director;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Director() / Director.new instead')
  static Director create() => Director._();
  static $pb.GeneratedMessage $_createMessage() => Director._();
  @$core.override
  Director createEmptyInstance() => Director._();
  @$core.pragma('dart2js:noInline')
  static Director getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Director>(Director.$_createMessage);
  static Director? _defaultInstance;

  @$pb.TagNumber(1)
  DirectorMode get mode => $_getN(0);
  @$pb.TagNumber(1)
  set mode(DirectorMode value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasMode() => $_has(0);
  @$pb.TagNumber(1)
  void clearMode() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get paused => $_getBF(1);
  @$pb.TagNumber(2)
  set paused($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPaused() => $_has(1);
  @$pb.TagNumber(2)
  void clearPaused() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get reason => $_getSZ(2);
  @$pb.TagNumber(3)
  set reason($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasReason() => $_has(2);
  @$pb.TagNumber(3)
  void clearReason() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get countdownMs => $_getIZ(3);
  @$pb.TagNumber(4)
  set countdownMs($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCountdownMs() => $_has(3);
  @$pb.TagNumber(4)
  void clearCountdownMs() => $_clearField(4);
}

class Channel extends $pb.GeneratedMessage {
  factory Channel({
    $core.String? label,
    $core.bool? muted,
    $core.int? color,
  }) {
    final result = Channel._();
    if (label != null) result.label = label;
    if (muted != null) result.muted = muted;
    if (color != null) result.color = color;
    return result;
  }

  Channel._();

  factory Channel.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Channel()..mergeFromBuffer(data, registry);
  factory Channel.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Channel()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Channel',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: Channel.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'label')
    ..aOB(2, _omitFieldNames ? '' : 'muted')
    ..aI(3, _omitFieldNames ? '' : 'color', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Channel clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Channel copyWith(void Function(Channel) updates) =>
      super.copyWith((message) => updates(message as Channel)) as Channel;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Channel() / Channel.new instead')
  static Channel create() => Channel._();
  static $pb.GeneratedMessage $_createMessage() => Channel._();
  @$core.override
  Channel createEmptyInstance() => Channel._();
  @$core.pragma('dart2js:noInline')
  static Channel getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Channel>(Channel.$_createMessage);
  static Channel? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get label => $_getSZ(0);
  @$pb.TagNumber(1)
  set label($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasLabel() => $_has(0);
  @$pb.TagNumber(1)
  void clearLabel() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get muted => $_getBF(1);
  @$pb.TagNumber(2)
  set muted($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMuted() => $_has(1);
  @$pb.TagNumber(2)
  void clearMuted() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get color => $_getIZ(2);
  @$pb.TagNumber(3)
  set color($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasColor() => $_has(2);
  @$pb.TagNumber(3)
  void clearColor() => $_clearField(3);
}

/// Outputs that the host only pretends in a tutorial. Nothing goes out.
class Rehearsal extends $pb.GeneratedMessage {
  factory Rehearsal({
    Output? stream,
    Output? recording,
  }) {
    final result = Rehearsal._();
    if (stream != null) result.stream = stream;
    if (recording != null) result.recording = recording;
    return result;
  }

  Rehearsal._();

  factory Rehearsal.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Rehearsal()..mergeFromBuffer(data, registry);
  factory Rehearsal.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Rehearsal()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Rehearsal',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: Rehearsal.$_createMessage)
    ..aOM<Output>(1, _omitFieldNames ? '' : 'stream',
        subBuilder: Output.$_createMessage)
    ..aOM<Output>(2, _omitFieldNames ? '' : 'recording',
        subBuilder: Output.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Rehearsal clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Rehearsal copyWith(void Function(Rehearsal) updates) =>
      super.copyWith((message) => updates(message as Rehearsal)) as Rehearsal;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Rehearsal() / Rehearsal.new instead')
  static Rehearsal create() => Rehearsal._();
  static $pb.GeneratedMessage $_createMessage() => Rehearsal._();
  @$core.override
  Rehearsal createEmptyInstance() => Rehearsal._();
  @$core.pragma('dart2js:noInline')
  static Rehearsal getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Rehearsal>(Rehearsal.$_createMessage);
  static Rehearsal? _defaultInstance;

  @$pb.TagNumber(1)
  Output get stream => $_getN(0);
  @$pb.TagNumber(1)
  set stream(Output value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasStream() => $_has(0);
  @$pb.TagNumber(1)
  void clearStream() => $_clearField(1);
  @$pb.TagNumber(1)
  Output ensureStream() => $_ensure(0);

  @$pb.TagNumber(2)
  Output get recording => $_getN(1);
  @$pb.TagNumber(2)
  set recording(Output value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasRecording() => $_has(1);
  @$pb.TagNumber(2)
  void clearRecording() => $_clearField(2);
  @$pb.TagNumber(2)
  Output ensureRecording() => $_ensure(1);
}

class SessionState extends $pb.GeneratedMessage {
  factory SessionState({
    $core.String? activeScene,
    $core.String? nextScene,
    Output? stream,
    Output? recording,
    Director? director,
    $core.Iterable<Channel>? channels,
    Theme? hostTheme,
    Rehearsal? rehearsal,
  }) {
    final result = SessionState._();
    if (activeScene != null) result.activeScene = activeScene;
    if (nextScene != null) result.nextScene = nextScene;
    if (stream != null) result.stream = stream;
    if (recording != null) result.recording = recording;
    if (director != null) result.director = director;
    if (channels != null) result.channels.addAll(channels);
    if (hostTheme != null) result.hostTheme = hostTheme;
    if (rehearsal != null) result.rehearsal = rehearsal;
    return result;
  }

  SessionState._();

  factory SessionState.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionState()..mergeFromBuffer(data, registry);
  factory SessionState.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionState()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SessionState',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: SessionState.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'activeScene')
    ..aOS(2, _omitFieldNames ? '' : 'nextScene')
    ..aOM<Output>(3, _omitFieldNames ? '' : 'stream',
        subBuilder: Output.$_createMessage)
    ..aOM<Output>(4, _omitFieldNames ? '' : 'recording',
        subBuilder: Output.$_createMessage)
    ..aOM<Director>(5, _omitFieldNames ? '' : 'director',
        subBuilder: Director.$_createMessage)
    ..pPM<Channel>(6, _omitFieldNames ? '' : 'channels',
        subBuilder: Channel.$_createMessage)
    ..aE<Theme>(7, _omitFieldNames ? '' : 'hostTheme', enumValues: Theme.values)
    ..aOM<Rehearsal>(8, _omitFieldNames ? '' : 'rehearsal',
        subBuilder: Rehearsal.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionState clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionState copyWith(void Function(SessionState) updates) =>
      super.copyWith((message) => updates(message as SessionState))
          as SessionState;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SessionState() / SessionState.new instead')
  static SessionState create() => SessionState._();
  static $pb.GeneratedMessage $_createMessage() => SessionState._();
  @$core.override
  SessionState createEmptyInstance() => SessionState._();
  @$core.pragma('dart2js:noInline')
  static SessionState getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SessionState>(
          SessionState.$_createMessage);
  static SessionState? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get activeScene => $_getSZ(0);
  @$pb.TagNumber(1)
  set activeScene($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasActiveScene() => $_has(0);
  @$pb.TagNumber(1)
  void clearActiveScene() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get nextScene => $_getSZ(1);
  @$pb.TagNumber(2)
  set nextScene($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNextScene() => $_has(1);
  @$pb.TagNumber(2)
  void clearNextScene() => $_clearField(2);

  /// Always the real outputs
  @$pb.TagNumber(3)
  Output get stream => $_getN(2);
  @$pb.TagNumber(3)
  set stream(Output value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasStream() => $_has(2);
  @$pb.TagNumber(3)
  void clearStream() => $_clearField(3);
  @$pb.TagNumber(3)
  Output ensureStream() => $_ensure(2);

  @$pb.TagNumber(4)
  Output get recording => $_getN(3);
  @$pb.TagNumber(4)
  set recording(Output value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasRecording() => $_has(3);
  @$pb.TagNumber(4)
  void clearRecording() => $_clearField(4);
  @$pb.TagNumber(4)
  Output ensureRecording() => $_ensure(3);

  @$pb.TagNumber(5)
  Director get director => $_getN(4);
  @$pb.TagNumber(5)
  set director(Director value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasDirector() => $_has(4);
  @$pb.TagNumber(5)
  void clearDirector() => $_clearField(5);
  @$pb.TagNumber(5)
  Director ensureDirector() => $_ensure(4);

  @$pb.TagNumber(6)
  $pb.PbList<Channel> get channels => $_getList(5);

  /// What Studio shows now: THEME_DARK or THEME_LIGHT.
  @$pb.TagNumber(7)
  Theme get hostTheme => $_getN(6);
  @$pb.TagNumber(7)
  set hostTheme(Theme value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasHostTheme() => $_has(6);
  @$pb.TagNumber(7)
  void clearHostTheme() => $_clearField(7);

  /// Only while a tutorial teaches the outputs. It closes nothing on the device.
  @$pb.TagNumber(8)
  Rehearsal get rehearsal => $_getN(7);
  @$pb.TagNumber(8)
  set rehearsal(Rehearsal value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasRehearsal() => $_has(7);
  @$pb.TagNumber(8)
  void clearRehearsal() => $_clearField(8);
  @$pb.TagNumber(8)
  Rehearsal ensureRehearsal() => $_ensure(7);
}

class Action extends $pb.GeneratedMessage {
  factory Action({
    ActionKind? kind,
    $core.String? targetId,
    $core.int? number,
    $core.String? parameter,
  }) {
    final result = Action._();
    if (kind != null) result.kind = kind;
    if (targetId != null) result.targetId = targetId;
    if (number != null) result.number = number;
    if (parameter != null) result.parameter = parameter;
    return result;
  }

  Action._();

  factory Action.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Action()..mergeFromBuffer(data, registry);
  factory Action.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Action()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Action',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: Action.$_createMessage)
    ..aE<ActionKind>(1, _omitFieldNames ? '' : 'kind',
        enumValues: ActionKind.values)
    ..aOS(2, _omitFieldNames ? '' : 'targetId')
    ..aI(3, _omitFieldNames ? '' : 'number', fieldType: $pb.PbFieldType.OU3)
    ..aOS(4, _omitFieldNames ? '' : 'parameter')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Action clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Action copyWith(void Function(Action) updates) =>
      super.copyWith((message) => updates(message as Action)) as Action;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Action() / Action.new instead')
  static Action create() => Action._();
  static $pb.GeneratedMessage $_createMessage() => Action._();
  @$core.override
  Action createEmptyInstance() => Action._();
  @$core.pragma('dart2js:noInline')
  static Action getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Action>(Action.$_createMessage);
  static Action? _defaultInstance;

  @$pb.TagNumber(1)
  ActionKind get kind => $_getN(0);
  @$pb.TagNumber(1)
  set kind(ActionKind value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasKind() => $_has(0);
  @$pb.TagNumber(1)
  void clearKind() => $_clearField(1);

  /// Identifier in the Studio project. The device stores it and never reads it.
  @$pb.TagNumber(2)
  $core.String get targetId => $_getSZ(1);
  @$pb.TagNumber(2)
  set targetId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTargetId() => $_has(1);
  @$pb.TagNumber(2)
  void clearTargetId() => $_clearField(2);

  /// Number of the scene, profile, page, layout or view.
  @$pb.TagNumber(3)
  $core.int get number => $_getIZ(2);
  @$pb.TagNumber(3)
  set number($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasNumber() => $_has(2);
  @$pb.TagNumber(3)
  void clearNumber() => $_clearField(3);

  /// Name of the effect parameter.
  @$pb.TagNumber(4)
  $core.String get parameter => $_getSZ(3);
  @$pb.TagNumber(4)
  set parameter($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasParameter() => $_has(3);
  @$pb.TagNumber(4)
  void clearParameter() => $_clearField(4);
}

class ValueRange extends $pb.GeneratedMessage {
  factory ValueRange({
    $core.int? min,
    $core.int? max,
    $core.int? step,
    Curve? curve,
  }) {
    final result = ValueRange._();
    if (min != null) result.min = min;
    if (max != null) result.max = max;
    if (step != null) result.step = step;
    if (curve != null) result.curve = curve;
    return result;
  }

  ValueRange._();

  factory ValueRange.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ValueRange()..mergeFromBuffer(data, registry);
  factory ValueRange.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ValueRange()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ValueRange',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: ValueRange.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'min', fieldType: $pb.PbFieldType.OS3)
    ..aI(2, _omitFieldNames ? '' : 'max', fieldType: $pb.PbFieldType.OS3)
    ..aI(3, _omitFieldNames ? '' : 'step', fieldType: $pb.PbFieldType.OU3)
    ..aE<Curve>(4, _omitFieldNames ? '' : 'curve', enumValues: Curve.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ValueRange clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ValueRange copyWith(void Function(ValueRange) updates) =>
      super.copyWith((message) => updates(message as ValueRange)) as ValueRange;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ValueRange() / ValueRange.new instead')
  static ValueRange create() => ValueRange._();
  static $pb.GeneratedMessage $_createMessage() => ValueRange._();
  @$core.override
  ValueRange createEmptyInstance() => ValueRange._();
  @$core.pragma('dart2js:noInline')
  static ValueRange getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ValueRange>(ValueRange.$_createMessage);
  static ValueRange? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get min => $_getIZ(0);
  @$pb.TagNumber(1)
  set min($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasMin() => $_has(0);
  @$pb.TagNumber(1)
  void clearMin() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get max => $_getIZ(1);
  @$pb.TagNumber(2)
  set max($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMax() => $_has(1);
  @$pb.TagNumber(2)
  void clearMax() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get step => $_getIZ(2);
  @$pb.TagNumber(3)
  set step($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasStep() => $_has(2);
  @$pb.TagNumber(3)
  void clearStep() => $_clearField(3);

  @$pb.TagNumber(4)
  Curve get curve => $_getN(3);
  @$pb.TagNumber(4)
  set curve(Curve value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasCurve() => $_has(3);
  @$pb.TagNumber(4)
  void clearCurve() => $_clearField(4);
}

class Mapping extends $pb.GeneratedMessage {
  factory Mapping({
    ControlRef? control,
    $core.int? page,
    Gesture? gesture,
    Action? action,
    $core.String? label,
    $core.int? color,
    $core.int? holdMs,
    ValueRange? range,
  }) {
    final result = Mapping._();
    if (control != null) result.control = control;
    if (page != null) result.page = page;
    if (gesture != null) result.gesture = gesture;
    if (action != null) result.action = action;
    if (label != null) result.label = label;
    if (color != null) result.color = color;
    if (holdMs != null) result.holdMs = holdMs;
    if (range != null) result.range = range;
    return result;
  }

  Mapping._();

  factory Mapping.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Mapping()..mergeFromBuffer(data, registry);
  factory Mapping.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Mapping()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Mapping',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: Mapping.$_createMessage)
    ..aOM<ControlRef>(1, _omitFieldNames ? '' : 'control',
        subBuilder: ControlRef.$_createMessage)
    ..aI(2, _omitFieldNames ? '' : 'page', fieldType: $pb.PbFieldType.OU3)
    ..aE<Gesture>(3, _omitFieldNames ? '' : 'gesture',
        enumValues: Gesture.values)
    ..aOM<Action>(4, _omitFieldNames ? '' : 'action',
        subBuilder: Action.$_createMessage)
    ..aOS(5, _omitFieldNames ? '' : 'label')
    ..aI(6, _omitFieldNames ? '' : 'color', fieldType: $pb.PbFieldType.OU3)
    ..aI(7, _omitFieldNames ? '' : 'holdMs', fieldType: $pb.PbFieldType.OU3)
    ..aOM<ValueRange>(8, _omitFieldNames ? '' : 'range',
        subBuilder: ValueRange.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Mapping clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Mapping copyWith(void Function(Mapping) updates) =>
      super.copyWith((message) => updates(message as Mapping)) as Mapping;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Mapping() / Mapping.new instead')
  static Mapping create() => Mapping._();
  static $pb.GeneratedMessage $_createMessage() => Mapping._();
  @$core.override
  Mapping createEmptyInstance() => Mapping._();
  @$core.pragma('dart2js:noInline')
  static Mapping getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Mapping>(Mapping.$_createMessage);
  static Mapping? _defaultInstance;

  @$pb.TagNumber(1)
  ControlRef get control => $_getN(0);
  @$pb.TagNumber(1)
  set control(ControlRef value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasControl() => $_has(0);
  @$pb.TagNumber(1)
  void clearControl() => $_clearField(1);
  @$pb.TagNumber(1)
  ControlRef ensureControl() => $_ensure(0);

  /// Page of deck keys or bank of encoders, from 0.
  @$pb.TagNumber(2)
  $core.int get page => $_getIZ(1);
  @$pb.TagNumber(2)
  set page($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPage() => $_has(1);
  @$pb.TagNumber(2)
  void clearPage() => $_clearField(2);

  @$pb.TagNumber(3)
  Gesture get gesture => $_getN(2);
  @$pb.TagNumber(3)
  set gesture(Gesture value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasGesture() => $_has(2);
  @$pb.TagNumber(3)
  void clearGesture() => $_clearField(3);

  @$pb.TagNumber(4)
  Action get action => $_getN(3);
  @$pb.TagNumber(4)
  set action(Action value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasAction() => $_has(3);
  @$pb.TagNumber(4)
  void clearAction() => $_clearField(4);
  @$pb.TagNumber(4)
  Action ensureAction() => $_ensure(3);

  @$pb.TagNumber(5)
  $core.String get label => $_getSZ(4);
  @$pb.TagNumber(5)
  set label($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasLabel() => $_has(4);
  @$pb.TagNumber(5)
  void clearLabel() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get color => $_getIZ(5);
  @$pb.TagNumber(6)
  set color($core.int value) => $_setUnsignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasColor() => $_has(5);
  @$pb.TagNumber(6)
  void clearColor() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.int get holdMs => $_getIZ(6);
  @$pb.TagNumber(7)
  set holdMs($core.int value) => $_setUnsignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasHoldMs() => $_has(6);
  @$pb.TagNumber(7)
  void clearHoldMs() => $_clearField(7);

  @$pb.TagNumber(8)
  ValueRange get range => $_getN(7);
  @$pb.TagNumber(8)
  set range(ValueRange value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasRange() => $_has(7);
  @$pb.TagNumber(8)
  void clearRange() => $_clearField(8);
  @$pb.TagNumber(8)
  ValueRange ensureRange() => $_ensure(7);
}

class KeyFace extends $pb.GeneratedMessage {
  factory KeyFace({
    ControlRef? control,
    $core.int? page,
    FaceKind? kind,
    $core.String? label,
    $core.List<$core.int>? fileOff,
    $core.List<$core.int>? fileOn,
    Playback? playback,
    $core.String? sourceId,
    $core.int? refreshMs,
    $core.int? color,
  }) {
    final result = KeyFace._();
    if (control != null) result.control = control;
    if (page != null) result.page = page;
    if (kind != null) result.kind = kind;
    if (label != null) result.label = label;
    if (fileOff != null) result.fileOff = fileOff;
    if (fileOn != null) result.fileOn = fileOn;
    if (playback != null) result.playback = playback;
    if (sourceId != null) result.sourceId = sourceId;
    if (refreshMs != null) result.refreshMs = refreshMs;
    if (color != null) result.color = color;
    return result;
  }

  KeyFace._();

  factory KeyFace.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      KeyFace()..mergeFromBuffer(data, registry);
  factory KeyFace.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      KeyFace()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'KeyFace',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: KeyFace.$_createMessage)
    ..aOM<ControlRef>(1, _omitFieldNames ? '' : 'control',
        subBuilder: ControlRef.$_createMessage)
    ..aI(2, _omitFieldNames ? '' : 'page', fieldType: $pb.PbFieldType.OU3)
    ..aE<FaceKind>(3, _omitFieldNames ? '' : 'kind',
        enumValues: FaceKind.values)
    ..aOS(4, _omitFieldNames ? '' : 'label')
    ..a<$core.List<$core.int>>(
        5, _omitFieldNames ? '' : 'fileOff', $pb.PbFieldType.OY)
    ..a<$core.List<$core.int>>(
        6, _omitFieldNames ? '' : 'fileOn', $pb.PbFieldType.OY)
    ..aE<Playback>(7, _omitFieldNames ? '' : 'playback',
        enumValues: Playback.values)
    ..aOS(8, _omitFieldNames ? '' : 'sourceId')
    ..aI(9, _omitFieldNames ? '' : 'refreshMs', fieldType: $pb.PbFieldType.OU3)
    ..aI(10, _omitFieldNames ? '' : 'color', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  KeyFace clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  KeyFace copyWith(void Function(KeyFace) updates) =>
      super.copyWith((message) => updates(message as KeyFace)) as KeyFace;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use KeyFace() / KeyFace.new instead')
  static KeyFace create() => KeyFace._();
  static $pb.GeneratedMessage $_createMessage() => KeyFace._();
  @$core.override
  KeyFace createEmptyInstance() => KeyFace._();
  @$core.pragma('dart2js:noInline')
  static KeyFace getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<KeyFace>(KeyFace.$_createMessage);
  static KeyFace? _defaultInstance;

  @$pb.TagNumber(1)
  ControlRef get control => $_getN(0);
  @$pb.TagNumber(1)
  set control(ControlRef value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasControl() => $_has(0);
  @$pb.TagNumber(1)
  void clearControl() => $_clearField(1);
  @$pb.TagNumber(1)
  ControlRef ensureControl() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.int get page => $_getIZ(1);
  @$pb.TagNumber(2)
  set page($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPage() => $_has(1);
  @$pb.TagNumber(2)
  void clearPage() => $_clearField(2);

  @$pb.TagNumber(3)
  FaceKind get kind => $_getN(2);
  @$pb.TagNumber(3)
  set kind(FaceKind value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasKind() => $_has(2);
  @$pb.TagNumber(3)
  void clearKind() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get label => $_getSZ(3);
  @$pb.TagNumber(4)
  set label($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasLabel() => $_has(3);
  @$pb.TagNumber(4)
  void clearLabel() => $_clearField(4);

  /// KeyFile.id of the picture for the idle and for the active state.
  @$pb.TagNumber(5)
  $core.List<$core.int> get fileOff => $_getN(4);
  @$pb.TagNumber(5)
  set fileOff($core.List<$core.int> value) => $_setBytes(4, value);
  @$pb.TagNumber(5)
  $core.bool hasFileOff() => $_has(4);
  @$pb.TagNumber(5)
  void clearFileOff() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.List<$core.int> get fileOn => $_getN(5);
  @$pb.TagNumber(6)
  set fileOn($core.List<$core.int> value) => $_setBytes(5, value);
  @$pb.TagNumber(6)
  $core.bool hasFileOn() => $_has(5);
  @$pb.TagNumber(6)
  void clearFileOn() => $_clearField(6);

  @$pb.TagNumber(7)
  Playback get playback => $_getN(6);
  @$pb.TagNumber(7)
  set playback(Playback value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasPlayback() => $_has(6);
  @$pb.TagNumber(7)
  void clearPlayback() => $_clearField(7);

  /// Studio source of a camera face and the time between two stills.
  @$pb.TagNumber(8)
  $core.String get sourceId => $_getSZ(7);
  @$pb.TagNumber(8)
  set sourceId($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasSourceId() => $_has(7);
  @$pb.TagNumber(8)
  void clearSourceId() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.int get refreshMs => $_getIZ(8);
  @$pb.TagNumber(9)
  set refreshMs($core.int value) => $_setUnsignedInt32(8, value);
  @$pb.TagNumber(9)
  $core.bool hasRefreshMs() => $_has(8);
  @$pb.TagNumber(9)
  void clearRefreshMs() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.int get color => $_getIZ(9);
  @$pb.TagNumber(10)
  set color($core.int value) => $_setUnsignedInt32(9, value);
  @$pb.TagNumber(10)
  $core.bool hasColor() => $_has(9);
  @$pb.TagNumber(10)
  void clearColor() => $_clearField(10);
}

class Widget extends $pb.GeneratedMessage {
  factory Widget({
    WidgetKind? kind,
    $core.int? column,
    $core.int? row,
    $core.int? columns,
    $core.int? rows,
  }) {
    final result = Widget._();
    if (kind != null) result.kind = kind;
    if (column != null) result.column = column;
    if (row != null) result.row = row;
    if (columns != null) result.columns = columns;
    if (rows != null) result.rows = rows;
    return result;
  }

  Widget._();

  factory Widget.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Widget()..mergeFromBuffer(data, registry);
  factory Widget.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Widget()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Widget',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: Widget.$_createMessage)
    ..aE<WidgetKind>(1, _omitFieldNames ? '' : 'kind',
        enumValues: WidgetKind.values)
    ..aI(2, _omitFieldNames ? '' : 'column', fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'row', fieldType: $pb.PbFieldType.OU3)
    ..aI(4, _omitFieldNames ? '' : 'columns', fieldType: $pb.PbFieldType.OU3)
    ..aI(5, _omitFieldNames ? '' : 'rows', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Widget clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Widget copyWith(void Function(Widget) updates) =>
      super.copyWith((message) => updates(message as Widget)) as Widget;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Widget() / Widget.new instead')
  static Widget create() => Widget._();
  static $pb.GeneratedMessage $_createMessage() => Widget._();
  @$core.override
  Widget createEmptyInstance() => Widget._();
  @$core.pragma('dart2js:noInline')
  static Widget getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Widget>(Widget.$_createMessage);
  static Widget? _defaultInstance;

  @$pb.TagNumber(1)
  WidgetKind get kind => $_getN(0);
  @$pb.TagNumber(1)
  set kind(WidgetKind value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasKind() => $_has(0);
  @$pb.TagNumber(1)
  void clearKind() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get column => $_getIZ(1);
  @$pb.TagNumber(2)
  set column($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasColumn() => $_has(1);
  @$pb.TagNumber(2)
  void clearColumn() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get row => $_getIZ(2);
  @$pb.TagNumber(3)
  set row($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRow() => $_has(2);
  @$pb.TagNumber(3)
  void clearRow() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get columns => $_getIZ(3);
  @$pb.TagNumber(4)
  set columns($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasColumns() => $_has(3);
  @$pb.TagNumber(4)
  void clearColumns() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get rows => $_getIZ(4);
  @$pb.TagNumber(5)
  set rows($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasRows() => $_has(4);
  @$pb.TagNumber(5)
  void clearRows() => $_clearField(5);
}

/// Not a member of CommanderMessage: it does not fit one frame, so it travels as
/// the content of a transfer.
class Profile extends $pb.GeneratedMessage {
  factory Profile({
    $core.int? id,
    $core.String? name,
    $core.int? revision,
    $core.int? color,
    $core.Iterable<Mapping>? mappings,
    $core.Iterable<KeyFace>? faces,
    $core.int? keyPages,
    SessionLayout? layout,
    $core.Iterable<Widget>? widgets,
  }) {
    final result = Profile._();
    if (id != null) result.id = id;
    if (name != null) result.name = name;
    if (revision != null) result.revision = revision;
    if (color != null) result.color = color;
    if (mappings != null) result.mappings.addAll(mappings);
    if (faces != null) result.faces.addAll(faces);
    if (keyPages != null) result.keyPages = keyPages;
    if (layout != null) result.layout = layout;
    if (widgets != null) result.widgets.addAll(widgets);
    return result;
  }

  Profile._();

  factory Profile.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Profile()..mergeFromBuffer(data, registry);
  factory Profile.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Profile()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Profile',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: Profile.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'id', fieldType: $pb.PbFieldType.OU3)
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aI(3, _omitFieldNames ? '' : 'revision', fieldType: $pb.PbFieldType.OU3)
    ..aI(4, _omitFieldNames ? '' : 'color', fieldType: $pb.PbFieldType.OU3)
    ..pPM<Mapping>(5, _omitFieldNames ? '' : 'mappings',
        subBuilder: Mapping.$_createMessage)
    ..pPM<KeyFace>(6, _omitFieldNames ? '' : 'faces',
        subBuilder: KeyFace.$_createMessage)
    ..aI(7, _omitFieldNames ? '' : 'keyPages', fieldType: $pb.PbFieldType.OU3)
    ..aE<SessionLayout>(8, _omitFieldNames ? '' : 'layout',
        enumValues: SessionLayout.values)
    ..pPM<Widget>(9, _omitFieldNames ? '' : 'widgets',
        subBuilder: Widget.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Profile clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Profile copyWith(void Function(Profile) updates) =>
      super.copyWith((message) => updates(message as Profile)) as Profile;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Profile() / Profile.new instead')
  static Profile create() => Profile._();
  static $pb.GeneratedMessage $_createMessage() => Profile._();
  @$core.override
  Profile createEmptyInstance() => Profile._();
  @$core.pragma('dart2js:noInline')
  static Profile getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Profile>(Profile.$_createMessage);
  static Profile? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get id => $_getIZ(0);
  @$pb.TagNumber(1)
  set id($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get revision => $_getIZ(2);
  @$pb.TagNumber(3)
  set revision($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRevision() => $_has(2);
  @$pb.TagNumber(3)
  void clearRevision() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get color => $_getIZ(3);
  @$pb.TagNumber(4)
  set color($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasColor() => $_has(3);
  @$pb.TagNumber(4)
  void clearColor() => $_clearField(4);

  @$pb.TagNumber(5)
  $pb.PbList<Mapping> get mappings => $_getList(4);

  @$pb.TagNumber(6)
  $pb.PbList<KeyFace> get faces => $_getList(5);

  @$pb.TagNumber(7)
  $core.int get keyPages => $_getIZ(6);
  @$pb.TagNumber(7)
  set keyPages($core.int value) => $_setUnsignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasKeyPages() => $_has(6);
  @$pb.TagNumber(7)
  void clearKeyPages() => $_clearField(7);

  @$pb.TagNumber(8)
  SessionLayout get layout => $_getN(7);
  @$pb.TagNumber(8)
  set layout(SessionLayout value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasLayout() => $_has(7);
  @$pb.TagNumber(8)
  void clearLayout() => $_clearField(8);

  @$pb.TagNumber(9)
  $pb.PbList<Widget> get widgets => $_getList(8);
}

class ProfileInfo extends $pb.GeneratedMessage {
  factory ProfileInfo({
    $core.int? id,
    $core.String? name,
    $core.int? revision,
    $core.int? color,
  }) {
    final result = ProfileInfo._();
    if (id != null) result.id = id;
    if (name != null) result.name = name;
    if (revision != null) result.revision = revision;
    if (color != null) result.color = color;
    return result;
  }

  ProfileInfo._();

  factory ProfileInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ProfileInfo()..mergeFromBuffer(data, registry);
  factory ProfileInfo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ProfileInfo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ProfileInfo',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: ProfileInfo.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'id', fieldType: $pb.PbFieldType.OU3)
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aI(3, _omitFieldNames ? '' : 'revision', fieldType: $pb.PbFieldType.OU3)
    ..aI(4, _omitFieldNames ? '' : 'color', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProfileInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProfileInfo copyWith(void Function(ProfileInfo) updates) =>
      super.copyWith((message) => updates(message as ProfileInfo))
          as ProfileInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ProfileInfo() / ProfileInfo.new instead')
  static ProfileInfo create() => ProfileInfo._();
  static $pb.GeneratedMessage $_createMessage() => ProfileInfo._();
  @$core.override
  ProfileInfo createEmptyInstance() => ProfileInfo._();
  @$core.pragma('dart2js:noInline')
  static ProfileInfo getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ProfileInfo>(
          ProfileInfo.$_createMessage);
  static ProfileInfo? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get id => $_getIZ(0);
  @$pb.TagNumber(1)
  set id($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get revision => $_getIZ(2);
  @$pb.TagNumber(3)
  set revision($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRevision() => $_has(2);
  @$pb.TagNumber(3)
  void clearRevision() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get color => $_getIZ(3);
  @$pb.TagNumber(4)
  set color($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasColor() => $_has(3);
  @$pb.TagNumber(4)
  void clearColor() => $_clearField(4);
}

class ProfileList extends $pb.GeneratedMessage {
  factory ProfileList({
    $core.Iterable<ProfileInfo>? profiles,
    $core.int? activeId,
  }) {
    final result = ProfileList._();
    if (profiles != null) result.profiles.addAll(profiles);
    if (activeId != null) result.activeId = activeId;
    return result;
  }

  ProfileList._();

  factory ProfileList.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ProfileList()..mergeFromBuffer(data, registry);
  factory ProfileList.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ProfileList()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ProfileList',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: ProfileList.$_createMessage)
    ..pPM<ProfileInfo>(1, _omitFieldNames ? '' : 'profiles',
        subBuilder: ProfileInfo.$_createMessage)
    ..aI(2, _omitFieldNames ? '' : 'activeId', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProfileList clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProfileList copyWith(void Function(ProfileList) updates) =>
      super.copyWith((message) => updates(message as ProfileList))
          as ProfileList;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ProfileList() / ProfileList.new instead')
  static ProfileList create() => ProfileList._();
  static $pb.GeneratedMessage $_createMessage() => ProfileList._();
  @$core.override
  ProfileList createEmptyInstance() => ProfileList._();
  @$core.pragma('dart2js:noInline')
  static ProfileList getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ProfileList>(
          ProfileList.$_createMessage);
  static ProfileList? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<ProfileInfo> get profiles => $_getList(0);

  @$pb.TagNumber(2)
  $core.int get activeId => $_getIZ(1);
  @$pb.TagNumber(2)
  set activeId($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasActiveId() => $_has(1);
  @$pb.TagNumber(2)
  void clearActiveId() => $_clearField(2);
}

class ProfileRead extends $pb.GeneratedMessage {
  factory ProfileRead({
    $core.int? id,
  }) {
    final result = ProfileRead._();
    if (id != null) result.id = id;
    return result;
  }

  ProfileRead._();

  factory ProfileRead.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ProfileRead()..mergeFromBuffer(data, registry);
  factory ProfileRead.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ProfileRead()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ProfileRead',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: ProfileRead.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'id', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProfileRead clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProfileRead copyWith(void Function(ProfileRead) updates) =>
      super.copyWith((message) => updates(message as ProfileRead))
          as ProfileRead;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ProfileRead() / ProfileRead.new instead')
  static ProfileRead create() => ProfileRead._();
  static $pb.GeneratedMessage $_createMessage() => ProfileRead._();
  @$core.override
  ProfileRead createEmptyInstance() => ProfileRead._();
  @$core.pragma('dart2js:noInline')
  static ProfileRead getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ProfileRead>(
          ProfileRead.$_createMessage);
  static ProfileRead? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get id => $_getIZ(0);
  @$pb.TagNumber(1)
  set id($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);
}

class ProfileDelete extends $pb.GeneratedMessage {
  factory ProfileDelete({
    $core.int? id,
  }) {
    final result = ProfileDelete._();
    if (id != null) result.id = id;
    return result;
  }

  ProfileDelete._();

  factory ProfileDelete.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ProfileDelete()..mergeFromBuffer(data, registry);
  factory ProfileDelete.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ProfileDelete()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ProfileDelete',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: ProfileDelete.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'id', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProfileDelete clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProfileDelete copyWith(void Function(ProfileDelete) updates) =>
      super.copyWith((message) => updates(message as ProfileDelete))
          as ProfileDelete;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ProfileDelete() / ProfileDelete.new instead')
  static ProfileDelete create() => ProfileDelete._();
  static $pb.GeneratedMessage $_createMessage() => ProfileDelete._();
  @$core.override
  ProfileDelete createEmptyInstance() => ProfileDelete._();
  @$core.pragma('dart2js:noInline')
  static ProfileDelete getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ProfileDelete>(
          ProfileDelete.$_createMessage);
  static ProfileDelete? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get id => $_getIZ(0);
  @$pb.TagNumber(1)
  set id($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);
}

class ProfileActivate extends $pb.GeneratedMessage {
  factory ProfileActivate({
    $core.int? id,
  }) {
    final result = ProfileActivate._();
    if (id != null) result.id = id;
    return result;
  }

  ProfileActivate._();

  factory ProfileActivate.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ProfileActivate()..mergeFromBuffer(data, registry);
  factory ProfileActivate.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ProfileActivate()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ProfileActivate',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: ProfileActivate.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'id', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProfileActivate clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProfileActivate copyWith(void Function(ProfileActivate) updates) =>
      super.copyWith((message) => updates(message as ProfileActivate))
          as ProfileActivate;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ProfileActivate() / ProfileActivate.new instead')
  static ProfileActivate create() => ProfileActivate._();
  static $pb.GeneratedMessage $_createMessage() => ProfileActivate._();
  @$core.override
  ProfileActivate createEmptyInstance() => ProfileActivate._();
  @$core.pragma('dart2js:noInline')
  static ProfileActivate getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ProfileActivate>(
          ProfileActivate.$_createMessage);
  static ProfileActivate? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get id => $_getIZ(0);
  @$pb.TagNumber(1)
  set id($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);
}

/// The page of deck keys that is on now. The host sends stills only for it.
class KeyPage extends $pb.GeneratedMessage {
  factory KeyPage({
    $core.List<$core.int>? moduleUid,
    $core.int? page,
    $core.bool? visible,
  }) {
    final result = KeyPage._();
    if (moduleUid != null) result.moduleUid = moduleUid;
    if (page != null) result.page = page;
    if (visible != null) result.visible = visible;
    return result;
  }

  KeyPage._();

  factory KeyPage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      KeyPage()..mergeFromBuffer(data, registry);
  factory KeyPage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      KeyPage()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'KeyPage',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: KeyPage.$_createMessage)
    ..a<$core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'moduleUid', $pb.PbFieldType.OY)
    ..aI(2, _omitFieldNames ? '' : 'page', fieldType: $pb.PbFieldType.OU3)
    ..aOB(3, _omitFieldNames ? '' : 'visible')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  KeyPage clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  KeyPage copyWith(void Function(KeyPage) updates) =>
      super.copyWith((message) => updates(message as KeyPage)) as KeyPage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use KeyPage() / KeyPage.new instead')
  static KeyPage create() => KeyPage._();
  static $pb.GeneratedMessage $_createMessage() => KeyPage._();
  @$core.override
  KeyPage createEmptyInstance() => KeyPage._();
  @$core.pragma('dart2js:noInline')
  static KeyPage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<KeyPage>(KeyPage.$_createMessage);
  static KeyPage? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get moduleUid => $_getN(0);
  @$pb.TagNumber(1)
  set moduleUid($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasModuleUid() => $_has(0);
  @$pb.TagNumber(1)
  void clearModuleUid() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get page => $_getIZ(1);
  @$pb.TagNumber(2)
  set page($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPage() => $_has(1);
  @$pb.TagNumber(2)
  void clearPage() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get visible => $_getBF(2);
  @$pb.TagNumber(3)
  set visible($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasVisible() => $_has(2);
  @$pb.TagNumber(3)
  void clearVisible() => $_clearField(3);
}

class KeyFile extends $pb.GeneratedMessage {
  factory KeyFile({
    $core.List<$core.int>? id,
    FileFormat? format,
    $core.String? name,
    $core.int? length,
  }) {
    final result = KeyFile._();
    if (id != null) result.id = id;
    if (format != null) result.format = format;
    if (name != null) result.name = name;
    if (length != null) result.length = length;
    return result;
  }

  KeyFile._();

  factory KeyFile.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      KeyFile()..mergeFromBuffer(data, registry);
  factory KeyFile.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      KeyFile()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'KeyFile',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: KeyFile.$_createMessage)
    ..a<$core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'id', $pb.PbFieldType.OY)
    ..aE<FileFormat>(2, _omitFieldNames ? '' : 'format',
        enumValues: FileFormat.values)
    ..aOS(3, _omitFieldNames ? '' : 'name')
    ..aI(4, _omitFieldNames ? '' : 'length', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  KeyFile clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  KeyFile copyWith(void Function(KeyFile) updates) =>
      super.copyWith((message) => updates(message as KeyFile)) as KeyFile;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use KeyFile() / KeyFile.new instead')
  static KeyFile create() => KeyFile._();
  static $pb.GeneratedMessage $_createMessage() => KeyFile._();
  @$core.override
  KeyFile createEmptyInstance() => KeyFile._();
  @$core.pragma('dart2js:noInline')
  static KeyFile getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<KeyFile>(KeyFile.$_createMessage);
  static KeyFile? _defaultInstance;

  /// First 8 bytes of SHA-256 of the content, so the same picture is sent once.
  @$pb.TagNumber(1)
  $core.List<$core.int> get id => $_getN(0);
  @$pb.TagNumber(1)
  set id($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  FileFormat get format => $_getN(1);
  @$pb.TagNumber(2)
  set format(FileFormat value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasFormat() => $_has(1);
  @$pb.TagNumber(2)
  void clearFormat() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get name => $_getSZ(2);
  @$pb.TagNumber(3)
  set name($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasName() => $_has(2);
  @$pb.TagNumber(3)
  void clearName() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get length => $_getIZ(3);
  @$pb.TagNumber(4)
  set length($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasLength() => $_has(3);
  @$pb.TagNumber(4)
  void clearLength() => $_clearField(4);
}

class KeyFileList extends $pb.GeneratedMessage {
  factory KeyFileList({
    $core.Iterable<KeyFile>? files,
    $core.int? freeBytes,
    $core.int? offset,
    $core.int? total,
  }) {
    final result = KeyFileList._();
    if (files != null) result.files.addAll(files);
    if (freeBytes != null) result.freeBytes = freeBytes;
    if (offset != null) result.offset = offset;
    if (total != null) result.total = total;
    return result;
  }

  KeyFileList._();

  factory KeyFileList.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      KeyFileList()..mergeFromBuffer(data, registry);
  factory KeyFileList.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      KeyFileList()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'KeyFileList',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: KeyFileList.$_createMessage)
    ..pPM<KeyFile>(1, _omitFieldNames ? '' : 'files',
        subBuilder: KeyFile.$_createMessage)
    ..aI(2, _omitFieldNames ? '' : 'freeBytes', fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'offset', fieldType: $pb.PbFieldType.OU3)
    ..aI(4, _omitFieldNames ? '' : 'total', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  KeyFileList clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  KeyFileList copyWith(void Function(KeyFileList) updates) =>
      super.copyWith((message) => updates(message as KeyFileList))
          as KeyFileList;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use KeyFileList() / KeyFileList.new instead')
  static KeyFileList create() => KeyFileList._();
  static $pb.GeneratedMessage $_createMessage() => KeyFileList._();
  @$core.override
  KeyFileList createEmptyInstance() => KeyFileList._();
  @$core.pragma('dart2js:noInline')
  static KeyFileList getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<KeyFileList>(
          KeyFileList.$_createMessage);
  static KeyFileList? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<KeyFile> get files => $_getList(0);

  @$pb.TagNumber(2)
  $core.int get freeBytes => $_getIZ(1);
  @$pb.TagNumber(2)
  set freeBytes($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFreeBytes() => $_has(1);
  @$pb.TagNumber(2)
  void clearFreeBytes() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get offset => $_getIZ(2);
  @$pb.TagNumber(3)
  set offset($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasOffset() => $_has(2);
  @$pb.TagNumber(3)
  void clearOffset() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get total => $_getIZ(3);
  @$pb.TagNumber(4)
  set total($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTotal() => $_has(3);
  @$pb.TagNumber(4)
  void clearTotal() => $_clearField(4);
}

class KeyFileDelete extends $pb.GeneratedMessage {
  factory KeyFileDelete({
    $core.List<$core.int>? id,
  }) {
    final result = KeyFileDelete._();
    if (id != null) result.id = id;
    return result;
  }

  KeyFileDelete._();

  factory KeyFileDelete.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      KeyFileDelete()..mergeFromBuffer(data, registry);
  factory KeyFileDelete.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      KeyFileDelete()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'KeyFileDelete',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: KeyFileDelete.$_createMessage)
    ..a<$core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'id', $pb.PbFieldType.OY)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  KeyFileDelete clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  KeyFileDelete copyWith(void Function(KeyFileDelete) updates) =>
      super.copyWith((message) => updates(message as KeyFileDelete))
          as KeyFileDelete;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use KeyFileDelete() / KeyFileDelete.new instead')
  static KeyFileDelete create() => KeyFileDelete._();
  static $pb.GeneratedMessage $_createMessage() => KeyFileDelete._();
  @$core.override
  KeyFileDelete createEmptyInstance() => KeyFileDelete._();
  @$core.pragma('dart2js:noInline')
  static KeyFileDelete getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<KeyFileDelete>(
          KeyFileDelete.$_createMessage);
  static KeyFileDelete? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get id => $_getN(0);
  @$pb.TagNumber(1)
  set id($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);
}

class ProfileWrite extends $pb.GeneratedMessage {
  factory ProfileWrite({
    $core.int? id,
    $core.int? baseRevision,
    $core.bool? temporary,
  }) {
    final result = ProfileWrite._();
    if (id != null) result.id = id;
    if (baseRevision != null) result.baseRevision = baseRevision;
    if (temporary != null) result.temporary = temporary;
    return result;
  }

  ProfileWrite._();

  factory ProfileWrite.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ProfileWrite()..mergeFromBuffer(data, registry);
  factory ProfileWrite.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ProfileWrite()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ProfileWrite',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: ProfileWrite.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'id', fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'baseRevision',
        fieldType: $pb.PbFieldType.OU3)
    ..aOB(3, _omitFieldNames ? '' : 'temporary')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProfileWrite clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProfileWrite copyWith(void Function(ProfileWrite) updates) =>
      super.copyWith((message) => updates(message as ProfileWrite))
          as ProfileWrite;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ProfileWrite() / ProfileWrite.new instead')
  static ProfileWrite create() => ProfileWrite._();
  static $pb.GeneratedMessage $_createMessage() => ProfileWrite._();
  @$core.override
  ProfileWrite createEmptyInstance() => ProfileWrite._();
  @$core.pragma('dart2js:noInline')
  static ProfileWrite getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ProfileWrite>(
          ProfileWrite.$_createMessage);
  static ProfileWrite? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get id => $_getIZ(0);
  @$pb.TagNumber(1)
  set id($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  /// Revision that the host has read. Another one on the device is a conflict.
  @$pb.TagNumber(2)
  $core.int get baseRevision => $_getIZ(1);
  @$pb.TagNumber(2)
  set baseRevision($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasBaseRevision() => $_has(1);
  @$pb.TagNumber(2)
  void clearBaseRevision() => $_clearField(2);

  /// For the project of a demo or a tour: active at once, never stored, in no list, gone with the project.
  /// `id` and `base_revision` stay 0.
  @$pb.TagNumber(3)
  $core.bool get temporary => $_getBF(2);
  @$pb.TagNumber(3)
  set temporary($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTemporary() => $_has(2);
  @$pb.TagNumber(3)
  void clearTemporary() => $_clearField(3);
}

class CameraStill extends $pb.GeneratedMessage {
  factory CameraStill({
    $core.String? sourceId,
    $core.int? number,
  }) {
    final result = CameraStill._();
    if (sourceId != null) result.sourceId = sourceId;
    if (number != null) result.number = number;
    return result;
  }

  CameraStill._();

  factory CameraStill.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CameraStill()..mergeFromBuffer(data, registry);
  factory CameraStill.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CameraStill()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CameraStill',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: CameraStill.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sourceId')
    ..aI(2, _omitFieldNames ? '' : 'number', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CameraStill clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CameraStill copyWith(void Function(CameraStill) updates) =>
      super.copyWith((message) => updates(message as CameraStill))
          as CameraStill;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CameraStill() / CameraStill.new instead')
  static CameraStill create() => CameraStill._();
  static $pb.GeneratedMessage $_createMessage() => CameraStill._();
  @$core.override
  CameraStill createEmptyInstance() => CameraStill._();
  @$core.pragma('dart2js:noInline')
  static CameraStill getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<CameraStill>(
          CameraStill.$_createMessage);
  static CameraStill? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sourceId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sourceId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSourceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSourceId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get number => $_getIZ(1);
  @$pb.TagNumber(2)
  set number($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNumber() => $_has(1);
  @$pb.TagNumber(2)
  void clearNumber() => $_clearField(2);
}

class FirmwareImage extends $pb.GeneratedMessage {
  factory FirmwareImage({
    ModuleType? moduleType,
    $core.int? fwVersion,
    $core.List<$core.int>? signature,
    $core.int? oldestAllowed,
  }) {
    final result = FirmwareImage._();
    if (moduleType != null) result.moduleType = moduleType;
    if (fwVersion != null) result.fwVersion = fwVersion;
    if (signature != null) result.signature = signature;
    if (oldestAllowed != null) result.oldestAllowed = oldestAllowed;
    return result;
  }

  FirmwareImage._();

  factory FirmwareImage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FirmwareImage()..mergeFromBuffer(data, registry);
  factory FirmwareImage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FirmwareImage()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'FirmwareImage',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: FirmwareImage.$_createMessage)
    ..aE<ModuleType>(1, _omitFieldNames ? '' : 'moduleType',
        enumValues: ModuleType.values)
    ..aI(2, _omitFieldNames ? '' : 'fwVersion', fieldType: $pb.PbFieldType.OU3)
    ..a<$core.List<$core.int>>(
        3, _omitFieldNames ? '' : 'signature', $pb.PbFieldType.OY)
    ..aI(4, _omitFieldNames ? '' : 'oldestAllowed',
        fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FirmwareImage clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FirmwareImage copyWith(void Function(FirmwareImage) updates) =>
      super.copyWith((message) => updates(message as FirmwareImage))
          as FirmwareImage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use FirmwareImage() / FirmwareImage.new instead')
  static FirmwareImage create() => FirmwareImage._();
  static $pb.GeneratedMessage $_createMessage() => FirmwareImage._();
  @$core.override
  FirmwareImage createEmptyInstance() => FirmwareImage._();
  @$core.pragma('dart2js:noInline')
  static FirmwareImage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<FirmwareImage>(
          FirmwareImage.$_createMessage);
  static FirmwareImage? _defaultInstance;

  @$pb.TagNumber(1)
  ModuleType get moduleType => $_getN(0);
  @$pb.TagNumber(1)
  set moduleType(ModuleType value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasModuleType() => $_has(0);
  @$pb.TagNumber(1)
  void clearModuleType() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get fwVersion => $_getIZ(1);
  @$pb.TagNumber(2)
  set fwVersion($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFwVersion() => $_has(1);
  @$pb.TagNumber(2)
  void clearFwVersion() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.List<$core.int> get signature => $_getN(2);
  @$pb.TagNumber(3)
  set signature($core.List<$core.int> value) => $_setBytes(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSignature() => $_has(2);
  @$pb.TagNumber(3)
  void clearSignature() => $_clearField(3);

  /// Part of what is signed: from this version nobody goes back further than to that one.
  @$pb.TagNumber(4)
  $core.int get oldestAllowed => $_getIZ(3);
  @$pb.TagNumber(4)
  set oldestAllowed($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasOldestAllowed() => $_has(3);
  @$pb.TagNumber(4)
  void clearOldestAllowed() => $_clearField(4);
}

/// The content of the transfer is ReleaseNotes.
class FirmwareNotes extends $pb.GeneratedMessage {
  factory FirmwareNotes({
    $core.int? fwVersion,
    $core.List<$core.int>? signature,
    $core.int? oldestAllowed,
  }) {
    final result = FirmwareNotes._();
    if (fwVersion != null) result.fwVersion = fwVersion;
    if (signature != null) result.signature = signature;
    if (oldestAllowed != null) result.oldestAllowed = oldestAllowed;
    return result;
  }

  FirmwareNotes._();

  factory FirmwareNotes.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FirmwareNotes()..mergeFromBuffer(data, registry);
  factory FirmwareNotes.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FirmwareNotes()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'FirmwareNotes',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: FirmwareNotes.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'fwVersion', fieldType: $pb.PbFieldType.OU3)
    ..a<$core.List<$core.int>>(
        2, _omitFieldNames ? '' : 'signature', $pb.PbFieldType.OY)
    ..aI(3, _omitFieldNames ? '' : 'oldestAllowed',
        fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FirmwareNotes clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FirmwareNotes copyWith(void Function(FirmwareNotes) updates) =>
      super.copyWith((message) => updates(message as FirmwareNotes))
          as FirmwareNotes;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use FirmwareNotes() / FirmwareNotes.new instead')
  static FirmwareNotes create() => FirmwareNotes._();
  static $pb.GeneratedMessage $_createMessage() => FirmwareNotes._();
  @$core.override
  FirmwareNotes createEmptyInstance() => FirmwareNotes._();
  @$core.pragma('dart2js:noInline')
  static FirmwareNotes getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<FirmwareNotes>(
          FirmwareNotes.$_createMessage);
  static FirmwareNotes? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get fwVersion => $_getIZ(0);
  @$pb.TagNumber(1)
  set fwVersion($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasFwVersion() => $_has(0);
  @$pb.TagNumber(1)
  void clearFwVersion() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.List<$core.int> get signature => $_getN(1);
  @$pb.TagNumber(2)
  set signature($core.List<$core.int> value) => $_setBytes(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSignature() => $_has(1);
  @$pb.TagNumber(2)
  void clearSignature() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get oldestAllowed => $_getIZ(2);
  @$pb.TagNumber(3)
  set oldestAllowed($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasOldestAllowed() => $_has(2);
  @$pb.TagNumber(3)
  void clearOldestAllowed() => $_clearField(3);
}

enum TransferBegin_Content { keyFile, profile, still, firmware, notes, notSet }

class TransferBegin extends $pb.GeneratedMessage {
  factory TransferBegin({
    $core.int? transferId,
    $core.int? totalLength,
    $core.int? crc32,
    KeyFile? keyFile,
    ProfileWrite? profile,
    CameraStill? still,
    FirmwareImage? firmware,
    FirmwareNotes? notes,
  }) {
    final result = TransferBegin._();
    if (transferId != null) result.transferId = transferId;
    if (totalLength != null) result.totalLength = totalLength;
    if (crc32 != null) result.crc32 = crc32;
    if (keyFile != null) result.keyFile = keyFile;
    if (profile != null) result.profile = profile;
    if (still != null) result.still = still;
    if (firmware != null) result.firmware = firmware;
    if (notes != null) result.notes = notes;
    return result;
  }

  TransferBegin._();

  factory TransferBegin.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TransferBegin()..mergeFromBuffer(data, registry);
  factory TransferBegin.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TransferBegin()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, TransferBegin_Content>
      _TransferBegin_ContentByTag = {
    4: TransferBegin_Content.keyFile,
    5: TransferBegin_Content.profile,
    6: TransferBegin_Content.still,
    7: TransferBegin_Content.firmware,
    8: TransferBegin_Content.notes,
    0: TransferBegin_Content.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TransferBegin',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: TransferBegin.$_createMessage)
    ..oo(0, [4, 5, 6, 7, 8])
    ..aI(1, _omitFieldNames ? '' : 'transferId', fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'totalLength',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'crc32', fieldType: $pb.PbFieldType.OU3)
    ..aOM<KeyFile>(4, _omitFieldNames ? '' : 'keyFile',
        subBuilder: KeyFile.$_createMessage)
    ..aOM<ProfileWrite>(5, _omitFieldNames ? '' : 'profile',
        subBuilder: ProfileWrite.$_createMessage)
    ..aOM<CameraStill>(6, _omitFieldNames ? '' : 'still',
        subBuilder: CameraStill.$_createMessage)
    ..aOM<FirmwareImage>(7, _omitFieldNames ? '' : 'firmware',
        subBuilder: FirmwareImage.$_createMessage)
    ..aOM<FirmwareNotes>(8, _omitFieldNames ? '' : 'notes',
        subBuilder: FirmwareNotes.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TransferBegin clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TransferBegin copyWith(void Function(TransferBegin) updates) =>
      super.copyWith((message) => updates(message as TransferBegin))
          as TransferBegin;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use TransferBegin() / TransferBegin.new instead')
  static TransferBegin create() => TransferBegin._();
  static $pb.GeneratedMessage $_createMessage() => TransferBegin._();
  @$core.override
  TransferBegin createEmptyInstance() => TransferBegin._();
  @$core.pragma('dart2js:noInline')
  static TransferBegin getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TransferBegin>(
          TransferBegin.$_createMessage);
  static TransferBegin? _defaultInstance;

  @$pb.TagNumber(4)
  @$pb.TagNumber(5)
  @$pb.TagNumber(6)
  @$pb.TagNumber(7)
  @$pb.TagNumber(8)
  TransferBegin_Content whichContent() =>
      _TransferBegin_ContentByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(4)
  @$pb.TagNumber(5)
  @$pb.TagNumber(6)
  @$pb.TagNumber(7)
  @$pb.TagNumber(8)
  void clearContent() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  $core.int get transferId => $_getIZ(0);
  @$pb.TagNumber(1)
  set transferId($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTransferId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTransferId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get totalLength => $_getIZ(1);
  @$pb.TagNumber(2)
  set totalLength($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTotalLength() => $_has(1);
  @$pb.TagNumber(2)
  void clearTotalLength() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get crc32 => $_getIZ(2);
  @$pb.TagNumber(3)
  set crc32($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCrc32() => $_has(2);
  @$pb.TagNumber(3)
  void clearCrc32() => $_clearField(3);

  @$pb.TagNumber(4)
  KeyFile get keyFile => $_getN(3);
  @$pb.TagNumber(4)
  set keyFile(KeyFile value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasKeyFile() => $_has(3);
  @$pb.TagNumber(4)
  void clearKeyFile() => $_clearField(4);
  @$pb.TagNumber(4)
  KeyFile ensureKeyFile() => $_ensure(3);

  @$pb.TagNumber(5)
  ProfileWrite get profile => $_getN(4);
  @$pb.TagNumber(5)
  set profile(ProfileWrite value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasProfile() => $_has(4);
  @$pb.TagNumber(5)
  void clearProfile() => $_clearField(5);
  @$pb.TagNumber(5)
  ProfileWrite ensureProfile() => $_ensure(4);

  @$pb.TagNumber(6)
  CameraStill get still => $_getN(5);
  @$pb.TagNumber(6)
  set still(CameraStill value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasStill() => $_has(5);
  @$pb.TagNumber(6)
  void clearStill() => $_clearField(6);
  @$pb.TagNumber(6)
  CameraStill ensureStill() => $_ensure(5);

  @$pb.TagNumber(7)
  FirmwareImage get firmware => $_getN(6);
  @$pb.TagNumber(7)
  set firmware(FirmwareImage value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasFirmware() => $_has(6);
  @$pb.TagNumber(7)
  void clearFirmware() => $_clearField(7);
  @$pb.TagNumber(7)
  FirmwareImage ensureFirmware() => $_ensure(6);

  @$pb.TagNumber(8)
  FirmwareNotes get notes => $_getN(7);
  @$pb.TagNumber(8)
  set notes(FirmwareNotes value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasNotes() => $_has(7);
  @$pb.TagNumber(8)
  void clearNotes() => $_clearField(8);
  @$pb.TagNumber(8)
  FirmwareNotes ensureNotes() => $_ensure(7);
}

/// The receiver has everything below this offset. The sender keeps at most one
/// window of unconfirmed bytes on the way.
class TransferProgress extends $pb.GeneratedMessage {
  factory TransferProgress({
    $core.int? transferId,
    $core.int? received,
    $core.int? window,
  }) {
    final result = TransferProgress._();
    if (transferId != null) result.transferId = transferId;
    if (received != null) result.received = received;
    if (window != null) result.window = window;
    return result;
  }

  TransferProgress._();

  factory TransferProgress.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TransferProgress()..mergeFromBuffer(data, registry);
  factory TransferProgress.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TransferProgress()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TransferProgress',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: TransferProgress.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'transferId', fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'received', fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'window', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TransferProgress clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TransferProgress copyWith(void Function(TransferProgress) updates) =>
      super.copyWith((message) => updates(message as TransferProgress))
          as TransferProgress;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use TransferProgress() / TransferProgress.new instead')
  static TransferProgress create() => TransferProgress._();
  static $pb.GeneratedMessage $_createMessage() => TransferProgress._();
  @$core.override
  TransferProgress createEmptyInstance() => TransferProgress._();
  @$core.pragma('dart2js:noInline')
  static TransferProgress getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TransferProgress>(
          TransferProgress.$_createMessage);
  static TransferProgress? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get transferId => $_getIZ(0);
  @$pb.TagNumber(1)
  set transferId($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTransferId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTransferId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get received => $_getIZ(1);
  @$pb.TagNumber(2)
  set received($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasReceived() => $_has(1);
  @$pb.TagNumber(2)
  void clearReceived() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get window => $_getIZ(2);
  @$pb.TagNumber(3)
  set window($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasWindow() => $_has(2);
  @$pb.TagNumber(3)
  void clearWindow() => $_clearField(3);
}

class TransferEnd extends $pb.GeneratedMessage {
  factory TransferEnd({
    $core.int? transferId,
    ResultCode? code,
  }) {
    final result = TransferEnd._();
    if (transferId != null) result.transferId = transferId;
    if (code != null) result.code = code;
    return result;
  }

  TransferEnd._();

  factory TransferEnd.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TransferEnd()..mergeFromBuffer(data, registry);
  factory TransferEnd.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TransferEnd()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TransferEnd',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: TransferEnd.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'transferId', fieldType: $pb.PbFieldType.OU3)
    ..aE<ResultCode>(2, _omitFieldNames ? '' : 'code',
        enumValues: ResultCode.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TransferEnd clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TransferEnd copyWith(void Function(TransferEnd) updates) =>
      super.copyWith((message) => updates(message as TransferEnd))
          as TransferEnd;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use TransferEnd() / TransferEnd.new instead')
  static TransferEnd create() => TransferEnd._();
  static $pb.GeneratedMessage $_createMessage() => TransferEnd._();
  @$core.override
  TransferEnd createEmptyInstance() => TransferEnd._();
  @$core.pragma('dart2js:noInline')
  static TransferEnd getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TransferEnd>(
          TransferEnd.$_createMessage);
  static TransferEnd? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get transferId => $_getIZ(0);
  @$pb.TagNumber(1)
  set transferId($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTransferId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTransferId() => $_clearField(1);

  @$pb.TagNumber(2)
  ResultCode get code => $_getN(1);
  @$pb.TagNumber(2)
  set code(ResultCode value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasCode() => $_has(1);
  @$pb.TagNumber(2)
  void clearCode() => $_clearField(2);
}

class FirmwareInstall extends $pb.GeneratedMessage {
  factory FirmwareInstall({
    $core.List<$core.int>? moduleUid,
    $core.int? fwVersion,
  }) {
    final result = FirmwareInstall._();
    if (moduleUid != null) result.moduleUid = moduleUid;
    if (fwVersion != null) result.fwVersion = fwVersion;
    return result;
  }

  FirmwareInstall._();

  factory FirmwareInstall.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FirmwareInstall()..mergeFromBuffer(data, registry);
  factory FirmwareInstall.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FirmwareInstall()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'FirmwareInstall',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: FirmwareInstall.$_createMessage)
    ..a<$core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'moduleUid', $pb.PbFieldType.OY)
    ..aI(2, _omitFieldNames ? '' : 'fwVersion', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FirmwareInstall clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FirmwareInstall copyWith(void Function(FirmwareInstall) updates) =>
      super.copyWith((message) => updates(message as FirmwareInstall))
          as FirmwareInstall;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use FirmwareInstall() / FirmwareInstall.new instead')
  static FirmwareInstall create() => FirmwareInstall._();
  static $pb.GeneratedMessage $_createMessage() => FirmwareInstall._();
  @$core.override
  FirmwareInstall createEmptyInstance() => FirmwareInstall._();
  @$core.pragma('dart2js:noInline')
  static FirmwareInstall getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<FirmwareInstall>(
          FirmwareInstall.$_createMessage);
  static FirmwareInstall? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get moduleUid => $_getN(0);
  @$pb.TagNumber(1)
  set moduleUid($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasModuleUid() => $_has(0);
  @$pb.TagNumber(1)
  void clearModuleUid() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get fwVersion => $_getIZ(1);
  @$pb.TagNumber(2)
  set fwVersion($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFwVersion() => $_has(1);
  @$pb.TagNumber(2)
  void clearFwVersion() => $_clearField(2);
}

class FirmwareStatus extends $pb.GeneratedMessage {
  factory FirmwareStatus({
    $core.List<$core.int>? moduleUid,
    UpdateState? state,
    $core.int? percent,
    $core.int? fwVersion,
  }) {
    final result = FirmwareStatus._();
    if (moduleUid != null) result.moduleUid = moduleUid;
    if (state != null) result.state = state;
    if (percent != null) result.percent = percent;
    if (fwVersion != null) result.fwVersion = fwVersion;
    return result;
  }

  FirmwareStatus._();

  factory FirmwareStatus.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FirmwareStatus()..mergeFromBuffer(data, registry);
  factory FirmwareStatus.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FirmwareStatus()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'FirmwareStatus',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: FirmwareStatus.$_createMessage)
    ..a<$core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'moduleUid', $pb.PbFieldType.OY)
    ..aE<UpdateState>(2, _omitFieldNames ? '' : 'state',
        enumValues: UpdateState.values)
    ..aI(3, _omitFieldNames ? '' : 'percent', fieldType: $pb.PbFieldType.OU3)
    ..aI(4, _omitFieldNames ? '' : 'fwVersion', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FirmwareStatus clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FirmwareStatus copyWith(void Function(FirmwareStatus) updates) =>
      super.copyWith((message) => updates(message as FirmwareStatus))
          as FirmwareStatus;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use FirmwareStatus() / FirmwareStatus.new instead')
  static FirmwareStatus create() => FirmwareStatus._();
  static $pb.GeneratedMessage $_createMessage() => FirmwareStatus._();
  @$core.override
  FirmwareStatus createEmptyInstance() => FirmwareStatus._();
  @$core.pragma('dart2js:noInline')
  static FirmwareStatus getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<FirmwareStatus>(
          FirmwareStatus.$_createMessage);
  static FirmwareStatus? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get moduleUid => $_getN(0);
  @$pb.TagNumber(1)
  set moduleUid($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasModuleUid() => $_has(0);
  @$pb.TagNumber(1)
  void clearModuleUid() => $_clearField(1);

  @$pb.TagNumber(2)
  UpdateState get state => $_getN(1);
  @$pb.TagNumber(2)
  set state(UpdateState value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasState() => $_has(1);
  @$pb.TagNumber(2)
  void clearState() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get percent => $_getIZ(2);
  @$pb.TagNumber(3)
  set percent($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPercent() => $_has(2);
  @$pb.TagNumber(3)
  void clearPercent() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get fwVersion => $_getIZ(3);
  @$pb.TagNumber(4)
  set fwVersion($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasFwVersion() => $_has(3);
  @$pb.TagNumber(4)
  void clearFwVersion() => $_clearField(4);
}

class ReleaseNote extends $pb.GeneratedMessage {
  factory ReleaseNote({
    $core.String? titlePl,
    $core.String? titleEn,
    $core.String? textPl,
    $core.String? textEn,
    TourTopic? show,
  }) {
    final result = ReleaseNote._();
    if (titlePl != null) result.titlePl = titlePl;
    if (titleEn != null) result.titleEn = titleEn;
    if (textPl != null) result.textPl = textPl;
    if (textEn != null) result.textEn = textEn;
    if (show != null) result.show = show;
    return result;
  }

  ReleaseNote._();

  factory ReleaseNote.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReleaseNote()..mergeFromBuffer(data, registry);
  factory ReleaseNote.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReleaseNote()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ReleaseNote',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: ReleaseNote.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'titlePl')
    ..aOS(2, _omitFieldNames ? '' : 'titleEn')
    ..aOS(3, _omitFieldNames ? '' : 'textPl')
    ..aOS(4, _omitFieldNames ? '' : 'textEn')
    ..aE<TourTopic>(5, _omitFieldNames ? '' : 'show',
        enumValues: TourTopic.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReleaseNote clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReleaseNote copyWith(void Function(ReleaseNote) updates) =>
      super.copyWith((message) => updates(message as ReleaseNote))
          as ReleaseNote;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ReleaseNote() / ReleaseNote.new instead')
  static ReleaseNote create() => ReleaseNote._();
  static $pb.GeneratedMessage $_createMessage() => ReleaseNote._();
  @$core.override
  ReleaseNote createEmptyInstance() => ReleaseNote._();
  @$core.pragma('dart2js:noInline')
  static ReleaseNote getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ReleaseNote>(
          ReleaseNote.$_createMessage);
  static ReleaseNote? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get titlePl => $_getSZ(0);
  @$pb.TagNumber(1)
  set titlePl($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTitlePl() => $_has(0);
  @$pb.TagNumber(1)
  void clearTitlePl() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get titleEn => $_getSZ(1);
  @$pb.TagNumber(2)
  set titleEn($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTitleEn() => $_has(1);
  @$pb.TagNumber(2)
  void clearTitleEn() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get textPl => $_getSZ(2);
  @$pb.TagNumber(3)
  set textPl($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTextPl() => $_has(2);
  @$pb.TagNumber(3)
  void clearTextPl() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get textEn => $_getSZ(3);
  @$pb.TagNumber(4)
  set textEn($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTextEn() => $_has(3);
  @$pb.TagNumber(4)
  void clearTextEn() => $_clearField(4);

  /// The device can show this function: the topic of the tour.
  @$pb.TagNumber(5)
  TourTopic get show => $_getN(4);
  @$pb.TagNumber(5)
  set show(TourTopic value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasShow() => $_has(4);
  @$pb.TagNumber(5)
  void clearShow() => $_clearField(5);
}

/// Not a member of CommanderMessage: it travels as the content of a transfer.
class ReleaseNotes extends $pb.GeneratedMessage {
  factory ReleaseNotes({
    $core.int? fwVersion,
    $core.int? released,
    $core.int? oldestAllowed,
    $core.Iterable<ReleaseNote>? notes,
  }) {
    final result = ReleaseNotes._();
    if (fwVersion != null) result.fwVersion = fwVersion;
    if (released != null) result.released = released;
    if (oldestAllowed != null) result.oldestAllowed = oldestAllowed;
    if (notes != null) result.notes.addAll(notes);
    return result;
  }

  ReleaseNotes._();

  factory ReleaseNotes.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReleaseNotes()..mergeFromBuffer(data, registry);
  factory ReleaseNotes.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReleaseNotes()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ReleaseNotes',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: ReleaseNotes.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'fwVersion', fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'released', fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'oldestAllowed',
        fieldType: $pb.PbFieldType.OU3)
    ..pPM<ReleaseNote>(4, _omitFieldNames ? '' : 'notes',
        subBuilder: ReleaseNote.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReleaseNotes clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReleaseNotes copyWith(void Function(ReleaseNotes) updates) =>
      super.copyWith((message) => updates(message as ReleaseNotes))
          as ReleaseNotes;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ReleaseNotes() / ReleaseNotes.new instead')
  static ReleaseNotes create() => ReleaseNotes._();
  static $pb.GeneratedMessage $_createMessage() => ReleaseNotes._();
  @$core.override
  ReleaseNotes createEmptyInstance() => ReleaseNotes._();
  @$core.pragma('dart2js:noInline')
  static ReleaseNotes getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ReleaseNotes>(
          ReleaseNotes.$_createMessage);
  static ReleaseNotes? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get fwVersion => $_getIZ(0);
  @$pb.TagNumber(1)
  set fwVersion($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasFwVersion() => $_has(0);
  @$pb.TagNumber(1)
  void clearFwVersion() => $_clearField(1);

  /// Unix time in seconds
  @$pb.TagNumber(2)
  $core.int get released => $_getIZ(1);
  @$pb.TagNumber(2)
  set released($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasReleased() => $_has(1);
  @$pb.TagNumber(2)
  void clearReleased() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get oldestAllowed => $_getIZ(2);
  @$pb.TagNumber(3)
  set oldestAllowed($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasOldestAllowed() => $_has(2);
  @$pb.TagNumber(3)
  void clearOldestAllowed() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbList<ReleaseNote> get notes => $_getList(3);
}

/// The host has a newer version. The screen of the device tells it and asks; the notes come before, as a transfer.
class FirmwareOffer extends $pb.GeneratedMessage {
  factory FirmwareOffer({
    $core.int? fwVersion,
    $core.int? durationS,
    $core.int? moduleCount,
    $core.String? hostName,
  }) {
    final result = FirmwareOffer._();
    if (fwVersion != null) result.fwVersion = fwVersion;
    if (durationS != null) result.durationS = durationS;
    if (moduleCount != null) result.moduleCount = moduleCount;
    if (hostName != null) result.hostName = hostName;
    return result;
  }

  FirmwareOffer._();

  factory FirmwareOffer.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FirmwareOffer()..mergeFromBuffer(data, registry);
  factory FirmwareOffer.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FirmwareOffer()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'FirmwareOffer',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: FirmwareOffer.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'fwVersion', fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'durationS', fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'moduleCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aOS(4, _omitFieldNames ? '' : 'hostName')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FirmwareOffer clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FirmwareOffer copyWith(void Function(FirmwareOffer) updates) =>
      super.copyWith((message) => updates(message as FirmwareOffer))
          as FirmwareOffer;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use FirmwareOffer() / FirmwareOffer.new instead')
  static FirmwareOffer create() => FirmwareOffer._();
  static $pb.GeneratedMessage $_createMessage() => FirmwareOffer._();
  @$core.override
  FirmwareOffer createEmptyInstance() => FirmwareOffer._();
  @$core.pragma('dart2js:noInline')
  static FirmwareOffer getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<FirmwareOffer>(
          FirmwareOffer.$_createMessage);
  static FirmwareOffer? _defaultInstance;

  /// 0 takes the offer back.
  @$pb.TagNumber(1)
  $core.int get fwVersion => $_getIZ(0);
  @$pb.TagNumber(1)
  set fwVersion($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasFwVersion() => $_has(0);
  @$pb.TagNumber(1)
  void clearFwVersion() => $_clearField(1);

  /// How long the whole update will take, and for how many modules.
  @$pb.TagNumber(2)
  $core.int get durationS => $_getIZ(1);
  @$pb.TagNumber(2)
  set durationS($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDurationS() => $_has(1);
  @$pb.TagNumber(2)
  void clearDurationS() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get moduleCount => $_getIZ(2);
  @$pb.TagNumber(3)
  set moduleCount($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasModuleCount() => $_has(2);
  @$pb.TagNumber(3)
  void clearModuleCount() => $_clearField(3);

  /// Who has the file, as the user knows it.
  @$pb.TagNumber(4)
  $core.String get hostName => $_getSZ(3);
  @$pb.TagNumber(4)
  set hostName($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasHostName() => $_has(3);
  @$pb.TagNumber(4)
  void clearHostName() => $_clearField(4);
}

/// What the user has chosen on the device. After `accepted` the host begins the update.
class FirmwareAnswer extends $pb.GeneratedMessage {
  factory FirmwareAnswer({
    $core.int? fwVersion,
    $core.bool? accepted,
  }) {
    final result = FirmwareAnswer._();
    if (fwVersion != null) result.fwVersion = fwVersion;
    if (accepted != null) result.accepted = accepted;
    return result;
  }

  FirmwareAnswer._();

  factory FirmwareAnswer.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FirmwareAnswer()..mergeFromBuffer(data, registry);
  factory FirmwareAnswer.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FirmwareAnswer()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'FirmwareAnswer',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: FirmwareAnswer.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'fwVersion', fieldType: $pb.PbFieldType.OU3)
    ..aOB(2, _omitFieldNames ? '' : 'accepted')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FirmwareAnswer clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FirmwareAnswer copyWith(void Function(FirmwareAnswer) updates) =>
      super.copyWith((message) => updates(message as FirmwareAnswer))
          as FirmwareAnswer;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use FirmwareAnswer() / FirmwareAnswer.new instead')
  static FirmwareAnswer create() => FirmwareAnswer._();
  static $pb.GeneratedMessage $_createMessage() => FirmwareAnswer._();
  @$core.override
  FirmwareAnswer createEmptyInstance() => FirmwareAnswer._();
  @$core.pragma('dart2js:noInline')
  static FirmwareAnswer getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<FirmwareAnswer>(
          FirmwareAnswer.$_createMessage);
  static FirmwareAnswer? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get fwVersion => $_getIZ(0);
  @$pb.TagNumber(1)
  set fwVersion($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasFwVersion() => $_has(0);
  @$pb.TagNumber(1)
  void clearFwVersion() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get accepted => $_getBF(1);
  @$pb.TagNumber(2)
  set accepted($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAccepted() => $_has(1);
  @$pb.TagNumber(2)
  void clearAccepted() => $_clearField(2);
}

/// Starts the core with the program that it had before: Versions says which one. NOT_FOUND: there is none. TOO_OLD: older than
/// the oldest allowed one. After OK the device restarts.
class FirmwareGoBack extends $pb.GeneratedMessage {
  factory FirmwareGoBack() => FirmwareGoBack._();

  FirmwareGoBack._();

  factory FirmwareGoBack.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FirmwareGoBack()..mergeFromBuffer(data, registry);
  factory FirmwareGoBack.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FirmwareGoBack()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'FirmwareGoBack',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: FirmwareGoBack.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FirmwareGoBack clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FirmwareGoBack copyWith(void Function(FirmwareGoBack) updates) =>
      super.copyWith((message) => updates(message as FirmwareGoBack))
          as FirmwareGoBack;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use FirmwareGoBack() / FirmwareGoBack.new instead')
  static FirmwareGoBack create() => FirmwareGoBack._();
  static $pb.GeneratedMessage $_createMessage() => FirmwareGoBack._();
  @$core.override
  FirmwareGoBack createEmptyInstance() => FirmwareGoBack._();
  @$core.pragma('dart2js:noInline')
  static FirmwareGoBack getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<FirmwareGoBack>(
          FirmwareGoBack.$_createMessage);
  static FirmwareGoBack? _defaultInstance;
}

class PowerContract extends $pb.GeneratedMessage {
  factory PowerContract({
    $core.int? millivolts,
    $core.int? milliamps,
  }) {
    final result = PowerContract._();
    if (millivolts != null) result.millivolts = millivolts;
    if (milliamps != null) result.milliamps = milliamps;
    return result;
  }

  PowerContract._();

  factory PowerContract.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PowerContract()..mergeFromBuffer(data, registry);
  factory PowerContract.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PowerContract()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PowerContract',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: PowerContract.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'millivolts', fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'milliamps', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PowerContract clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PowerContract copyWith(void Function(PowerContract) updates) =>
      super.copyWith((message) => updates(message as PowerContract))
          as PowerContract;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PowerContract() / PowerContract.new instead')
  static PowerContract create() => PowerContract._();
  static $pb.GeneratedMessage $_createMessage() => PowerContract._();
  @$core.override
  PowerContract createEmptyInstance() => PowerContract._();
  @$core.pragma('dart2js:noInline')
  static PowerContract getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PowerContract>(
          PowerContract.$_createMessage);
  static PowerContract? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get millivolts => $_getIZ(0);
  @$pb.TagNumber(1)
  set millivolts($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasMillivolts() => $_has(0);
  @$pb.TagNumber(1)
  void clearMillivolts() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get milliamps => $_getIZ(1);
  @$pb.TagNumber(2)
  set milliamps($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMilliamps() => $_has(1);
  @$pb.TagNumber(2)
  void clearMilliamps() => $_clearField(2);
}

class EdgePower extends $pb.GeneratedMessage {
  factory EdgePower({
    Edge? edge,
    $core.bool? enabled,
    $core.int? budgetPercent,
  }) {
    final result = EdgePower._();
    if (edge != null) result.edge = edge;
    if (enabled != null) result.enabled = enabled;
    if (budgetPercent != null) result.budgetPercent = budgetPercent;
    return result;
  }

  EdgePower._();

  factory EdgePower.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EdgePower()..mergeFromBuffer(data, registry);
  factory EdgePower.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EdgePower()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'EdgePower',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: EdgePower.$_createMessage)
    ..aE<Edge>(1, _omitFieldNames ? '' : 'edge', enumValues: Edge.values)
    ..aOB(2, _omitFieldNames ? '' : 'enabled')
    ..aI(3, _omitFieldNames ? '' : 'budgetPercent',
        fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EdgePower clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EdgePower copyWith(void Function(EdgePower) updates) =>
      super.copyWith((message) => updates(message as EdgePower)) as EdgePower;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use EdgePower() / EdgePower.new instead')
  static EdgePower create() => EdgePower._();
  static $pb.GeneratedMessage $_createMessage() => EdgePower._();
  @$core.override
  EdgePower createEmptyInstance() => EdgePower._();
  @$core.pragma('dart2js:noInline')
  static EdgePower getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<EdgePower>(EdgePower.$_createMessage);
  static EdgePower? _defaultInstance;

  @$pb.TagNumber(1)
  Edge get edge => $_getN(0);
  @$pb.TagNumber(1)
  set edge(Edge value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasEdge() => $_has(0);
  @$pb.TagNumber(1)
  void clearEdge() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get enabled => $_getBF(1);
  @$pb.TagNumber(2)
  set enabled($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasEnabled() => $_has(1);
  @$pb.TagNumber(2)
  void clearEnabled() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get budgetPercent => $_getIZ(2);
  @$pb.TagNumber(3)
  set budgetPercent($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasBudgetPercent() => $_has(2);
  @$pb.TagNumber(3)
  void clearBudgetPercent() => $_clearField(3);
}

class PowerStatus extends $pb.GeneratedMessage {
  factory PowerStatus({
    PowerState? state,
    PortKind? port,
    PowerContract? contract,
    $core.int? minSupplyWatts,
    $core.Iterable<EdgePower>? edges,
  }) {
    final result = PowerStatus._();
    if (state != null) result.state = state;
    if (port != null) result.port = port;
    if (contract != null) result.contract = contract;
    if (minSupplyWatts != null) result.minSupplyWatts = minSupplyWatts;
    if (edges != null) result.edges.addAll(edges);
    return result;
  }

  PowerStatus._();

  factory PowerStatus.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PowerStatus()..mergeFromBuffer(data, registry);
  factory PowerStatus.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PowerStatus()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PowerStatus',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: PowerStatus.$_createMessage)
    ..aE<PowerState>(1, _omitFieldNames ? '' : 'state',
        enumValues: PowerState.values)
    ..aE<PortKind>(2, _omitFieldNames ? '' : 'port',
        enumValues: PortKind.values)
    ..aOM<PowerContract>(3, _omitFieldNames ? '' : 'contract',
        subBuilder: PowerContract.$_createMessage)
    ..aI(4, _omitFieldNames ? '' : 'minSupplyWatts',
        fieldType: $pb.PbFieldType.OU3)
    ..pPM<EdgePower>(5, _omitFieldNames ? '' : 'edges',
        subBuilder: EdgePower.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PowerStatus clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PowerStatus copyWith(void Function(PowerStatus) updates) =>
      super.copyWith((message) => updates(message as PowerStatus))
          as PowerStatus;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PowerStatus() / PowerStatus.new instead')
  static PowerStatus create() => PowerStatus._();
  static $pb.GeneratedMessage $_createMessage() => PowerStatus._();
  @$core.override
  PowerStatus createEmptyInstance() => PowerStatus._();
  @$core.pragma('dart2js:noInline')
  static PowerStatus getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PowerStatus>(
          PowerStatus.$_createMessage);
  static PowerStatus? _defaultInstance;

  @$pb.TagNumber(1)
  PowerState get state => $_getN(0);
  @$pb.TagNumber(1)
  set state(PowerState value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasState() => $_has(0);
  @$pb.TagNumber(1)
  void clearState() => $_clearField(1);

  @$pb.TagNumber(2)
  PortKind get port => $_getN(1);
  @$pb.TagNumber(2)
  set port(PortKind value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasPort() => $_has(1);
  @$pb.TagNumber(2)
  void clearPort() => $_clearField(2);

  @$pb.TagNumber(3)
  PowerContract get contract => $_getN(2);
  @$pb.TagNumber(3)
  set contract(PowerContract value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasContract() => $_has(2);
  @$pb.TagNumber(3)
  void clearContract() => $_clearField(3);
  @$pb.TagNumber(3)
  PowerContract ensureContract() => $_ensure(2);

  @$pb.TagNumber(4)
  $core.int get minSupplyWatts => $_getIZ(3);
  @$pb.TagNumber(4)
  set minSupplyWatts($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasMinSupplyWatts() => $_has(3);
  @$pb.TagNumber(4)
  void clearMinSupplyWatts() => $_clearField(4);

  @$pb.TagNumber(5)
  $pb.PbList<EdgePower> get edges => $_getList(4);
}

class BatteryStatus extends $pb.GeneratedMessage {
  factory BatteryStatus({
    $core.List<$core.int>? moduleUid,
    $core.int? percent,
    BatteryState? state,
    $core.int? etaMinutes,
    ChargeSpeed? chargeSpeed,
  }) {
    final result = BatteryStatus._();
    if (moduleUid != null) result.moduleUid = moduleUid;
    if (percent != null) result.percent = percent;
    if (state != null) result.state = state;
    if (etaMinutes != null) result.etaMinutes = etaMinutes;
    if (chargeSpeed != null) result.chargeSpeed = chargeSpeed;
    return result;
  }

  BatteryStatus._();

  factory BatteryStatus.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BatteryStatus()..mergeFromBuffer(data, registry);
  factory BatteryStatus.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BatteryStatus()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BatteryStatus',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: BatteryStatus.$_createMessage)
    ..a<$core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'moduleUid', $pb.PbFieldType.OY)
    ..aI(2, _omitFieldNames ? '' : 'percent', fieldType: $pb.PbFieldType.OU3)
    ..aE<BatteryState>(3, _omitFieldNames ? '' : 'state',
        enumValues: BatteryState.values)
    ..aI(4, _omitFieldNames ? '' : 'etaMinutes', fieldType: $pb.PbFieldType.OU3)
    ..aE<ChargeSpeed>(5, _omitFieldNames ? '' : 'chargeSpeed',
        enumValues: ChargeSpeed.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BatteryStatus clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BatteryStatus copyWith(void Function(BatteryStatus) updates) =>
      super.copyWith((message) => updates(message as BatteryStatus))
          as BatteryStatus;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use BatteryStatus() / BatteryStatus.new instead')
  static BatteryStatus create() => BatteryStatus._();
  static $pb.GeneratedMessage $_createMessage() => BatteryStatus._();
  @$core.override
  BatteryStatus createEmptyInstance() => BatteryStatus._();
  @$core.pragma('dart2js:noInline')
  static BatteryStatus getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<BatteryStatus>(
          BatteryStatus.$_createMessage);
  static BatteryStatus? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get moduleUid => $_getN(0);
  @$pb.TagNumber(1)
  set moduleUid($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasModuleUid() => $_has(0);
  @$pb.TagNumber(1)
  void clearModuleUid() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get percent => $_getIZ(1);
  @$pb.TagNumber(2)
  set percent($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPercent() => $_has(1);
  @$pb.TagNumber(2)
  void clearPercent() => $_clearField(2);

  @$pb.TagNumber(3)
  BatteryState get state => $_getN(2);
  @$pb.TagNumber(3)
  set state(BatteryState value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasState() => $_has(2);
  @$pb.TagNumber(3)
  void clearState() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get etaMinutes => $_getIZ(3);
  @$pb.TagNumber(4)
  set etaMinutes($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasEtaMinutes() => $_has(3);
  @$pb.TagNumber(4)
  void clearEtaMinutes() => $_clearField(4);

  @$pb.TagNumber(5)
  ChargeSpeed get chargeSpeed => $_getN(4);
  @$pb.TagNumber(5)
  set chargeSpeed(ChargeSpeed value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasChargeSpeed() => $_has(4);
  @$pb.TagNumber(5)
  void clearChargeSpeed() => $_clearField(5);
}

/// Only the fields that are present are written. The device answers with all of them.
class Settings extends $pb.GeneratedMessage {
  factory Settings({
    $core.int? brightnessPercent,
    $core.bool? brightnessAuto,
    $core.bool? sounds,
    Language? language,
    $core.bool? deckFullCharge,
    $core.int? deckSleepMinutes,
    $core.bool? rawMeasurements,
    $core.String? deviceName,
    Theme? theme,
    DeckIdle? deckIdle,
    $core.int? deckIdleMinutes,
    $core.bool? deckShowsPercent,
    $core.bool? deckShowsTime,
    $core.bool? deckShowsSpeed,
    StartStyle? startStyle,
    DeckStart? deckStart,
    $core.bool? faderSweep,
    StartSound? startSound,
    DemoContent? demoContent,
    $core.bool? demoSound,
    $core.bool? hints,
    $core.bool? reduceMotion,
    KeyCaptions? keyCaptions,
    $core.int? brightnessSensitivity,
  }) {
    final result = Settings._();
    if (brightnessPercent != null) result.brightnessPercent = brightnessPercent;
    if (brightnessAuto != null) result.brightnessAuto = brightnessAuto;
    if (sounds != null) result.sounds = sounds;
    if (language != null) result.language = language;
    if (deckFullCharge != null) result.deckFullCharge = deckFullCharge;
    if (deckSleepMinutes != null) result.deckSleepMinutes = deckSleepMinutes;
    if (rawMeasurements != null) result.rawMeasurements = rawMeasurements;
    if (deviceName != null) result.deviceName = deviceName;
    if (theme != null) result.theme = theme;
    if (deckIdle != null) result.deckIdle = deckIdle;
    if (deckIdleMinutes != null) result.deckIdleMinutes = deckIdleMinutes;
    if (deckShowsPercent != null) result.deckShowsPercent = deckShowsPercent;
    if (deckShowsTime != null) result.deckShowsTime = deckShowsTime;
    if (deckShowsSpeed != null) result.deckShowsSpeed = deckShowsSpeed;
    if (startStyle != null) result.startStyle = startStyle;
    if (deckStart != null) result.deckStart = deckStart;
    if (faderSweep != null) result.faderSweep = faderSweep;
    if (startSound != null) result.startSound = startSound;
    if (demoContent != null) result.demoContent = demoContent;
    if (demoSound != null) result.demoSound = demoSound;
    if (hints != null) result.hints = hints;
    if (reduceMotion != null) result.reduceMotion = reduceMotion;
    if (keyCaptions != null) result.keyCaptions = keyCaptions;
    if (brightnessSensitivity != null)
      result.brightnessSensitivity = brightnessSensitivity;
    return result;
  }

  Settings._();

  factory Settings.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Settings()..mergeFromBuffer(data, registry);
  factory Settings.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Settings()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Settings',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: Settings.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'brightnessPercent',
        fieldType: $pb.PbFieldType.OU3)
    ..aOB(2, _omitFieldNames ? '' : 'brightnessAuto')
    ..aOB(3, _omitFieldNames ? '' : 'sounds')
    ..aE<Language>(4, _omitFieldNames ? '' : 'language',
        enumValues: Language.values)
    ..aOB(5, _omitFieldNames ? '' : 'deckFullCharge')
    ..aI(6, _omitFieldNames ? '' : 'deckSleepMinutes',
        fieldType: $pb.PbFieldType.OU3)
    ..aOB(7, _omitFieldNames ? '' : 'rawMeasurements')
    ..aOS(8, _omitFieldNames ? '' : 'deviceName')
    ..aE<Theme>(9, _omitFieldNames ? '' : 'theme', enumValues: Theme.values)
    ..aE<DeckIdle>(10, _omitFieldNames ? '' : 'deckIdle',
        enumValues: DeckIdle.values)
    ..aI(11, _omitFieldNames ? '' : 'deckIdleMinutes',
        fieldType: $pb.PbFieldType.OU3)
    ..aOB(12, _omitFieldNames ? '' : 'deckShowsPercent')
    ..aOB(13, _omitFieldNames ? '' : 'deckShowsTime')
    ..aOB(14, _omitFieldNames ? '' : 'deckShowsSpeed')
    ..aE<StartStyle>(15, _omitFieldNames ? '' : 'startStyle',
        enumValues: StartStyle.values)
    ..aE<DeckStart>(16, _omitFieldNames ? '' : 'deckStart',
        enumValues: DeckStart.values)
    ..aOB(17, _omitFieldNames ? '' : 'faderSweep')
    ..aE<StartSound>(18, _omitFieldNames ? '' : 'startSound',
        enumValues: StartSound.values)
    ..aE<DemoContent>(20, _omitFieldNames ? '' : 'demoContent',
        enumValues: DemoContent.values)
    ..aOB(21, _omitFieldNames ? '' : 'demoSound')
    ..aOB(22, _omitFieldNames ? '' : 'hints')
    ..aOB(23, _omitFieldNames ? '' : 'reduceMotion')
    ..aE<KeyCaptions>(24, _omitFieldNames ? '' : 'keyCaptions',
        enumValues: KeyCaptions.values)
    ..aI(25, _omitFieldNames ? '' : 'brightnessSensitivity',
        fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Settings clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Settings copyWith(void Function(Settings) updates) =>
      super.copyWith((message) => updates(message as Settings)) as Settings;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Settings() / Settings.new instead')
  static Settings create() => Settings._();
  static $pb.GeneratedMessage $_createMessage() => Settings._();
  @$core.override
  Settings createEmptyInstance() => Settings._();
  @$core.pragma('dart2js:noInline')
  static Settings getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Settings>(Settings.$_createMessage);
  static Settings? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get brightnessPercent => $_getIZ(0);
  @$pb.TagNumber(1)
  set brightnessPercent($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasBrightnessPercent() => $_has(0);
  @$pb.TagNumber(1)
  void clearBrightnessPercent() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get brightnessAuto => $_getBF(1);
  @$pb.TagNumber(2)
  set brightnessAuto($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasBrightnessAuto() => $_has(1);
  @$pb.TagNumber(2)
  void clearBrightnessAuto() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get sounds => $_getBF(2);
  @$pb.TagNumber(3)
  set sounds($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSounds() => $_has(2);
  @$pb.TagNumber(3)
  void clearSounds() => $_clearField(3);

  @$pb.TagNumber(4)
  Language get language => $_getN(3);
  @$pb.TagNumber(4)
  set language(Language value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasLanguage() => $_has(3);
  @$pb.TagNumber(4)
  void clearLanguage() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get deckFullCharge => $_getBF(4);
  @$pb.TagNumber(5)
  set deckFullCharge($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasDeckFullCharge() => $_has(4);
  @$pb.TagNumber(5)
  void clearDeckFullCharge() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get deckSleepMinutes => $_getIZ(5);
  @$pb.TagNumber(6)
  set deckSleepMinutes($core.int value) => $_setUnsignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasDeckSleepMinutes() => $_has(5);
  @$pb.TagNumber(6)
  void clearDeckSleepMinutes() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.bool get rawMeasurements => $_getBF(6);
  @$pb.TagNumber(7)
  set rawMeasurements($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasRawMeasurements() => $_has(6);
  @$pb.TagNumber(7)
  void clearRawMeasurements() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get deviceName => $_getSZ(7);
  @$pb.TagNumber(8)
  set deviceName($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasDeviceName() => $_has(7);
  @$pb.TagNumber(8)
  void clearDeviceName() => $_clearField(8);

  @$pb.TagNumber(9)
  Theme get theme => $_getN(8);
  @$pb.TagNumber(9)
  set theme(Theme value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasTheme() => $_has(8);
  @$pb.TagNumber(9)
  void clearTheme() => $_clearField(9);

  @$pb.TagNumber(10)
  DeckIdle get deckIdle => $_getN(9);
  @$pb.TagNumber(10)
  set deckIdle(DeckIdle value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasDeckIdle() => $_has(9);
  @$pb.TagNumber(10)
  void clearDeckIdle() => $_clearField(10);

  /// 0 = at once
  @$pb.TagNumber(11)
  $core.int get deckIdleMinutes => $_getIZ(10);
  @$pb.TagNumber(11)
  set deckIdleMinutes($core.int value) => $_setUnsignedInt32(10, value);
  @$pb.TagNumber(11)
  $core.bool hasDeckIdleMinutes() => $_has(10);
  @$pb.TagNumber(11)
  void clearDeckIdleMinutes() => $_clearField(11);

  /// On the keys of a deck without a host, next to its state
  @$pb.TagNumber(12)
  $core.bool get deckShowsPercent => $_getBF(11);
  @$pb.TagNumber(12)
  set deckShowsPercent($core.bool value) => $_setBool(11, value);
  @$pb.TagNumber(12)
  $core.bool hasDeckShowsPercent() => $_has(11);
  @$pb.TagNumber(12)
  void clearDeckShowsPercent() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.bool get deckShowsTime => $_getBF(12);
  @$pb.TagNumber(13)
  set deckShowsTime($core.bool value) => $_setBool(12, value);
  @$pb.TagNumber(13)
  $core.bool hasDeckShowsTime() => $_has(12);
  @$pb.TagNumber(13)
  void clearDeckShowsTime() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.bool get deckShowsSpeed => $_getBF(13);
  @$pb.TagNumber(14)
  set deckShowsSpeed($core.bool value) => $_setBool(13, value);
  @$pb.TagNumber(14)
  $core.bool hasDeckShowsSpeed() => $_has(13);
  @$pb.TagNumber(14)
  void clearDeckShowsSpeed() => $_clearField(14);

  @$pb.TagNumber(15)
  StartStyle get startStyle => $_getN(14);
  @$pb.TagNumber(15)
  set startStyle(StartStyle value) => $_setField(15, value);
  @$pb.TagNumber(15)
  $core.bool hasStartStyle() => $_has(14);
  @$pb.TagNumber(15)
  void clearStartStyle() => $_clearField(15);

  @$pb.TagNumber(16)
  DeckStart get deckStart => $_getN(15);
  @$pb.TagNumber(16)
  set deckStart(DeckStart value) => $_setField(16, value);
  @$pb.TagNumber(16)
  $core.bool hasDeckStart() => $_has(15);
  @$pb.TagNumber(16)
  void clearDeckStart() => $_clearField(16);

  /// The faders go up and down once after the start, with full power only.
  @$pb.TagNumber(17)
  $core.bool get faderSweep => $_getBF(16);
  @$pb.TagNumber(17)
  set faderSweep($core.bool value) => $_setBool(16, value);
  @$pb.TagNumber(17)
  $core.bool hasFaderSweep() => $_has(16);
  @$pb.TagNumber(17)
  void clearFaderSweep() => $_clearField(17);

  /// The device plays a sound that is written here.
  @$pb.TagNumber(18)
  StartSound get startSound => $_getN(17);
  @$pb.TagNumber(18)
  set startSound(StartSound value) => $_setField(18, value);
  @$pb.TagNumber(18)
  $core.bool hasStartSound() => $_has(17);
  @$pb.TagNumber(18)
  void clearStartSound() => $_clearField(18);

  /// What a demo plays when the keys start it, and whether the speaker takes part.
  @$pb.TagNumber(20)
  DemoContent get demoContent => $_getN(18);
  @$pb.TagNumber(20)
  set demoContent(DemoContent value) => $_setField(20, value);
  @$pb.TagNumber(20)
  $core.bool hasDemoContent() => $_has(18);
  @$pb.TagNumber(20)
  void clearDemoContent() => $_clearField(20);

  @$pb.TagNumber(21)
  $core.bool get demoSound => $_getBF(19);
  @$pb.TagNumber(21)
  set demoSound($core.bool value) => $_setBool(19, value);
  @$pb.TagNumber(21)
  $core.bool hasDemoSound() => $_has(19);
  @$pb.TagNumber(21)
  void clearDemoSound() => $_clearField(21);

  /// The tour of the first start and the cards of new modules.
  @$pb.TagNumber(22)
  $core.bool get hints => $_getBF(20);
  @$pb.TagNumber(22)
  set hints($core.bool value) => $_setBool(20, value);
  @$pb.TagNumber(22)
  $core.bool hasHints() => $_has(20);
  @$pb.TagNumber(22)
  void clearHints() => $_clearField(22);

  @$pb.TagNumber(23)
  $core.bool get reduceMotion => $_getBF(21);
  @$pb.TagNumber(23)
  set reduceMotion($core.bool value) => $_setBool(21, value);
  @$pb.TagNumber(23)
  $core.bool hasReduceMotion() => $_has(21);
  @$pb.TagNumber(23)
  void clearReduceMotion() => $_clearField(23);

  /// The captions of the six keys at the upper edge of the 7" screen
  @$pb.TagNumber(24)
  KeyCaptions get keyCaptions => $_getN(22);
  @$pb.TagNumber(24)
  set keyCaptions(KeyCaptions value) => $_setField(24, value);
  @$pb.TagNumber(24)
  $core.bool hasKeyCaptions() => $_has(22);
  @$pb.TagNumber(24)
  void clearKeyCaptions() => $_clearField(24);

  /// 0 to 100, for brightness_auto: 50 is the curve of the light sensor as it is, 0 half as bright, 100 twice as bright.
  /// brightness_percent stays the brightness without the sensor.
  @$pb.TagNumber(25)
  $core.int get brightnessSensitivity => $_getIZ(23);
  @$pb.TagNumber(25)
  set brightnessSensitivity($core.int value) => $_setUnsignedInt32(23, value);
  @$pb.TagNumber(25)
  $core.bool hasBrightnessSensitivity() => $_has(23);
  @$pb.TagNumber(25)
  void clearBrightnessSensitivity() => $_clearField(25);
}

class FaderCalibrate extends $pb.GeneratedMessage {
  factory FaderCalibrate({
    ControlRef? control,
  }) {
    final result = FaderCalibrate._();
    if (control != null) result.control = control;
    return result;
  }

  FaderCalibrate._();

  factory FaderCalibrate.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FaderCalibrate()..mergeFromBuffer(data, registry);
  factory FaderCalibrate.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FaderCalibrate()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'FaderCalibrate',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: FaderCalibrate.$_createMessage)
    ..aOM<ControlRef>(1, _omitFieldNames ? '' : 'control',
        subBuilder: ControlRef.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FaderCalibrate clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FaderCalibrate copyWith(void Function(FaderCalibrate) updates) =>
      super.copyWith((message) => updates(message as FaderCalibrate))
          as FaderCalibrate;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use FaderCalibrate() / FaderCalibrate.new instead')
  static FaderCalibrate create() => FaderCalibrate._();
  static $pb.GeneratedMessage $_createMessage() => FaderCalibrate._();
  @$core.override
  FaderCalibrate createEmptyInstance() => FaderCalibrate._();
  @$core.pragma('dart2js:noInline')
  static FaderCalibrate getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<FaderCalibrate>(
          FaderCalibrate.$_createMessage);
  static FaderCalibrate? _defaultInstance;

  @$pb.TagNumber(1)
  ControlRef get control => $_getN(0);
  @$pb.TagNumber(1)
  set control(ControlRef value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasControl() => $_has(0);
  @$pb.TagNumber(1)
  void clearControl() => $_clearField(1);
  @$pb.TagNumber(1)
  ControlRef ensureControl() => $_ensure(0);
}

/// Erases what is chosen and restarts. Nothing chosen: BAD_VALUE. The program and the UID stay.
class FactoryReset extends $pb.GeneratedMessage {
  factory FactoryReset({
    $core.bool? settings,
    $core.bool? profiles,
    $core.bool? pairings,
    $core.bool? decks,
  }) {
    final result = FactoryReset._();
    if (settings != null) result.settings = settings;
    if (profiles != null) result.profiles = profiles;
    if (pairings != null) result.pairings = pairings;
    if (decks != null) result.decks = decks;
    return result;
  }

  FactoryReset._();

  factory FactoryReset.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FactoryReset()..mergeFromBuffer(data, registry);
  factory FactoryReset.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FactoryReset()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'FactoryReset',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: FactoryReset.$_createMessage)
    ..aOB(2, _omitFieldNames ? '' : 'settings')
    ..aOB(3, _omitFieldNames ? '' : 'profiles')
    ..aOB(4, _omitFieldNames ? '' : 'pairings')
    ..aOB(5, _omitFieldNames ? '' : 'decks')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FactoryReset clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FactoryReset copyWith(void Function(FactoryReset) updates) =>
      super.copyWith((message) => updates(message as FactoryReset))
          as FactoryReset;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use FactoryReset() / FactoryReset.new instead')
  static FactoryReset create() => FactoryReset._();
  static $pb.GeneratedMessage $_createMessage() => FactoryReset._();
  @$core.override
  FactoryReset createEmptyInstance() => FactoryReset._();
  @$core.pragma('dart2js:noInline')
  static FactoryReset getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<FactoryReset>(
          FactoryReset.$_createMessage);
  static FactoryReset? _defaultInstance;

  @$pb.TagNumber(2)
  $core.bool get settings => $_getBF(0);
  @$pb.TagNumber(2)
  set settings($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(2)
  $core.bool hasSettings() => $_has(0);
  @$pb.TagNumber(2)
  void clearSettings() => $_clearField(2);

  /// All except the one of the factory, with the files of the keys
  @$pb.TagNumber(3)
  $core.bool get profiles => $_getBF(1);
  @$pb.TagNumber(3)
  set profiles($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(3)
  $core.bool hasProfiles() => $_has(1);
  @$pb.TagNumber(3)
  void clearProfiles() => $_clearField(3);

  /// With the shop mode and its codes
  @$pb.TagNumber(4)
  $core.bool get pairings => $_getBF(2);
  @$pb.TagNumber(4)
  set pairings($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(4)
  $core.bool hasPairings() => $_has(2);
  @$pb.TagNumber(4)
  void clearPairings() => $_clearField(4);

  /// The same in every deck that sits in a bay. The decks go first, so the Result comes only when they have answered, after 10 s at the
  /// latest. Result.detail: how many decks are erased. FAILED: a deck did not confirm. NOT_FOUND: no deck in a bay listens.
  /// With every code other than OK the core has kept everything.
  @$pb.TagNumber(5)
  $core.bool get decks => $_getBF(3);
  @$pb.TagNumber(5)
  set decks($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(5)
  $core.bool hasDecks() => $_has(3);
  @$pb.TagNumber(5)
  void clearDecks() => $_clearField(5);
}

class DemoStart extends $pb.GeneratedMessage {
  factory DemoStart({
    DemoContent? content,
    $core.bool? sound,
    $core.bool? shopMode,
  }) {
    final result = DemoStart._();
    if (content != null) result.content = content;
    if (sound != null) result.sound = sound;
    if (shopMode != null) result.shopMode = shopMode;
    return result;
  }

  DemoStart._();

  factory DemoStart.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DemoStart()..mergeFromBuffer(data, registry);
  factory DemoStart.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DemoStart()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DemoStart',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: DemoStart.$_createMessage)
    ..aE<DemoContent>(1, _omitFieldNames ? '' : 'content',
        enumValues: DemoContent.values)
    ..aOB(2, _omitFieldNames ? '' : 'sound')
    ..aOB(3, _omitFieldNames ? '' : 'shopMode')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DemoStart clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DemoStart copyWith(void Function(DemoStart) updates) =>
      super.copyWith((message) => updates(message as DemoStart)) as DemoStart;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DemoStart() / DemoStart.new instead')
  static DemoStart create() => DemoStart._();
  static $pb.GeneratedMessage $_createMessage() => DemoStart._();
  @$core.override
  DemoStart createEmptyInstance() => DemoStart._();
  @$core.pragma('dart2js:noInline')
  static DemoStart getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DemoStart>(DemoStart.$_createMessage);
  static DemoStart? _defaultInstance;

  @$pb.TagNumber(1)
  DemoContent get content => $_getN(0);
  @$pb.TagNumber(1)
  set content(DemoContent value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasContent() => $_has(0);
  @$pb.TagNumber(1)
  void clearContent() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get sound => $_getBF(1);
  @$pb.TagNumber(2)
  set sound($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSound() => $_has(1);
  @$pb.TagNumber(2)
  void clearSound() => $_clearField(2);

  /// Locks the settings, pairings and profiles. Needs the exit code, which is set on the device only.
  @$pb.TagNumber(3)
  $core.bool get shopMode => $_getBF(2);
  @$pb.TagNumber(3)
  set shopMode($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasShopMode() => $_has(2);
  @$pb.TagNumber(3)
  void clearShopMode() => $_clearField(3);
}

class DemoStop extends $pb.GeneratedMessage {
  factory DemoStop() => DemoStop._();

  DemoStop._();

  factory DemoStop.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DemoStop()..mergeFromBuffer(data, registry);
  factory DemoStop.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DemoStop()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DemoStop',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: DemoStop.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DemoStop clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DemoStop copyWith(void Function(DemoStop) updates) =>
      super.copyWith((message) => updates(message as DemoStop)) as DemoStop;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DemoStop() / DemoStop.new instead')
  static DemoStop create() => DemoStop._();
  static $pb.GeneratedMessage $_createMessage() => DemoStop._();
  @$core.override
  DemoStop createEmptyInstance() => DemoStop._();
  @$core.pragma('dart2js:noInline')
  static DemoStop getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DemoStop>(DemoStop.$_createMessage);
  static DemoStop? _defaultInstance;
}

enum DemoControl_Control { scene, faders, next, play, notSet }

/// Leads the demo that runs. NOT_ALLOWED: none runs, or its content does not have this.
class DemoControl extends $pb.GeneratedMessage {
  factory DemoControl({
    DemoScene? scene,
    DemoFaders? faders,
    $core.bool? next,
    $core.bool? play,
  }) {
    final result = DemoControl._();
    if (scene != null) result.scene = scene;
    if (faders != null) result.faders = faders;
    if (next != null) result.next = next;
    if (play != null) result.play = play;
    return result;
  }

  DemoControl._();

  factory DemoControl.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DemoControl()..mergeFromBuffer(data, registry);
  factory DemoControl.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DemoControl()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, DemoControl_Control>
      _DemoControl_ControlByTag = {
    1: DemoControl_Control.scene,
    2: DemoControl_Control.faders,
    3: DemoControl_Control.next,
    4: DemoControl_Control.play,
    0: DemoControl_Control.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DemoControl',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: DemoControl.$_createMessage)
    ..oo(0, [1, 2, 3, 4])
    ..aE<DemoScene>(1, _omitFieldNames ? '' : 'scene',
        enumValues: DemoScene.values)
    ..aE<DemoFaders>(2, _omitFieldNames ? '' : 'faders',
        enumValues: DemoFaders.values)
    ..aOB(3, _omitFieldNames ? '' : 'next')
    ..aOB(4, _omitFieldNames ? '' : 'play')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DemoControl clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DemoControl copyWith(void Function(DemoControl) updates) =>
      super.copyWith((message) => updates(message as DemoControl))
          as DemoControl;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DemoControl() / DemoControl.new instead')
  static DemoControl create() => DemoControl._();
  static $pb.GeneratedMessage $_createMessage() => DemoControl._();
  @$core.override
  DemoControl createEmptyInstance() => DemoControl._();
  @$core.pragma('dart2js:noInline')
  static DemoControl getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<DemoControl>(
          DemoControl.$_createMessage);
  static DemoControl? _defaultInstance;

  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  @$pb.TagNumber(3)
  @$pb.TagNumber(4)
  DemoControl_Control whichControl() =>
      _DemoControl_ControlByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  @$pb.TagNumber(3)
  @$pb.TagNumber(4)
  void clearControl() => $_clearField($_whichOneof(0));

  /// Of the show
  @$pb.TagNumber(1)
  DemoScene get scene => $_getN(0);
  @$pb.TagNumber(1)
  set scene(DemoScene value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasScene() => $_has(0);
  @$pb.TagNumber(1)
  void clearScene() => $_clearField(1);

  /// Of the playground
  @$pb.TagNumber(2)
  DemoFaders get faders => $_getN(1);
  @$pb.TagNumber(2)
  set faders(DemoFaders value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasFaders() => $_has(1);
  @$pb.TagNumber(2)
  void clearFaders() => $_clearField(2);

  /// The next step of the guide
  @$pb.TagNumber(3)
  $core.bool get next => $_getBF(2);
  @$pb.TagNumber(3)
  set next($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasNext() => $_has(2);
  @$pb.TagNumber(3)
  void clearNext() => $_clearField(3);

  /// From the show to the playground, as a hand on a control does
  @$pb.TagNumber(4)
  $core.bool get play => $_getBF(3);
  @$pb.TagNumber(4)
  set play($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPlay() => $_has(3);
  @$pb.TagNumber(4)
  void clearPlay() => $_clearField(4);
}

/// Sent when it changes, and after the handshake.
class DemoState extends $pb.GeneratedMessage {
  factory DemoState({
    DemoContent? content,
    DemoScene? scene,
    $core.int? step,
    $core.bool? sound,
    $core.bool? shopMode,
    $core.bool? shopCodeSet,
    DemoFaders? faders,
  }) {
    final result = DemoState._();
    if (content != null) result.content = content;
    if (scene != null) result.scene = scene;
    if (step != null) result.step = step;
    if (sound != null) result.sound = sound;
    if (shopMode != null) result.shopMode = shopMode;
    if (shopCodeSet != null) result.shopCodeSet = shopCodeSet;
    if (faders != null) result.faders = faders;
    return result;
  }

  DemoState._();

  factory DemoState.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DemoState()..mergeFromBuffer(data, registry);
  factory DemoState.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DemoState()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DemoState',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: DemoState.$_createMessage)
    ..aE<DemoContent>(1, _omitFieldNames ? '' : 'content',
        enumValues: DemoContent.values)
    ..aE<DemoScene>(2, _omitFieldNames ? '' : 'scene',
        enumValues: DemoScene.values)
    ..aI(3, _omitFieldNames ? '' : 'step', fieldType: $pb.PbFieldType.OU3)
    ..aOB(4, _omitFieldNames ? '' : 'sound')
    ..aOB(5, _omitFieldNames ? '' : 'shopMode')
    ..aOB(6, _omitFieldNames ? '' : 'shopCodeSet')
    ..aE<DemoFaders>(7, _omitFieldNames ? '' : 'faders',
        enumValues: DemoFaders.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DemoState clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DemoState copyWith(void Function(DemoState) updates) =>
      super.copyWith((message) => updates(message as DemoState)) as DemoState;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DemoState() / DemoState.new instead')
  static DemoState create() => DemoState._();
  static $pb.GeneratedMessage $_createMessage() => DemoState._();
  @$core.override
  DemoState createEmptyInstance() => DemoState._();
  @$core.pragma('dart2js:noInline')
  static DemoState getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DemoState>(DemoState.$_createMessage);
  static DemoState? _defaultInstance;

  /// DEMO_CONTENT_UNSPECIFIED: no demo runs.
  @$pb.TagNumber(1)
  DemoContent get content => $_getN(0);
  @$pb.TagNumber(1)
  set content(DemoContent value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasContent() => $_has(0);
  @$pb.TagNumber(1)
  void clearContent() => $_clearField(1);

  /// Of the show
  @$pb.TagNumber(2)
  DemoScene get scene => $_getN(1);
  @$pb.TagNumber(2)
  set scene(DemoScene value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasScene() => $_has(1);
  @$pb.TagNumber(2)
  void clearScene() => $_clearField(2);

  /// Of the guide, from 1
  @$pb.TagNumber(3)
  $core.int get step => $_getIZ(2);
  @$pb.TagNumber(3)
  set step($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasStep() => $_has(2);
  @$pb.TagNumber(3)
  void clearStep() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get sound => $_getBF(3);
  @$pb.TagNumber(4)
  set sound($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSound() => $_has(3);
  @$pb.TagNumber(4)
  void clearSound() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get shopMode => $_getBF(4);
  @$pb.TagNumber(5)
  set shopMode($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasShopMode() => $_has(4);
  @$pb.TagNumber(5)
  void clearShopMode() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get shopCodeSet => $_getBF(5);
  @$pb.TagNumber(6)
  set shopCodeSet($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasShopCodeSet() => $_has(5);
  @$pb.TagNumber(6)
  void clearShopCodeSet() => $_clearField(6);

  /// Of the playground
  @$pb.TagNumber(7)
  DemoFaders get faders => $_getN(6);
  @$pb.TagNumber(7)
  set faders(DemoFaders value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasFaders() => $_has(6);
  @$pb.TagNumber(7)
  void clearFaders() => $_clearField(7);
}

/// Answer to REQUEST_KIND_UNLOCK_CHALLENGE. The proof of Unlock belongs to these numbers: docs/unlock.md.
class UnlockChallenge extends $pb.GeneratedMessage {
  factory UnlockChallenge({
    $core.List<$core.int>? nonce,
    $core.List<$core.int>? salt,
    $core.List<$core.int>? serviceNonce,
    $core.int? pauseS,
  }) {
    final result = UnlockChallenge._();
    if (nonce != null) result.nonce = nonce;
    if (salt != null) result.salt = salt;
    if (serviceNonce != null) result.serviceNonce = serviceNonce;
    if (pauseS != null) result.pauseS = pauseS;
    return result;
  }

  UnlockChallenge._();

  factory UnlockChallenge.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UnlockChallenge()..mergeFromBuffer(data, registry);
  factory UnlockChallenge.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UnlockChallenge()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UnlockChallenge',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: UnlockChallenge.$_createMessage)
    ..a<$core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'nonce', $pb.PbFieldType.OY)
    ..a<$core.List<$core.int>>(
        2, _omitFieldNames ? '' : 'salt', $pb.PbFieldType.OY)
    ..a<$core.List<$core.int>>(
        3, _omitFieldNames ? '' : 'serviceNonce', $pb.PbFieldType.OY)
    ..aI(4, _omitFieldNames ? '' : 'pauseS', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UnlockChallenge clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UnlockChallenge copyWith(void Function(UnlockChallenge) updates) =>
      super.copyWith((message) => updates(message as UnlockChallenge))
          as UnlockChallenge;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use UnlockChallenge() / UnlockChallenge.new instead')
  static UnlockChallenge create() => UnlockChallenge._();
  static $pb.GeneratedMessage $_createMessage() => UnlockChallenge._();
  @$core.override
  UnlockChallenge createEmptyInstance() => UnlockChallenge._();
  @$core.pragma('dart2js:noInline')
  static UnlockChallenge getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UnlockChallenge>(
          UnlockChallenge.$_createMessage);
  static UnlockChallenge? _defaultInstance;

  /// For a pairing and for the recovery code. Good for one Unlock.
  @$pb.TagNumber(1)
  $core.List<$core.int> get nonce => $_getN(0);
  @$pb.TagNumber(1)
  set nonce($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasNonce() => $_has(0);
  @$pb.TagNumber(1)
  void clearNonce() => $_clearField(1);

  /// Of the recovery code
  @$pb.TagNumber(2)
  $core.List<$core.int> get salt => $_getN(1);
  @$pb.TagNumber(2)
  set salt($core.List<$core.int> value) => $_setBytes(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSalt() => $_has(1);
  @$pb.TagNumber(2)
  void clearSalt() => $_clearField(2);

  /// For the service code. It stays the same, also after a restart, until a service code has been taken.
  @$pb.TagNumber(3)
  $core.List<$core.int> get serviceNonce => $_getN(2);
  @$pb.TagNumber(3)
  set serviceNonce($core.List<$core.int> value) => $_setBytes(2, value);
  @$pb.TagNumber(3)
  $core.bool hasServiceNonce() => $_has(2);
  @$pb.TagNumber(3)
  void clearServiceNonce() => $_clearField(3);

  /// The device takes no recovery code for so long.
  @$pb.TagNumber(4)
  $core.int get pauseS => $_getIZ(3);
  @$pb.TagNumber(4)
  set pauseS($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPauseS() => $_has(3);
  @$pb.TagNumber(4)
  void clearPauseS() => $_clearField(4);
}

class PairingProof extends $pb.GeneratedMessage {
  factory PairingProof({
    $core.List<$core.int>? pairingId,
    $core.List<$core.int>? mac,
  }) {
    final result = PairingProof._();
    if (pairingId != null) result.pairingId = pairingId;
    if (mac != null) result.mac = mac;
    return result;
  }

  PairingProof._();

  factory PairingProof.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PairingProof()..mergeFromBuffer(data, registry);
  factory PairingProof.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PairingProof()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PairingProof',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: PairingProof.$_createMessage)
    ..a<$core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'pairingId', $pb.PbFieldType.OY)
    ..a<$core.List<$core.int>>(
        2, _omitFieldNames ? '' : 'mac', $pb.PbFieldType.OY)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PairingProof clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PairingProof copyWith(void Function(PairingProof) updates) =>
      super.copyWith((message) => updates(message as PairingProof))
          as PairingProof;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PairingProof() / PairingProof.new instead')
  static PairingProof create() => PairingProof._();
  static $pb.GeneratedMessage $_createMessage() => PairingProof._();
  @$core.override
  PairingProof createEmptyInstance() => PairingProof._();
  @$core.pragma('dart2js:noInline')
  static PairingProof getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PairingProof>(
          PairingProof.$_createMessage);
  static PairingProof? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get pairingId => $_getN(0);
  @$pb.TagNumber(1)
  set pairingId($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPairingId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPairingId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.List<$core.int> get mac => $_getN(1);
  @$pb.TagNumber(2)
  set mac($core.List<$core.int> value) => $_setBytes(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMac() => $_has(1);
  @$pb.TagNumber(2)
  void clearMac() => $_clearField(2);
}

/// The lock of the whole device. Sent when it changes, and after the handshake.
class LockState extends $pb.GeneratedMessage {
  factory LockState({
    LockKind? kind,
    $core.int? minutes,
    $core.bool? locked,
    $core.bool? trusted,
  }) {
    final result = LockState._();
    if (kind != null) result.kind = kind;
    if (minutes != null) result.minutes = minutes;
    if (locked != null) result.locked = locked;
    if (trusted != null) result.trusted = trusted;
    return result;
  }

  LockState._();

  factory LockState.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LockState()..mergeFromBuffer(data, registry);
  factory LockState.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LockState()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LockState',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: LockState.$_createMessage)
    ..aE<LockKind>(1, _omitFieldNames ? '' : 'kind',
        enumValues: LockKind.values)
    ..aI(2, _omitFieldNames ? '' : 'minutes', fieldType: $pb.PbFieldType.OU3)
    ..aOB(3, _omitFieldNames ? '' : 'locked')
    ..aOB(4, _omitFieldNames ? '' : 'trusted')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LockState clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LockState copyWith(void Function(LockState) updates) =>
      super.copyWith((message) => updates(message as LockState)) as LockState;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use LockState() / LockState.new instead')
  static LockState create() => LockState._();
  static $pb.GeneratedMessage $_createMessage() => LockState._();
  @$core.override
  LockState createEmptyInstance() => LockState._();
  @$core.pragma('dart2js:noInline')
  static LockState getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<LockState>(LockState.$_createMessage);
  static LockState? _defaultInstance;

  /// LOCK_KIND_UNSPECIFIED: the device has no lock.
  @$pb.TagNumber(1)
  LockKind get kind => $_getN(0);
  @$pb.TagNumber(1)
  set kind(LockKind value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasKind() => $_has(0);
  @$pb.TagNumber(1)
  void clearKind() => $_clearField(1);

  /// Without use until it locks itself, 0: only by hand and after a start
  @$pb.TagNumber(2)
  $core.int get minutes => $_getIZ(1);
  @$pb.TagNumber(2)
  set minutes($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMinutes() => $_has(1);
  @$pb.TagNumber(2)
  void clearMinutes() => $_clearField(2);

  /// It waits for the code. Until then it takes no changes from a host that is not trusted.
  @$pb.TagNumber(3)
  $core.bool get locked => $_getBF(2);
  @$pb.TagNumber(3)
  set locked($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLocked() => $_has(2);
  @$pb.TagNumber(3)
  void clearLocked() => $_clearField(3);

  /// This host has proved its pairing: Unlock.keep_lock. Until the connection ends.
  @$pb.TagNumber(4)
  $core.bool get trusted => $_getBF(3);
  @$pb.TagNumber(4)
  set trusted($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTrusted() => $_has(3);
  @$pb.TagNumber(4)
  void clearTrusted() => $_clearField(4);
}

/// Follows a Result with LOCKED, when a device with a lock asks for its code before a FactoryReset, a FirmwareGoBack or a PairingRemove. It
/// asks also while it is open, but never for a host that is trusted. The code itself is never sent. The end of the connection ends the
/// question and the permission.
class LockCodeStatus extends $pb.GeneratedMessage {
  factory LockCodeStatus({
    LockCodeState? state,
    $core.int? secondsLeft,
  }) {
    final result = LockCodeStatus._();
    if (state != null) result.state = state;
    if (secondsLeft != null) result.secondsLeft = secondsLeft;
    return result;
  }

  LockCodeStatus._();

  factory LockCodeStatus.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LockCodeStatus()..mergeFromBuffer(data, registry);
  factory LockCodeStatus.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LockCodeStatus()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LockCodeStatus',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: LockCodeStatus.$_createMessage)
    ..aE<LockCodeState>(1, _omitFieldNames ? '' : 'state',
        enumValues: LockCodeState.values)
    ..aI(2, _omitFieldNames ? '' : 'secondsLeft',
        fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LockCodeStatus clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LockCodeStatus copyWith(void Function(LockCodeStatus) updates) =>
      super.copyWith((message) => updates(message as LockCodeStatus))
          as LockCodeStatus;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use LockCodeStatus() / LockCodeStatus.new instead')
  static LockCodeStatus create() => LockCodeStatus._();
  static $pb.GeneratedMessage $_createMessage() => LockCodeStatus._();
  @$core.override
  LockCodeStatus createEmptyInstance() => LockCodeStatus._();
  @$core.pragma('dart2js:noInline')
  static LockCodeStatus getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<LockCodeStatus>(
          LockCodeStatus.$_createMessage);
  static LockCodeStatus? _defaultInstance;

  @$pb.TagNumber(1)
  LockCodeState get state => $_getN(0);
  @$pb.TagNumber(1)
  set state(LockCodeState value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasState() => $_has(0);
  @$pb.TagNumber(1)
  void clearState() => $_clearField(1);

  /// Only with LOCK_CODE_STATE_RIGHT
  @$pb.TagNumber(2)
  $core.int get secondsLeft => $_getIZ(1);
  @$pb.TagNumber(2)
  set secondsLeft($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSecondsLeft() => $_has(1);
  @$pb.TagNumber(2)
  void clearSecondsLeft() => $_clearField(2);
}

/// NOT_FOUND: the device has no lock. The code, its kind and the end of the lock belong to the screen of the device only.
class LockChange extends $pb.GeneratedMessage {
  factory LockChange({
    $core.int? minutes,
    $core.bool? now,
  }) {
    final result = LockChange._();
    if (minutes != null) result.minutes = minutes;
    if (now != null) result.now = now;
    return result;
  }

  LockChange._();

  factory LockChange.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LockChange()..mergeFromBuffer(data, registry);
  factory LockChange.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LockChange()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LockChange',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: LockChange.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'minutes', fieldType: $pb.PbFieldType.OU3)
    ..aOB(2, _omitFieldNames ? '' : 'now')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LockChange clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LockChange copyWith(void Function(LockChange) updates) =>
      super.copyWith((message) => updates(message as LockChange)) as LockChange;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use LockChange() / LockChange.new instead')
  static LockChange create() => LockChange._();
  static $pb.GeneratedMessage $_createMessage() => LockChange._();
  @$core.override
  LockChange createEmptyInstance() => LockChange._();
  @$core.pragma('dart2js:noInline')
  static LockChange getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<LockChange>(LockChange.$_createMessage);
  static LockChange? _defaultInstance;

  /// As in LockState: 1, 5, 15, 60 or 0, as on the screen. Only from a host that is trusted there: NOT_ALLOWED.
  @$pb.TagNumber(1)
  $core.int get minutes => $_getIZ(0);
  @$pb.TagNumber(1)
  set minutes($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasMinutes() => $_has(0);
  @$pb.TagNumber(1)
  void clearMinutes() => $_clearField(1);

  /// Locks the device at once. ON_AIR: not during a stream or a recording.
  @$pb.TagNumber(2)
  $core.bool get now => $_getBF(1);
  @$pb.TagNumber(2)
  set now($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNow() => $_has(1);
  @$pb.TagNumber(2)
  void clearNow() => $_clearField(2);
}

enum Unlock_Proof { pairing, recovery, service, notSet }

/// Ends the shop mode without the exit code. Without the shop mode it removes the lock of the device.
class Unlock extends $pb.GeneratedMessage {
  factory Unlock({
    PairingProof? pairing,
    $core.List<$core.int>? recovery,
    $core.List<$core.int>? service,
    $core.bool? keepLock,
  }) {
    final result = Unlock._();
    if (pairing != null) result.pairing = pairing;
    if (recovery != null) result.recovery = recovery;
    if (service != null) result.service = service;
    if (keepLock != null) result.keepLock = keepLock;
    return result;
  }

  Unlock._();

  factory Unlock.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Unlock()..mergeFromBuffer(data, registry);
  factory Unlock.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Unlock()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, Unlock_Proof> _Unlock_ProofByTag = {
    1: Unlock_Proof.pairing,
    2: Unlock_Proof.recovery,
    3: Unlock_Proof.service,
    0: Unlock_Proof.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Unlock',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: Unlock.$_createMessage)
    ..oo(0, [1, 2, 3])
    ..aOM<PairingProof>(1, _omitFieldNames ? '' : 'pairing',
        subBuilder: PairingProof.$_createMessage)
    ..a<$core.List<$core.int>>(
        2, _omitFieldNames ? '' : 'recovery', $pb.PbFieldType.OY)
    ..a<$core.List<$core.int>>(
        3, _omitFieldNames ? '' : 'service', $pb.PbFieldType.OY)
    ..aOB(4, _omitFieldNames ? '' : 'keepLock')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Unlock clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Unlock copyWith(void Function(Unlock) updates) =>
      super.copyWith((message) => updates(message as Unlock)) as Unlock;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Unlock() / Unlock.new instead')
  static Unlock create() => Unlock._();
  static $pb.GeneratedMessage $_createMessage() => Unlock._();
  @$core.override
  Unlock createEmptyInstance() => Unlock._();
  @$core.pragma('dart2js:noInline')
  static Unlock getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Unlock>(Unlock.$_createMessage);
  static Unlock? _defaultInstance;

  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  @$pb.TagNumber(3)
  Unlock_Proof whichProof() => _Unlock_ProofByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  @$pb.TagNumber(3)
  void clearProof() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  PairingProof get pairing => $_getN(0);
  @$pb.TagNumber(1)
  set pairing(PairingProof value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasPairing() => $_has(0);
  @$pb.TagNumber(1)
  void clearPairing() => $_clearField(1);
  @$pb.TagNumber(1)
  PairingProof ensurePairing() => $_ensure(0);

  /// MAC with the hash of the recovery code as the key. The code itself is never sent.
  @$pb.TagNumber(2)
  $core.List<$core.int> get recovery => $_getN(1);
  @$pb.TagNumber(2)
  set recovery($core.List<$core.int> value) => $_setBytes(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRecovery() => $_has(1);
  @$pb.TagNumber(2)
  void clearRecovery() => $_clearField(2);

  /// Signature of Moonbase
  @$pb.TagNumber(3)
  $core.List<$core.int> get service => $_getN(2);
  @$pb.TagNumber(3)
  set service($core.List<$core.int> value) => $_setBytes(2, value);
  @$pb.TagNumber(3)
  $core.bool hasService() => $_has(2);
  @$pb.TagNumber(3)
  void clearService() => $_clearField(3);

  /// Only with a pairing: the lock stays, and this host works also while the device is locked.
  @$pb.TagNumber(4)
  $core.bool get keepLock => $_getBF(3);
  @$pb.TagNumber(4)
  set keepLock($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasKeepLock() => $_has(3);
  @$pb.TagNumber(4)
  void clearKeepLock() => $_clearField(4);
}

/// Sent when it changes, and after the handshake.
class TourState extends $pb.GeneratedMessage {
  factory TourState({
    TourTopic? topic,
    $core.int? step,
    $core.int? steps,
  }) {
    final result = TourState._();
    if (topic != null) result.topic = topic;
    if (step != null) result.step = step;
    if (steps != null) result.steps = steps;
    return result;
  }

  TourState._();

  factory TourState.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TourState()..mergeFromBuffer(data, registry);
  factory TourState.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TourState()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TourState',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: TourState.$_createMessage)
    ..aE<TourTopic>(1, _omitFieldNames ? '' : 'topic',
        enumValues: TourTopic.values)
    ..aI(2, _omitFieldNames ? '' : 'step', fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'steps', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TourState clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TourState copyWith(void Function(TourState) updates) =>
      super.copyWith((message) => updates(message as TourState)) as TourState;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use TourState() / TourState.new instead')
  static TourState create() => TourState._();
  static $pb.GeneratedMessage $_createMessage() => TourState._();
  @$core.override
  TourState createEmptyInstance() => TourState._();
  @$core.pragma('dart2js:noInline')
  static TourState getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TourState>(TourState.$_createMessage);
  static TourState? _defaultInstance;

  /// TOUR_TOPIC_UNSPECIFIED: no tour runs.
  @$pb.TagNumber(1)
  TourTopic get topic => $_getN(0);
  @$pb.TagNumber(1)
  set topic(TourTopic value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasTopic() => $_has(0);
  @$pb.TagNumber(1)
  void clearTopic() => $_clearField(1);

  /// Place in this tour, from 1, and its length: they depend on the modules and on the host.
  @$pb.TagNumber(2)
  $core.int get step => $_getIZ(1);
  @$pb.TagNumber(2)
  set step($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasStep() => $_has(1);
  @$pb.TagNumber(2)
  void clearStep() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get steps => $_getIZ(2);
  @$pb.TagNumber(3)
  set steps($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSteps() => $_has(2);
  @$pb.TagNumber(3)
  void clearSteps() => $_clearField(3);
}

/// Ends the tour on the device, as the start of a stream does. Without a tour the answer is OK.
class TourStop extends $pb.GeneratedMessage {
  factory TourStop() => TourStop._();

  TourStop._();

  factory TourStop.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TourStop()..mergeFromBuffer(data, registry);
  factory TourStop.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TourStop()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TourStop',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: TourStop.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TourStop clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TourStop copyWith(void Function(TourStop) updates) =>
      super.copyWith((message) => updates(message as TourStop)) as TourStop;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use TourStop() / TourStop.new instead')
  static TourStop create() => TourStop._();
  static $pb.GeneratedMessage $_createMessage() => TourStop._();
  @$core.override
  TourStop createEmptyInstance() => TourStop._();
  @$core.pragma('dart2js:noInline')
  static TourStop getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TourStop>(TourStop.$_createMessage);
  static TourStop? _defaultInstance;
}

/// Starts the tour on the screen of the device. BUSY: a demo or an update runs, or the device is not at its normal screen.
class TourStart extends $pb.GeneratedMessage {
  factory TourStart({
    $core.bool? whole,
  }) {
    final result = TourStart._();
    if (whole != null) result.whole = whole;
    return result;
  }

  TourStart._();

  factory TourStart.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TourStart()..mergeFromBuffer(data, registry);
  factory TourStart.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TourStart()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TourStart',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: TourStart.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'whole')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TourStart clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TourStart copyWith(void Function(TourStart) updates) =>
      super.copyWith((message) => updates(message as TourStart)) as TourStart;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use TourStart() / TourStart.new instead')
  static TourStart create() => TourStart._();
  static $pb.GeneratedMessage $_createMessage() => TourStart._();
  @$core.override
  TourStart createEmptyInstance() => TourStart._();
  @$core.pragma('dart2js:noInline')
  static TourStart getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TourStart>(TourStart.$_createMessage);
  static TourStart? _defaultInstance;

  /// Everything. Without it only the keys of the core and the chapters of the modules that are attached.
  @$pb.TagNumber(1)
  $core.bool get whole => $_getBF(0);
  @$pb.TagNumber(1)
  set whole($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasWhole() => $_has(0);
  @$pb.TagNumber(1)
  void clearWhole() => $_clearField(1);
}

/// The device asks the host to put the project of the user aside and to open its own one, or to end that.
class ProjectRequest extends $pb.GeneratedMessage {
  factory ProjectRequest({
    ProjectKind? kind,
    $core.bool? open,
  }) {
    final result = ProjectRequest._();
    if (kind != null) result.kind = kind;
    if (open != null) result.open = open;
    return result;
  }

  ProjectRequest._();

  factory ProjectRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ProjectRequest()..mergeFromBuffer(data, registry);
  factory ProjectRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ProjectRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ProjectRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: ProjectRequest.$_createMessage)
    ..aE<ProjectKind>(1, _omitFieldNames ? '' : 'kind',
        enumValues: ProjectKind.values)
    ..aOB(2, _omitFieldNames ? '' : 'open')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProjectRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProjectRequest copyWith(void Function(ProjectRequest) updates) =>
      super.copyWith((message) => updates(message as ProjectRequest))
          as ProjectRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ProjectRequest() / ProjectRequest.new instead')
  static ProjectRequest create() => ProjectRequest._();
  static $pb.GeneratedMessage $_createMessage() => ProjectRequest._();
  @$core.override
  ProjectRequest createEmptyInstance() => ProjectRequest._();
  @$core.pragma('dart2js:noInline')
  static ProjectRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ProjectRequest>(
          ProjectRequest.$_createMessage);
  static ProjectRequest? _defaultInstance;

  @$pb.TagNumber(1)
  ProjectKind get kind => $_getN(0);
  @$pb.TagNumber(1)
  set kind(ProjectKind value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasKind() => $_has(0);
  @$pb.TagNumber(1)
  void clearKind() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get open => $_getBF(1);
  @$pb.TagNumber(2)
  set open($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasOpen() => $_has(1);
  @$pb.TagNumber(2)
  void clearOpen() => $_clearField(2);
}

class ProjectStatus extends $pb.GeneratedMessage {
  factory ProjectStatus({
    ProjectKind? kind,
    ProjectPhase? phase,
  }) {
    final result = ProjectStatus._();
    if (kind != null) result.kind = kind;
    if (phase != null) result.phase = phase;
    return result;
  }

  ProjectStatus._();

  factory ProjectStatus.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ProjectStatus()..mergeFromBuffer(data, registry);
  factory ProjectStatus.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ProjectStatus()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ProjectStatus',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: ProjectStatus.$_createMessage)
    ..aE<ProjectKind>(1, _omitFieldNames ? '' : 'kind',
        enumValues: ProjectKind.values)
    ..aE<ProjectPhase>(2, _omitFieldNames ? '' : 'phase',
        enumValues: ProjectPhase.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProjectStatus clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProjectStatus copyWith(void Function(ProjectStatus) updates) =>
      super.copyWith((message) => updates(message as ProjectStatus))
          as ProjectStatus;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ProjectStatus() / ProjectStatus.new instead')
  static ProjectStatus create() => ProjectStatus._();
  static $pb.GeneratedMessage $_createMessage() => ProjectStatus._();
  @$core.override
  ProjectStatus createEmptyInstance() => ProjectStatus._();
  @$core.pragma('dart2js:noInline')
  static ProjectStatus getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ProjectStatus>(
          ProjectStatus.$_createMessage);
  static ProjectStatus? _defaultInstance;

  @$pb.TagNumber(1)
  ProjectKind get kind => $_getN(0);
  @$pb.TagNumber(1)
  set kind(ProjectKind value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasKind() => $_has(0);
  @$pb.TagNumber(1)
  void clearKind() => $_clearField(1);

  @$pb.TagNumber(2)
  ProjectPhase get phase => $_getN(1);
  @$pb.TagNumber(2)
  set phase(ProjectPhase value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasPhase() => $_has(1);
  @$pb.TagNumber(2)
  void clearPhase() => $_clearField(2);
}

/// The host leads a tutorial of its own (PROJECT_KIND_TOUR) and lends the device a profile for it. After OK the temporary profile may
/// come. The device ends it with ProjectRequest, as a project that it has asked for itself.
class ProjectOffer extends $pb.GeneratedMessage {
  factory ProjectOffer({
    ProjectKind? kind,
    $core.bool? open,
  }) {
    final result = ProjectOffer._();
    if (kind != null) result.kind = kind;
    if (open != null) result.open = open;
    return result;
  }

  ProjectOffer._();

  factory ProjectOffer.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ProjectOffer()..mergeFromBuffer(data, registry);
  factory ProjectOffer.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ProjectOffer()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ProjectOffer',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: ProjectOffer.$_createMessage)
    ..aE<ProjectKind>(1, _omitFieldNames ? '' : 'kind',
        enumValues: ProjectKind.values)
    ..aOB(2, _omitFieldNames ? '' : 'open')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProjectOffer clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProjectOffer copyWith(void Function(ProjectOffer) updates) =>
      super.copyWith((message) => updates(message as ProjectOffer))
          as ProjectOffer;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ProjectOffer() / ProjectOffer.new instead')
  static ProjectOffer create() => ProjectOffer._();
  static $pb.GeneratedMessage $_createMessage() => ProjectOffer._();
  @$core.override
  ProjectOffer createEmptyInstance() => ProjectOffer._();
  @$core.pragma('dart2js:noInline')
  static ProjectOffer getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ProjectOffer>(
          ProjectOffer.$_createMessage);
  static ProjectOffer? _defaultInstance;

  @$pb.TagNumber(1)
  ProjectKind get kind => $_getN(0);
  @$pb.TagNumber(1)
  set kind(ProjectKind value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasKind() => $_has(0);
  @$pb.TagNumber(1)
  void clearKind() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get open => $_getBF(1);
  @$pb.TagNumber(2)
  set open($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasOpen() => $_has(1);
  @$pb.TagNumber(2)
  void clearOpen() => $_clearField(2);
}

class WifiNetwork extends $pb.GeneratedMessage {
  factory WifiNetwork({
    $core.String? ssid,
    $core.int? rssiDbm,
    $core.bool? secured,
    $core.bool? saved,
  }) {
    final result = WifiNetwork._();
    if (ssid != null) result.ssid = ssid;
    if (rssiDbm != null) result.rssiDbm = rssiDbm;
    if (secured != null) result.secured = secured;
    if (saved != null) result.saved = saved;
    return result;
  }

  WifiNetwork._();

  factory WifiNetwork.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WifiNetwork()..mergeFromBuffer(data, registry);
  factory WifiNetwork.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WifiNetwork()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'WifiNetwork',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: WifiNetwork.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'ssid')
    ..aI(2, _omitFieldNames ? '' : 'rssiDbm', fieldType: $pb.PbFieldType.OS3)
    ..aOB(3, _omitFieldNames ? '' : 'secured')
    ..aOB(4, _omitFieldNames ? '' : 'saved')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WifiNetwork clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WifiNetwork copyWith(void Function(WifiNetwork) updates) =>
      super.copyWith((message) => updates(message as WifiNetwork))
          as WifiNetwork;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use WifiNetwork() / WifiNetwork.new instead')
  static WifiNetwork create() => WifiNetwork._();
  static $pb.GeneratedMessage $_createMessage() => WifiNetwork._();
  @$core.override
  WifiNetwork createEmptyInstance() => WifiNetwork._();
  @$core.pragma('dart2js:noInline')
  static WifiNetwork getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<WifiNetwork>(
          WifiNetwork.$_createMessage);
  static WifiNetwork? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get ssid => $_getSZ(0);
  @$pb.TagNumber(1)
  set ssid($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSsid() => $_has(0);
  @$pb.TagNumber(1)
  void clearSsid() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get rssiDbm => $_getIZ(1);
  @$pb.TagNumber(2)
  set rssiDbm($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRssiDbm() => $_has(1);
  @$pb.TagNumber(2)
  void clearRssiDbm() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get secured => $_getBF(2);
  @$pb.TagNumber(3)
  set secured($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSecured() => $_has(2);
  @$pb.TagNumber(3)
  void clearSecured() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get saved => $_getBF(3);
  @$pb.TagNumber(4)
  set saved($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSaved() => $_has(3);
  @$pb.TagNumber(4)
  void clearSaved() => $_clearField(4);
}

class WifiScan extends $pb.GeneratedMessage {
  factory WifiScan({
    $core.Iterable<WifiNetwork>? networks,
  }) {
    final result = WifiScan._();
    if (networks != null) result.networks.addAll(networks);
    return result;
  }

  WifiScan._();

  factory WifiScan.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WifiScan()..mergeFromBuffer(data, registry);
  factory WifiScan.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WifiScan()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'WifiScan',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: WifiScan.$_createMessage)
    ..pPM<WifiNetwork>(1, _omitFieldNames ? '' : 'networks',
        subBuilder: WifiNetwork.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WifiScan clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WifiScan copyWith(void Function(WifiScan) updates) =>
      super.copyWith((message) => updates(message as WifiScan)) as WifiScan;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use WifiScan() / WifiScan.new instead')
  static WifiScan create() => WifiScan._();
  static $pb.GeneratedMessage $_createMessage() => WifiScan._();
  @$core.override
  WifiScan createEmptyInstance() => WifiScan._();
  @$core.pragma('dart2js:noInline')
  static WifiScan getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<WifiScan>(WifiScan.$_createMessage);
  static WifiScan? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<WifiNetwork> get networks => $_getList(0);
}

/// Allowed on the cable and inside an encrypted session only.
class WifiJoin extends $pb.GeneratedMessage {
  factory WifiJoin({
    $core.String? ssid,
    $core.String? password,
  }) {
    final result = WifiJoin._();
    if (ssid != null) result.ssid = ssid;
    if (password != null) result.password = password;
    return result;
  }

  WifiJoin._();

  factory WifiJoin.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WifiJoin()..mergeFromBuffer(data, registry);
  factory WifiJoin.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WifiJoin()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'WifiJoin',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: WifiJoin.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'ssid')
    ..aOS(2, _omitFieldNames ? '' : 'password')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WifiJoin clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WifiJoin copyWith(void Function(WifiJoin) updates) =>
      super.copyWith((message) => updates(message as WifiJoin)) as WifiJoin;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use WifiJoin() / WifiJoin.new instead')
  static WifiJoin create() => WifiJoin._();
  static $pb.GeneratedMessage $_createMessage() => WifiJoin._();
  @$core.override
  WifiJoin createEmptyInstance() => WifiJoin._();
  @$core.pragma('dart2js:noInline')
  static WifiJoin getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<WifiJoin>(WifiJoin.$_createMessage);
  static WifiJoin? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get ssid => $_getSZ(0);
  @$pb.TagNumber(1)
  set ssid($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSsid() => $_has(0);
  @$pb.TagNumber(1)
  void clearSsid() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get password => $_getSZ(1);
  @$pb.TagNumber(2)
  set password($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPassword() => $_has(1);
  @$pb.TagNumber(2)
  void clearPassword() => $_clearField(2);
}

class WifiForget extends $pb.GeneratedMessage {
  factory WifiForget({
    $core.String? ssid,
  }) {
    final result = WifiForget._();
    if (ssid != null) result.ssid = ssid;
    return result;
  }

  WifiForget._();

  factory WifiForget.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WifiForget()..mergeFromBuffer(data, registry);
  factory WifiForget.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WifiForget()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'WifiForget',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: WifiForget.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'ssid')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WifiForget clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WifiForget copyWith(void Function(WifiForget) updates) =>
      super.copyWith((message) => updates(message as WifiForget)) as WifiForget;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use WifiForget() / WifiForget.new instead')
  static WifiForget create() => WifiForget._();
  static $pb.GeneratedMessage $_createMessage() => WifiForget._();
  @$core.override
  WifiForget createEmptyInstance() => WifiForget._();
  @$core.pragma('dart2js:noInline')
  static WifiForget getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<WifiForget>(WifiForget.$_createMessage);
  static WifiForget? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get ssid => $_getSZ(0);
  @$pb.TagNumber(1)
  set ssid($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSsid() => $_has(0);
  @$pb.TagNumber(1)
  void clearSsid() => $_clearField(1);
}

class WifiStatus extends $pb.GeneratedMessage {
  factory WifiStatus({
    $core.bool? connected,
    $core.String? ssid,
    $core.int? rssiDbm,
    $core.String? address,
    LinkRoute? route,
  }) {
    final result = WifiStatus._();
    if (connected != null) result.connected = connected;
    if (ssid != null) result.ssid = ssid;
    if (rssiDbm != null) result.rssiDbm = rssiDbm;
    if (address != null) result.address = address;
    if (route != null) result.route = route;
    return result;
  }

  WifiStatus._();

  factory WifiStatus.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WifiStatus()..mergeFromBuffer(data, registry);
  factory WifiStatus.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WifiStatus()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'WifiStatus',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: WifiStatus.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'connected')
    ..aOS(2, _omitFieldNames ? '' : 'ssid')
    ..aI(3, _omitFieldNames ? '' : 'rssiDbm', fieldType: $pb.PbFieldType.OS3)
    ..aOS(4, _omitFieldNames ? '' : 'address')
    ..aE<LinkRoute>(5, _omitFieldNames ? '' : 'route',
        enumValues: LinkRoute.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WifiStatus clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WifiStatus copyWith(void Function(WifiStatus) updates) =>
      super.copyWith((message) => updates(message as WifiStatus)) as WifiStatus;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use WifiStatus() / WifiStatus.new instead')
  static WifiStatus create() => WifiStatus._();
  static $pb.GeneratedMessage $_createMessage() => WifiStatus._();
  @$core.override
  WifiStatus createEmptyInstance() => WifiStatus._();
  @$core.pragma('dart2js:noInline')
  static WifiStatus getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<WifiStatus>(WifiStatus.$_createMessage);
  static WifiStatus? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get connected => $_getBF(0);
  @$pb.TagNumber(1)
  set connected($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasConnected() => $_has(0);
  @$pb.TagNumber(1)
  void clearConnected() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get ssid => $_getSZ(1);
  @$pb.TagNumber(2)
  set ssid($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSsid() => $_has(1);
  @$pb.TagNumber(2)
  void clearSsid() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get rssiDbm => $_getIZ(2);
  @$pb.TagNumber(3)
  set rssiDbm($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRssiDbm() => $_has(2);
  @$pb.TagNumber(3)
  void clearRssiDbm() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get address => $_getSZ(3);
  @$pb.TagNumber(4)
  set address($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasAddress() => $_has(3);
  @$pb.TagNumber(4)
  void clearAddress() => $_clearField(4);

  @$pb.TagNumber(5)
  LinkRoute get route => $_getN(4);
  @$pb.TagNumber(5)
  set route(LinkRoute value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasRoute() => $_has(4);
  @$pb.TagNumber(5)
  void clearRoute() => $_clearField(5);
}

class RouteSettings extends $pb.GeneratedMessage {
  factory RouteSettings({
    $core.Iterable<LinkRoute>? order,
    $core.Iterable<LinkRoute>? disabled,
  }) {
    final result = RouteSettings._();
    if (order != null) result.order.addAll(order);
    if (disabled != null) result.disabled.addAll(disabled);
    return result;
  }

  RouteSettings._();

  factory RouteSettings.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RouteSettings()..mergeFromBuffer(data, registry);
  factory RouteSettings.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RouteSettings()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RouteSettings',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: RouteSettings.$_createMessage)
    ..pc<LinkRoute>(1, _omitFieldNames ? '' : 'order', $pb.PbFieldType.KE,
        valueOf: LinkRoute.valueOf,
        enumValues: LinkRoute.values,
        defaultEnumValue: LinkRoute.LINK_ROUTE_UNSPECIFIED)
    ..pc<LinkRoute>(2, _omitFieldNames ? '' : 'disabled', $pb.PbFieldType.KE,
        valueOf: LinkRoute.valueOf,
        enumValues: LinkRoute.values,
        defaultEnumValue: LinkRoute.LINK_ROUTE_UNSPECIFIED)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RouteSettings clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RouteSettings copyWith(void Function(RouteSettings) updates) =>
      super.copyWith((message) => updates(message as RouteSettings))
          as RouteSettings;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use RouteSettings() / RouteSettings.new instead')
  static RouteSettings create() => RouteSettings._();
  static $pb.GeneratedMessage $_createMessage() => RouteSettings._();
  @$core.override
  RouteSettings createEmptyInstance() => RouteSettings._();
  @$core.pragma('dart2js:noInline')
  static RouteSettings getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RouteSettings>(
          RouteSettings.$_createMessage);
  static RouteSettings? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<LinkRoute> get order => $_getList(0);

  @$pb.TagNumber(2)
  $pb.PbList<LinkRoute> get disabled => $_getList(1);
}

/// Pairing on the cable: both sides send their P-256 public key.
class PairingOffer extends $pb.GeneratedMessage {
  factory PairingOffer({
    $core.List<$core.int>? publicKey,
    $core.String? name,
  }) {
    final result = PairingOffer._();
    if (publicKey != null) result.publicKey = publicKey;
    if (name != null) result.name = name;
    return result;
  }

  PairingOffer._();

  factory PairingOffer.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PairingOffer()..mergeFromBuffer(data, registry);
  factory PairingOffer.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PairingOffer()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PairingOffer',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: PairingOffer.$_createMessage)
    ..a<$core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'publicKey', $pb.PbFieldType.OY)
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PairingOffer clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PairingOffer copyWith(void Function(PairingOffer) updates) =>
      super.copyWith((message) => updates(message as PairingOffer))
          as PairingOffer;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PairingOffer() / PairingOffer.new instead')
  static PairingOffer create() => PairingOffer._();
  static $pb.GeneratedMessage $_createMessage() => PairingOffer._();
  @$core.override
  PairingOffer createEmptyInstance() => PairingOffer._();
  @$core.pragma('dart2js:noInline')
  static PairingOffer getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PairingOffer>(
          PairingOffer.$_createMessage);
  static PairingOffer? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get publicKey => $_getN(0);
  @$pb.TagNumber(1)
  set publicKey($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPublicKey() => $_has(0);
  @$pb.TagNumber(1)
  void clearPublicKey() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => $_clearField(2);
}

class PairingStatus extends $pb.GeneratedMessage {
  factory PairingStatus({
    PairingState? state,
    $core.int? secondsLeft,
  }) {
    final result = PairingStatus._();
    if (state != null) result.state = state;
    if (secondsLeft != null) result.secondsLeft = secondsLeft;
    return result;
  }

  PairingStatus._();

  factory PairingStatus.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PairingStatus()..mergeFromBuffer(data, registry);
  factory PairingStatus.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PairingStatus()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PairingStatus',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: PairingStatus.$_createMessage)
    ..aE<PairingState>(1, _omitFieldNames ? '' : 'state',
        enumValues: PairingState.values)
    ..aI(2, _omitFieldNames ? '' : 'secondsLeft',
        fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PairingStatus clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PairingStatus copyWith(void Function(PairingStatus) updates) =>
      super.copyWith((message) => updates(message as PairingStatus))
          as PairingStatus;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PairingStatus() / PairingStatus.new instead')
  static PairingStatus create() => PairingStatus._();
  static $pb.GeneratedMessage $_createMessage() => PairingStatus._();
  @$core.override
  PairingStatus createEmptyInstance() => PairingStatus._();
  @$core.pragma('dart2js:noInline')
  static PairingStatus getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PairingStatus>(
          PairingStatus.$_createMessage);
  static PairingStatus? _defaultInstance;

  @$pb.TagNumber(1)
  PairingState get state => $_getN(0);
  @$pb.TagNumber(1)
  set state(PairingState value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasState() => $_has(0);
  @$pb.TagNumber(1)
  void clearState() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get secondsLeft => $_getIZ(1);
  @$pb.TagNumber(2)
  set secondsLeft($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSecondsLeft() => $_has(1);
  @$pb.TagNumber(2)
  void clearSecondsLeft() => $_clearField(2);
}

class Pairing extends $pb.GeneratedMessage {
  factory Pairing({
    $core.List<$core.int>? id,
    $core.String? name,
    $fixnum.Int64? lastSeenMs,
  }) {
    final result = Pairing._();
    if (id != null) result.id = id;
    if (name != null) result.name = name;
    if (lastSeenMs != null) result.lastSeenMs = lastSeenMs;
    return result;
  }

  Pairing._();

  factory Pairing.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Pairing()..mergeFromBuffer(data, registry);
  factory Pairing.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Pairing()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Pairing',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: Pairing.$_createMessage)
    ..a<$core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'id', $pb.PbFieldType.OY)
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..a<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'lastSeenMs', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Pairing clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Pairing copyWith(void Function(Pairing) updates) =>
      super.copyWith((message) => updates(message as Pairing)) as Pairing;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Pairing() / Pairing.new instead')
  static Pairing create() => Pairing._();
  static $pb.GeneratedMessage $_createMessage() => Pairing._();
  @$core.override
  Pairing createEmptyInstance() => Pairing._();
  @$core.pragma('dart2js:noInline')
  static Pairing getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Pairing>(Pairing.$_createMessage);
  static Pairing? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get id => $_getN(0);
  @$pb.TagNumber(1)
  set id($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get lastSeenMs => $_getI64(2);
  @$pb.TagNumber(3)
  set lastSeenMs($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLastSeenMs() => $_has(2);
  @$pb.TagNumber(3)
  void clearLastSeenMs() => $_clearField(3);
}

class PairingList extends $pb.GeneratedMessage {
  factory PairingList({
    $core.Iterable<Pairing>? pairings,
  }) {
    final result = PairingList._();
    if (pairings != null) result.pairings.addAll(pairings);
    return result;
  }

  PairingList._();

  factory PairingList.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PairingList()..mergeFromBuffer(data, registry);
  factory PairingList.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PairingList()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PairingList',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: PairingList.$_createMessage)
    ..pPM<Pairing>(1, _omitFieldNames ? '' : 'pairings',
        subBuilder: Pairing.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PairingList clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PairingList copyWith(void Function(PairingList) updates) =>
      super.copyWith((message) => updates(message as PairingList))
          as PairingList;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PairingList() / PairingList.new instead')
  static PairingList create() => PairingList._();
  static $pb.GeneratedMessage $_createMessage() => PairingList._();
  @$core.override
  PairingList createEmptyInstance() => PairingList._();
  @$core.pragma('dart2js:noInline')
  static PairingList getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PairingList>(
          PairingList.$_createMessage);
  static PairingList? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<Pairing> get pairings => $_getList(0);
}

class PairingRemove extends $pb.GeneratedMessage {
  factory PairingRemove({
    $core.List<$core.int>? id,
  }) {
    final result = PairingRemove._();
    if (id != null) result.id = id;
    return result;
  }

  PairingRemove._();

  factory PairingRemove.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PairingRemove()..mergeFromBuffer(data, registry);
  factory PairingRemove.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PairingRemove()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PairingRemove',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: PairingRemove.$_createMessage)
    ..a<$core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'id', $pb.PbFieldType.OY)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PairingRemove clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PairingRemove copyWith(void Function(PairingRemove) updates) =>
      super.copyWith((message) => updates(message as PairingRemove))
          as PairingRemove;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PairingRemove() / PairingRemove.new instead')
  static PairingRemove create() => PairingRemove._();
  static $pb.GeneratedMessage $_createMessage() => PairingRemove._();
  @$core.override
  PairingRemove createEmptyInstance() => PairingRemove._();
  @$core.pragma('dart2js:noInline')
  static PairingRemove getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PairingRemove>(
          PairingRemove.$_createMessage);
  static PairingRemove? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get id => $_getN(0);
  @$pb.TagNumber(1)
  set id($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);
}

class ModuleDiagnostics extends $pb.GeneratedMessage {
  factory ModuleDiagnostics({
    $core.List<$core.int>? moduleUid,
    $core.int? frames,
    $core.int? crcErrors,
    $core.int? retries,
  }) {
    final result = ModuleDiagnostics._();
    if (moduleUid != null) result.moduleUid = moduleUid;
    if (frames != null) result.frames = frames;
    if (crcErrors != null) result.crcErrors = crcErrors;
    if (retries != null) result.retries = retries;
    return result;
  }

  ModuleDiagnostics._();

  factory ModuleDiagnostics.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ModuleDiagnostics()..mergeFromBuffer(data, registry);
  factory ModuleDiagnostics.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ModuleDiagnostics()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ModuleDiagnostics',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: ModuleDiagnostics.$_createMessage)
    ..a<$core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'moduleUid', $pb.PbFieldType.OY)
    ..aI(2, _omitFieldNames ? '' : 'frames', fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'crcErrors', fieldType: $pb.PbFieldType.OU3)
    ..aI(4, _omitFieldNames ? '' : 'retries', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ModuleDiagnostics clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ModuleDiagnostics copyWith(void Function(ModuleDiagnostics) updates) =>
      super.copyWith((message) => updates(message as ModuleDiagnostics))
          as ModuleDiagnostics;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ModuleDiagnostics() / ModuleDiagnostics.new instead')
  static ModuleDiagnostics create() => ModuleDiagnostics._();
  static $pb.GeneratedMessage $_createMessage() => ModuleDiagnostics._();
  @$core.override
  ModuleDiagnostics createEmptyInstance() => ModuleDiagnostics._();
  @$core.pragma('dart2js:noInline')
  static ModuleDiagnostics getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ModuleDiagnostics>(
          ModuleDiagnostics.$_createMessage);
  static ModuleDiagnostics? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get moduleUid => $_getN(0);
  @$pb.TagNumber(1)
  set moduleUid($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasModuleUid() => $_has(0);
  @$pb.TagNumber(1)
  void clearModuleUid() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get frames => $_getIZ(1);
  @$pb.TagNumber(2)
  set frames($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFrames() => $_has(1);
  @$pb.TagNumber(2)
  void clearFrames() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get crcErrors => $_getIZ(2);
  @$pb.TagNumber(3)
  set crcErrors($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCrcErrors() => $_has(2);
  @$pb.TagNumber(3)
  void clearCrcErrors() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get retries => $_getIZ(3);
  @$pb.TagNumber(4)
  set retries($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasRetries() => $_has(3);
  @$pb.TagNumber(4)
  void clearRetries() => $_clearField(4);
}

class Diagnostics extends $pb.GeneratedMessage {
  factory Diagnostics({
    $core.int? uptimeS,
    $core.int? freeHeap,
    $core.int? framesIn,
    $core.int? framesOut,
    $core.int? crcErrors,
    $core.Iterable<ModuleDiagnostics>? modules,
  }) {
    final result = Diagnostics._();
    if (uptimeS != null) result.uptimeS = uptimeS;
    if (freeHeap != null) result.freeHeap = freeHeap;
    if (framesIn != null) result.framesIn = framesIn;
    if (framesOut != null) result.framesOut = framesOut;
    if (crcErrors != null) result.crcErrors = crcErrors;
    if (modules != null) result.modules.addAll(modules);
    return result;
  }

  Diagnostics._();

  factory Diagnostics.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Diagnostics()..mergeFromBuffer(data, registry);
  factory Diagnostics.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Diagnostics()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Diagnostics',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: Diagnostics.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'uptimeS', fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'freeHeap', fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'framesIn', fieldType: $pb.PbFieldType.OU3)
    ..aI(4, _omitFieldNames ? '' : 'framesOut', fieldType: $pb.PbFieldType.OU3)
    ..aI(5, _omitFieldNames ? '' : 'crcErrors', fieldType: $pb.PbFieldType.OU3)
    ..pPM<ModuleDiagnostics>(6, _omitFieldNames ? '' : 'modules',
        subBuilder: ModuleDiagnostics.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Diagnostics clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Diagnostics copyWith(void Function(Diagnostics) updates) =>
      super.copyWith((message) => updates(message as Diagnostics))
          as Diagnostics;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Diagnostics() / Diagnostics.new instead')
  static Diagnostics create() => Diagnostics._();
  static $pb.GeneratedMessage $_createMessage() => Diagnostics._();
  @$core.override
  Diagnostics createEmptyInstance() => Diagnostics._();
  @$core.pragma('dart2js:noInline')
  static Diagnostics getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Diagnostics>(
          Diagnostics.$_createMessage);
  static Diagnostics? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get uptimeS => $_getIZ(0);
  @$pb.TagNumber(1)
  set uptimeS($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUptimeS() => $_has(0);
  @$pb.TagNumber(1)
  void clearUptimeS() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get freeHeap => $_getIZ(1);
  @$pb.TagNumber(2)
  set freeHeap($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFreeHeap() => $_has(1);
  @$pb.TagNumber(2)
  void clearFreeHeap() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get framesIn => $_getIZ(2);
  @$pb.TagNumber(3)
  set framesIn($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasFramesIn() => $_has(2);
  @$pb.TagNumber(3)
  void clearFramesIn() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get framesOut => $_getIZ(3);
  @$pb.TagNumber(4)
  set framesOut($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasFramesOut() => $_has(3);
  @$pb.TagNumber(4)
  void clearFramesOut() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get crcErrors => $_getIZ(4);
  @$pb.TagNumber(5)
  set crcErrors($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasCrcErrors() => $_has(4);
  @$pb.TagNumber(5)
  void clearCrcErrors() => $_clearField(5);

  @$pb.TagNumber(6)
  $pb.PbList<ModuleDiagnostics> get modules => $_getList(5);
}

/// For a service report. Times are Unix seconds, 0 = the device did not know the time or it never happened.
class DeviceLog extends $pb.GeneratedMessage {
  factory DeviceLog({
    $core.int? uptimeS,
    RestartReason? lastRestart,
    $core.int? lastRestartTime,
    $core.int? restartsAfterFault,
    StartTest? lastFailedTest,
    $core.int? lastFailedTestTime,
    $core.int? rollbacks,
    $core.int? hardwareTestTime,
    $core.int? hardwareTestWarnings,
  }) {
    final result = DeviceLog._();
    if (uptimeS != null) result.uptimeS = uptimeS;
    if (lastRestart != null) result.lastRestart = lastRestart;
    if (lastRestartTime != null) result.lastRestartTime = lastRestartTime;
    if (restartsAfterFault != null)
      result.restartsAfterFault = restartsAfterFault;
    if (lastFailedTest != null) result.lastFailedTest = lastFailedTest;
    if (lastFailedTestTime != null)
      result.lastFailedTestTime = lastFailedTestTime;
    if (rollbacks != null) result.rollbacks = rollbacks;
    if (hardwareTestTime != null) result.hardwareTestTime = hardwareTestTime;
    if (hardwareTestWarnings != null)
      result.hardwareTestWarnings = hardwareTestWarnings;
    return result;
  }

  DeviceLog._();

  factory DeviceLog.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceLog()..mergeFromBuffer(data, registry);
  factory DeviceLog.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceLog()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeviceLog',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: DeviceLog.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'uptimeS', fieldType: $pb.PbFieldType.OU3)
    ..aE<RestartReason>(2, _omitFieldNames ? '' : 'lastRestart',
        enumValues: RestartReason.values)
    ..aI(3, _omitFieldNames ? '' : 'lastRestartTime',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(4, _omitFieldNames ? '' : 'restartsAfterFault',
        fieldType: $pb.PbFieldType.OU3)
    ..aE<StartTest>(5, _omitFieldNames ? '' : 'lastFailedTest',
        enumValues: StartTest.values)
    ..aI(6, _omitFieldNames ? '' : 'lastFailedTestTime',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(7, _omitFieldNames ? '' : 'rollbacks', fieldType: $pb.PbFieldType.OU3)
    ..aI(8, _omitFieldNames ? '' : 'hardwareTestTime',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(9, _omitFieldNames ? '' : 'hardwareTestWarnings',
        fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceLog clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceLog copyWith(void Function(DeviceLog) updates) =>
      super.copyWith((message) => updates(message as DeviceLog)) as DeviceLog;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DeviceLog() / DeviceLog.new instead')
  static DeviceLog create() => DeviceLog._();
  static $pb.GeneratedMessage $_createMessage() => DeviceLog._();
  @$core.override
  DeviceLog createEmptyInstance() => DeviceLog._();
  @$core.pragma('dart2js:noInline')
  static DeviceLog getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeviceLog>(DeviceLog.$_createMessage);
  static DeviceLog? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get uptimeS => $_getIZ(0);
  @$pb.TagNumber(1)
  set uptimeS($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUptimeS() => $_has(0);
  @$pb.TagNumber(1)
  void clearUptimeS() => $_clearField(1);

  @$pb.TagNumber(2)
  RestartReason get lastRestart => $_getN(1);
  @$pb.TagNumber(2)
  set lastRestart(RestartReason value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasLastRestart() => $_has(1);
  @$pb.TagNumber(2)
  void clearLastRestart() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get lastRestartTime => $_getIZ(2);
  @$pb.TagNumber(3)
  set lastRestartTime($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLastRestartTime() => $_has(2);
  @$pb.TagNumber(3)
  void clearLastRestartTime() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get restartsAfterFault => $_getIZ(3);
  @$pb.TagNumber(4)
  set restartsAfterFault($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasRestartsAfterFault() => $_has(3);
  @$pb.TagNumber(4)
  void clearRestartsAfterFault() => $_clearField(4);

  @$pb.TagNumber(5)
  StartTest get lastFailedTest => $_getN(4);
  @$pb.TagNumber(5)
  set lastFailedTest(StartTest value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasLastFailedTest() => $_has(4);
  @$pb.TagNumber(5)
  void clearLastFailedTest() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get lastFailedTestTime => $_getIZ(5);
  @$pb.TagNumber(6)
  set lastFailedTestTime($core.int value) => $_setUnsignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasLastFailedTestTime() => $_has(5);
  @$pb.TagNumber(6)
  void clearLastFailedTestTime() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.int get rollbacks => $_getIZ(6);
  @$pb.TagNumber(7)
  set rollbacks($core.int value) => $_setUnsignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasRollbacks() => $_has(6);
  @$pb.TagNumber(7)
  void clearRollbacks() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.int get hardwareTestTime => $_getIZ(7);
  @$pb.TagNumber(8)
  set hardwareTestTime($core.int value) => $_setUnsignedInt32(7, value);
  @$pb.TagNumber(8)
  $core.bool hasHardwareTestTime() => $_has(7);
  @$pb.TagNumber(8)
  void clearHardwareTestTime() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.int get hardwareTestWarnings => $_getIZ(8);
  @$pb.TagNumber(9)
  set hardwareTestWarnings($core.int value) => $_setUnsignedInt32(8, value);
  @$pb.TagNumber(9)
  $core.bool hasHardwareTestWarnings() => $_has(8);
  @$pb.TagNumber(9)
  void clearHardwareTestWarnings() => $_clearField(9);
}

/// The receiver sends the same number back. Measures the latency of the link.
class Ping extends $pb.GeneratedMessage {
  factory Ping({
    $core.int? number,
    $core.bool? reply,
  }) {
    final result = Ping._();
    if (number != null) result.number = number;
    if (reply != null) result.reply = reply;
    return result;
  }

  Ping._();

  factory Ping.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Ping()..mergeFromBuffer(data, registry);
  factory Ping.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Ping()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Ping',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: Ping.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'number', fieldType: $pb.PbFieldType.OU3)
    ..aOB(2, _omitFieldNames ? '' : 'reply')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Ping clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Ping copyWith(void Function(Ping) updates) =>
      super.copyWith((message) => updates(message as Ping)) as Ping;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Ping() / Ping.new instead')
  static Ping create() => Ping._();
  static $pb.GeneratedMessage $_createMessage() => Ping._();
  @$core.override
  Ping createEmptyInstance() => Ping._();
  @$core.pragma('dart2js:noInline')
  static Ping getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Ping>(Ping.$_createMessage);
  static Ping? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get number => $_getIZ(0);
  @$pb.TagNumber(1)
  set number($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasNumber() => $_has(0);
  @$pb.TagNumber(1)
  void clearNumber() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get reply => $_getBF(1);
  @$pb.TagNumber(2)
  set reply($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasReply() => $_has(1);
  @$pb.TagNumber(2)
  void clearReply() => $_clearField(2);
}

enum CommanderMessage_Body {
  hello,
  helloAck,
  result,
  request,
  ping,
  keyEvent,
  encoderEvent,
  faderEvent,
  keyPage,
  stateUpdate,
  levels,
  sessionState,
  inventory,
  moduleEvent,
  identify,
  versions,
  profileList,
  profileRead,
  profileDelete,
  profileActivate,
  transferBegin,
  transferProgress,
  transferEnd,
  keyFileList,
  keyFileDelete,
  firmwareInstall,
  firmwareStatus,
  firmwareOffer,
  firmwareAnswer,
  firmwareGoBack,
  powerStatus,
  batteryStatus,
  settings,
  faderCalibrate,
  factoryReset,
  wifiScan,
  wifiJoin,
  wifiForget,
  wifiStatus,
  routeSettings,
  pairingOffer,
  pairingStatus,
  pairingList,
  pairingRemove,
  diagnostics,
  deviceLog,
  demoStart,
  demoStop,
  demoState,
  tourState,
  projectRequest,
  projectStatus,
  unlockChallenge,
  unlock,
  tourStop,
  lockState,
  projectOffer,
  tourStart,
  lockChange,
  demoControl,
  lockCodeStatus,
  notSet
}

class CommanderMessage extends $pb.GeneratedMessage {
  factory CommanderMessage({
    Hello? hello,
    HelloAck? helloAck,
    Result? result,
    Request? request,
    Ping? ping,
    KeyEvent? keyEvent,
    EncoderEvent? encoderEvent,
    FaderEvent? faderEvent,
    KeyPage? keyPage,
    StateUpdate? stateUpdate,
    Levels? levels,
    SessionState? sessionState,
    Inventory? inventory,
    ModuleEvent? moduleEvent,
    Identify? identify,
    Versions? versions,
    ProfileList? profileList,
    ProfileRead? profileRead,
    ProfileDelete? profileDelete,
    ProfileActivate? profileActivate,
    TransferBegin? transferBegin,
    TransferProgress? transferProgress,
    TransferEnd? transferEnd,
    KeyFileList? keyFileList,
    KeyFileDelete? keyFileDelete,
    FirmwareInstall? firmwareInstall,
    FirmwareStatus? firmwareStatus,
    FirmwareOffer? firmwareOffer,
    FirmwareAnswer? firmwareAnswer,
    FirmwareGoBack? firmwareGoBack,
    PowerStatus? powerStatus,
    BatteryStatus? batteryStatus,
    Settings? settings,
    FaderCalibrate? faderCalibrate,
    FactoryReset? factoryReset,
    WifiScan? wifiScan,
    WifiJoin? wifiJoin,
    WifiForget? wifiForget,
    WifiStatus? wifiStatus,
    RouteSettings? routeSettings,
    PairingOffer? pairingOffer,
    PairingStatus? pairingStatus,
    PairingList? pairingList,
    PairingRemove? pairingRemove,
    Diagnostics? diagnostics,
    DeviceLog? deviceLog,
    DemoStart? demoStart,
    DemoStop? demoStop,
    DemoState? demoState,
    TourState? tourState,
    ProjectRequest? projectRequest,
    ProjectStatus? projectStatus,
    UnlockChallenge? unlockChallenge,
    Unlock? unlock,
    TourStop? tourStop,
    LockState? lockState,
    ProjectOffer? projectOffer,
    TourStart? tourStart,
    LockChange? lockChange,
    DemoControl? demoControl,
    LockCodeStatus? lockCodeStatus,
  }) {
    final result$ = CommanderMessage._();
    if (hello != null) result$.hello = hello;
    if (helloAck != null) result$.helloAck = helloAck;
    if (result != null) result$.result = result;
    if (request != null) result$.request = request;
    if (ping != null) result$.ping = ping;
    if (keyEvent != null) result$.keyEvent = keyEvent;
    if (encoderEvent != null) result$.encoderEvent = encoderEvent;
    if (faderEvent != null) result$.faderEvent = faderEvent;
    if (keyPage != null) result$.keyPage = keyPage;
    if (stateUpdate != null) result$.stateUpdate = stateUpdate;
    if (levels != null) result$.levels = levels;
    if (sessionState != null) result$.sessionState = sessionState;
    if (inventory != null) result$.inventory = inventory;
    if (moduleEvent != null) result$.moduleEvent = moduleEvent;
    if (identify != null) result$.identify = identify;
    if (versions != null) result$.versions = versions;
    if (profileList != null) result$.profileList = profileList;
    if (profileRead != null) result$.profileRead = profileRead;
    if (profileDelete != null) result$.profileDelete = profileDelete;
    if (profileActivate != null) result$.profileActivate = profileActivate;
    if (transferBegin != null) result$.transferBegin = transferBegin;
    if (transferProgress != null) result$.transferProgress = transferProgress;
    if (transferEnd != null) result$.transferEnd = transferEnd;
    if (keyFileList != null) result$.keyFileList = keyFileList;
    if (keyFileDelete != null) result$.keyFileDelete = keyFileDelete;
    if (firmwareInstall != null) result$.firmwareInstall = firmwareInstall;
    if (firmwareStatus != null) result$.firmwareStatus = firmwareStatus;
    if (firmwareOffer != null) result$.firmwareOffer = firmwareOffer;
    if (firmwareAnswer != null) result$.firmwareAnswer = firmwareAnswer;
    if (firmwareGoBack != null) result$.firmwareGoBack = firmwareGoBack;
    if (powerStatus != null) result$.powerStatus = powerStatus;
    if (batteryStatus != null) result$.batteryStatus = batteryStatus;
    if (settings != null) result$.settings = settings;
    if (faderCalibrate != null) result$.faderCalibrate = faderCalibrate;
    if (factoryReset != null) result$.factoryReset = factoryReset;
    if (wifiScan != null) result$.wifiScan = wifiScan;
    if (wifiJoin != null) result$.wifiJoin = wifiJoin;
    if (wifiForget != null) result$.wifiForget = wifiForget;
    if (wifiStatus != null) result$.wifiStatus = wifiStatus;
    if (routeSettings != null) result$.routeSettings = routeSettings;
    if (pairingOffer != null) result$.pairingOffer = pairingOffer;
    if (pairingStatus != null) result$.pairingStatus = pairingStatus;
    if (pairingList != null) result$.pairingList = pairingList;
    if (pairingRemove != null) result$.pairingRemove = pairingRemove;
    if (diagnostics != null) result$.diagnostics = diagnostics;
    if (deviceLog != null) result$.deviceLog = deviceLog;
    if (demoStart != null) result$.demoStart = demoStart;
    if (demoStop != null) result$.demoStop = demoStop;
    if (demoState != null) result$.demoState = demoState;
    if (tourState != null) result$.tourState = tourState;
    if (projectRequest != null) result$.projectRequest = projectRequest;
    if (projectStatus != null) result$.projectStatus = projectStatus;
    if (unlockChallenge != null) result$.unlockChallenge = unlockChallenge;
    if (unlock != null) result$.unlock = unlock;
    if (tourStop != null) result$.tourStop = tourStop;
    if (lockState != null) result$.lockState = lockState;
    if (projectOffer != null) result$.projectOffer = projectOffer;
    if (tourStart != null) result$.tourStart = tourStart;
    if (lockChange != null) result$.lockChange = lockChange;
    if (demoControl != null) result$.demoControl = demoControl;
    if (lockCodeStatus != null) result$.lockCodeStatus = lockCodeStatus;
    return result$;
  }

  CommanderMessage._();

  factory CommanderMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CommanderMessage()..mergeFromBuffer(data, registry);
  factory CommanderMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CommanderMessage()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, CommanderMessage_Body>
      _CommanderMessage_BodyByTag = {
    1: CommanderMessage_Body.hello,
    2: CommanderMessage_Body.helloAck,
    3: CommanderMessage_Body.result,
    4: CommanderMessage_Body.request,
    5: CommanderMessage_Body.ping,
    10: CommanderMessage_Body.keyEvent,
    11: CommanderMessage_Body.encoderEvent,
    12: CommanderMessage_Body.faderEvent,
    13: CommanderMessage_Body.keyPage,
    20: CommanderMessage_Body.stateUpdate,
    21: CommanderMessage_Body.levels,
    22: CommanderMessage_Body.sessionState,
    30: CommanderMessage_Body.inventory,
    31: CommanderMessage_Body.moduleEvent,
    32: CommanderMessage_Body.identify,
    33: CommanderMessage_Body.versions,
    40: CommanderMessage_Body.profileList,
    41: CommanderMessage_Body.profileRead,
    42: CommanderMessage_Body.profileDelete,
    43: CommanderMessage_Body.profileActivate,
    50: CommanderMessage_Body.transferBegin,
    51: CommanderMessage_Body.transferProgress,
    52: CommanderMessage_Body.transferEnd,
    53: CommanderMessage_Body.keyFileList,
    54: CommanderMessage_Body.keyFileDelete,
    60: CommanderMessage_Body.firmwareInstall,
    61: CommanderMessage_Body.firmwareStatus,
    62: CommanderMessage_Body.firmwareOffer,
    63: CommanderMessage_Body.firmwareAnswer,
    64: CommanderMessage_Body.firmwareGoBack,
    70: CommanderMessage_Body.powerStatus,
    71: CommanderMessage_Body.batteryStatus,
    80: CommanderMessage_Body.settings,
    81: CommanderMessage_Body.faderCalibrate,
    82: CommanderMessage_Body.factoryReset,
    90: CommanderMessage_Body.wifiScan,
    91: CommanderMessage_Body.wifiJoin,
    92: CommanderMessage_Body.wifiForget,
    93: CommanderMessage_Body.wifiStatus,
    94: CommanderMessage_Body.routeSettings,
    100: CommanderMessage_Body.pairingOffer,
    101: CommanderMessage_Body.pairingStatus,
    102: CommanderMessage_Body.pairingList,
    103: CommanderMessage_Body.pairingRemove,
    110: CommanderMessage_Body.diagnostics,
    111: CommanderMessage_Body.deviceLog,
    120: CommanderMessage_Body.demoStart,
    121: CommanderMessage_Body.demoStop,
    122: CommanderMessage_Body.demoState,
    123: CommanderMessage_Body.tourState,
    124: CommanderMessage_Body.projectRequest,
    125: CommanderMessage_Body.projectStatus,
    126: CommanderMessage_Body.unlockChallenge,
    127: CommanderMessage_Body.unlock,
    128: CommanderMessage_Body.tourStop,
    129: CommanderMessage_Body.lockState,
    130: CommanderMessage_Body.projectOffer,
    131: CommanderMessage_Body.tourStart,
    132: CommanderMessage_Body.lockChange,
    133: CommanderMessage_Body.demoControl,
    134: CommanderMessage_Body.lockCodeStatus,
    0: CommanderMessage_Body.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CommanderMessage',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'moonbase.commander.v1'),
      createEmptyInstance: CommanderMessage.$_createMessage)
    ..oo(0, [
      1,
      2,
      3,
      4,
      5,
      10,
      11,
      12,
      13,
      20,
      21,
      22,
      30,
      31,
      32,
      33,
      40,
      41,
      42,
      43,
      50,
      51,
      52,
      53,
      54,
      60,
      61,
      62,
      63,
      64,
      70,
      71,
      80,
      81,
      82,
      90,
      91,
      92,
      93,
      94,
      100,
      101,
      102,
      103,
      110,
      111,
      120,
      121,
      122,
      123,
      124,
      125,
      126,
      127,
      128,
      129,
      130,
      131,
      132,
      133,
      134
    ])
    ..aOM<Hello>(1, _omitFieldNames ? '' : 'hello',
        subBuilder: Hello.$_createMessage)
    ..aOM<HelloAck>(2, _omitFieldNames ? '' : 'helloAck',
        subBuilder: HelloAck.$_createMessage)
    ..aOM<Result>(3, _omitFieldNames ? '' : 'result',
        subBuilder: Result.$_createMessage)
    ..aOM<Request>(4, _omitFieldNames ? '' : 'request',
        subBuilder: Request.$_createMessage)
    ..aOM<Ping>(5, _omitFieldNames ? '' : 'ping',
        subBuilder: Ping.$_createMessage)
    ..aOM<KeyEvent>(10, _omitFieldNames ? '' : 'keyEvent',
        subBuilder: KeyEvent.$_createMessage)
    ..aOM<EncoderEvent>(11, _omitFieldNames ? '' : 'encoderEvent',
        subBuilder: EncoderEvent.$_createMessage)
    ..aOM<FaderEvent>(12, _omitFieldNames ? '' : 'faderEvent',
        subBuilder: FaderEvent.$_createMessage)
    ..aOM<KeyPage>(13, _omitFieldNames ? '' : 'keyPage',
        subBuilder: KeyPage.$_createMessage)
    ..aOM<StateUpdate>(20, _omitFieldNames ? '' : 'stateUpdate',
        subBuilder: StateUpdate.$_createMessage)
    ..aOM<Levels>(21, _omitFieldNames ? '' : 'levels',
        subBuilder: Levels.$_createMessage)
    ..aOM<SessionState>(22, _omitFieldNames ? '' : 'sessionState',
        subBuilder: SessionState.$_createMessage)
    ..aOM<Inventory>(30, _omitFieldNames ? '' : 'inventory',
        subBuilder: Inventory.$_createMessage)
    ..aOM<ModuleEvent>(31, _omitFieldNames ? '' : 'moduleEvent',
        subBuilder: ModuleEvent.$_createMessage)
    ..aOM<Identify>(32, _omitFieldNames ? '' : 'identify',
        subBuilder: Identify.$_createMessage)
    ..aOM<Versions>(33, _omitFieldNames ? '' : 'versions',
        subBuilder: Versions.$_createMessage)
    ..aOM<ProfileList>(40, _omitFieldNames ? '' : 'profileList',
        subBuilder: ProfileList.$_createMessage)
    ..aOM<ProfileRead>(41, _omitFieldNames ? '' : 'profileRead',
        subBuilder: ProfileRead.$_createMessage)
    ..aOM<ProfileDelete>(42, _omitFieldNames ? '' : 'profileDelete',
        subBuilder: ProfileDelete.$_createMessage)
    ..aOM<ProfileActivate>(43, _omitFieldNames ? '' : 'profileActivate',
        subBuilder: ProfileActivate.$_createMessage)
    ..aOM<TransferBegin>(50, _omitFieldNames ? '' : 'transferBegin',
        subBuilder: TransferBegin.$_createMessage)
    ..aOM<TransferProgress>(51, _omitFieldNames ? '' : 'transferProgress',
        subBuilder: TransferProgress.$_createMessage)
    ..aOM<TransferEnd>(52, _omitFieldNames ? '' : 'transferEnd',
        subBuilder: TransferEnd.$_createMessage)
    ..aOM<KeyFileList>(53, _omitFieldNames ? '' : 'keyFileList',
        subBuilder: KeyFileList.$_createMessage)
    ..aOM<KeyFileDelete>(54, _omitFieldNames ? '' : 'keyFileDelete',
        subBuilder: KeyFileDelete.$_createMessage)
    ..aOM<FirmwareInstall>(60, _omitFieldNames ? '' : 'firmwareInstall',
        subBuilder: FirmwareInstall.$_createMessage)
    ..aOM<FirmwareStatus>(61, _omitFieldNames ? '' : 'firmwareStatus',
        subBuilder: FirmwareStatus.$_createMessage)
    ..aOM<FirmwareOffer>(62, _omitFieldNames ? '' : 'firmwareOffer',
        subBuilder: FirmwareOffer.$_createMessage)
    ..aOM<FirmwareAnswer>(63, _omitFieldNames ? '' : 'firmwareAnswer',
        subBuilder: FirmwareAnswer.$_createMessage)
    ..aOM<FirmwareGoBack>(64, _omitFieldNames ? '' : 'firmwareGoBack',
        subBuilder: FirmwareGoBack.$_createMessage)
    ..aOM<PowerStatus>(70, _omitFieldNames ? '' : 'powerStatus',
        subBuilder: PowerStatus.$_createMessage)
    ..aOM<BatteryStatus>(71, _omitFieldNames ? '' : 'batteryStatus',
        subBuilder: BatteryStatus.$_createMessage)
    ..aOM<Settings>(80, _omitFieldNames ? '' : 'settings',
        subBuilder: Settings.$_createMessage)
    ..aOM<FaderCalibrate>(81, _omitFieldNames ? '' : 'faderCalibrate',
        subBuilder: FaderCalibrate.$_createMessage)
    ..aOM<FactoryReset>(82, _omitFieldNames ? '' : 'factoryReset',
        subBuilder: FactoryReset.$_createMessage)
    ..aOM<WifiScan>(90, _omitFieldNames ? '' : 'wifiScan',
        subBuilder: WifiScan.$_createMessage)
    ..aOM<WifiJoin>(91, _omitFieldNames ? '' : 'wifiJoin',
        subBuilder: WifiJoin.$_createMessage)
    ..aOM<WifiForget>(92, _omitFieldNames ? '' : 'wifiForget',
        subBuilder: WifiForget.$_createMessage)
    ..aOM<WifiStatus>(93, _omitFieldNames ? '' : 'wifiStatus',
        subBuilder: WifiStatus.$_createMessage)
    ..aOM<RouteSettings>(94, _omitFieldNames ? '' : 'routeSettings',
        subBuilder: RouteSettings.$_createMessage)
    ..aOM<PairingOffer>(100, _omitFieldNames ? '' : 'pairingOffer',
        subBuilder: PairingOffer.$_createMessage)
    ..aOM<PairingStatus>(101, _omitFieldNames ? '' : 'pairingStatus',
        subBuilder: PairingStatus.$_createMessage)
    ..aOM<PairingList>(102, _omitFieldNames ? '' : 'pairingList',
        subBuilder: PairingList.$_createMessage)
    ..aOM<PairingRemove>(103, _omitFieldNames ? '' : 'pairingRemove',
        subBuilder: PairingRemove.$_createMessage)
    ..aOM<Diagnostics>(110, _omitFieldNames ? '' : 'diagnostics',
        subBuilder: Diagnostics.$_createMessage)
    ..aOM<DeviceLog>(111, _omitFieldNames ? '' : 'deviceLog',
        subBuilder: DeviceLog.$_createMessage)
    ..aOM<DemoStart>(120, _omitFieldNames ? '' : 'demoStart',
        subBuilder: DemoStart.$_createMessage)
    ..aOM<DemoStop>(121, _omitFieldNames ? '' : 'demoStop',
        subBuilder: DemoStop.$_createMessage)
    ..aOM<DemoState>(122, _omitFieldNames ? '' : 'demoState',
        subBuilder: DemoState.$_createMessage)
    ..aOM<TourState>(123, _omitFieldNames ? '' : 'tourState',
        subBuilder: TourState.$_createMessage)
    ..aOM<ProjectRequest>(124, _omitFieldNames ? '' : 'projectRequest',
        subBuilder: ProjectRequest.$_createMessage)
    ..aOM<ProjectStatus>(125, _omitFieldNames ? '' : 'projectStatus',
        subBuilder: ProjectStatus.$_createMessage)
    ..aOM<UnlockChallenge>(126, _omitFieldNames ? '' : 'unlockChallenge',
        subBuilder: UnlockChallenge.$_createMessage)
    ..aOM<Unlock>(127, _omitFieldNames ? '' : 'unlock',
        subBuilder: Unlock.$_createMessage)
    ..aOM<TourStop>(128, _omitFieldNames ? '' : 'tourStop',
        subBuilder: TourStop.$_createMessage)
    ..aOM<LockState>(129, _omitFieldNames ? '' : 'lockState',
        subBuilder: LockState.$_createMessage)
    ..aOM<ProjectOffer>(130, _omitFieldNames ? '' : 'projectOffer',
        subBuilder: ProjectOffer.$_createMessage)
    ..aOM<TourStart>(131, _omitFieldNames ? '' : 'tourStart',
        subBuilder: TourStart.$_createMessage)
    ..aOM<LockChange>(132, _omitFieldNames ? '' : 'lockChange',
        subBuilder: LockChange.$_createMessage)
    ..aOM<DemoControl>(133, _omitFieldNames ? '' : 'demoControl',
        subBuilder: DemoControl.$_createMessage)
    ..aOM<LockCodeStatus>(134, _omitFieldNames ? '' : 'lockCodeStatus',
        subBuilder: LockCodeStatus.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommanderMessage clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommanderMessage copyWith(void Function(CommanderMessage) updates) =>
      super.copyWith((message) => updates(message as CommanderMessage))
          as CommanderMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CommanderMessage() / CommanderMessage.new instead')
  static CommanderMessage create() => CommanderMessage._();
  static $pb.GeneratedMessage $_createMessage() => CommanderMessage._();
  @$core.override
  CommanderMessage createEmptyInstance() => CommanderMessage._();
  @$core.pragma('dart2js:noInline')
  static CommanderMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<CommanderMessage>(
          CommanderMessage.$_createMessage);
  static CommanderMessage? _defaultInstance;

  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  @$pb.TagNumber(3)
  @$pb.TagNumber(4)
  @$pb.TagNumber(5)
  @$pb.TagNumber(10)
  @$pb.TagNumber(11)
  @$pb.TagNumber(12)
  @$pb.TagNumber(13)
  @$pb.TagNumber(20)
  @$pb.TagNumber(21)
  @$pb.TagNumber(22)
  @$pb.TagNumber(30)
  @$pb.TagNumber(31)
  @$pb.TagNumber(32)
  @$pb.TagNumber(33)
  @$pb.TagNumber(40)
  @$pb.TagNumber(41)
  @$pb.TagNumber(42)
  @$pb.TagNumber(43)
  @$pb.TagNumber(50)
  @$pb.TagNumber(51)
  @$pb.TagNumber(52)
  @$pb.TagNumber(53)
  @$pb.TagNumber(54)
  @$pb.TagNumber(60)
  @$pb.TagNumber(61)
  @$pb.TagNumber(62)
  @$pb.TagNumber(63)
  @$pb.TagNumber(64)
  @$pb.TagNumber(70)
  @$pb.TagNumber(71)
  @$pb.TagNumber(80)
  @$pb.TagNumber(81)
  @$pb.TagNumber(82)
  @$pb.TagNumber(90)
  @$pb.TagNumber(91)
  @$pb.TagNumber(92)
  @$pb.TagNumber(93)
  @$pb.TagNumber(94)
  @$pb.TagNumber(100)
  @$pb.TagNumber(101)
  @$pb.TagNumber(102)
  @$pb.TagNumber(103)
  @$pb.TagNumber(110)
  @$pb.TagNumber(111)
  @$pb.TagNumber(120)
  @$pb.TagNumber(121)
  @$pb.TagNumber(122)
  @$pb.TagNumber(123)
  @$pb.TagNumber(124)
  @$pb.TagNumber(125)
  @$pb.TagNumber(126)
  @$pb.TagNumber(127)
  @$pb.TagNumber(128)
  @$pb.TagNumber(129)
  @$pb.TagNumber(130)
  @$pb.TagNumber(131)
  @$pb.TagNumber(132)
  @$pb.TagNumber(133)
  @$pb.TagNumber(134)
  CommanderMessage_Body whichBody() =>
      _CommanderMessage_BodyByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  @$pb.TagNumber(3)
  @$pb.TagNumber(4)
  @$pb.TagNumber(5)
  @$pb.TagNumber(10)
  @$pb.TagNumber(11)
  @$pb.TagNumber(12)
  @$pb.TagNumber(13)
  @$pb.TagNumber(20)
  @$pb.TagNumber(21)
  @$pb.TagNumber(22)
  @$pb.TagNumber(30)
  @$pb.TagNumber(31)
  @$pb.TagNumber(32)
  @$pb.TagNumber(33)
  @$pb.TagNumber(40)
  @$pb.TagNumber(41)
  @$pb.TagNumber(42)
  @$pb.TagNumber(43)
  @$pb.TagNumber(50)
  @$pb.TagNumber(51)
  @$pb.TagNumber(52)
  @$pb.TagNumber(53)
  @$pb.TagNumber(54)
  @$pb.TagNumber(60)
  @$pb.TagNumber(61)
  @$pb.TagNumber(62)
  @$pb.TagNumber(63)
  @$pb.TagNumber(64)
  @$pb.TagNumber(70)
  @$pb.TagNumber(71)
  @$pb.TagNumber(80)
  @$pb.TagNumber(81)
  @$pb.TagNumber(82)
  @$pb.TagNumber(90)
  @$pb.TagNumber(91)
  @$pb.TagNumber(92)
  @$pb.TagNumber(93)
  @$pb.TagNumber(94)
  @$pb.TagNumber(100)
  @$pb.TagNumber(101)
  @$pb.TagNumber(102)
  @$pb.TagNumber(103)
  @$pb.TagNumber(110)
  @$pb.TagNumber(111)
  @$pb.TagNumber(120)
  @$pb.TagNumber(121)
  @$pb.TagNumber(122)
  @$pb.TagNumber(123)
  @$pb.TagNumber(124)
  @$pb.TagNumber(125)
  @$pb.TagNumber(126)
  @$pb.TagNumber(127)
  @$pb.TagNumber(128)
  @$pb.TagNumber(129)
  @$pb.TagNumber(130)
  @$pb.TagNumber(131)
  @$pb.TagNumber(132)
  @$pb.TagNumber(133)
  @$pb.TagNumber(134)
  void clearBody() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  Hello get hello => $_getN(0);
  @$pb.TagNumber(1)
  set hello(Hello value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasHello() => $_has(0);
  @$pb.TagNumber(1)
  void clearHello() => $_clearField(1);
  @$pb.TagNumber(1)
  Hello ensureHello() => $_ensure(0);

  @$pb.TagNumber(2)
  HelloAck get helloAck => $_getN(1);
  @$pb.TagNumber(2)
  set helloAck(HelloAck value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasHelloAck() => $_has(1);
  @$pb.TagNumber(2)
  void clearHelloAck() => $_clearField(2);
  @$pb.TagNumber(2)
  HelloAck ensureHelloAck() => $_ensure(1);

  @$pb.TagNumber(3)
  Result get result => $_getN(2);
  @$pb.TagNumber(3)
  set result(Result value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasResult() => $_has(2);
  @$pb.TagNumber(3)
  void clearResult() => $_clearField(3);
  @$pb.TagNumber(3)
  Result ensureResult() => $_ensure(2);

  @$pb.TagNumber(4)
  Request get request => $_getN(3);
  @$pb.TagNumber(4)
  set request(Request value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasRequest() => $_has(3);
  @$pb.TagNumber(4)
  void clearRequest() => $_clearField(4);
  @$pb.TagNumber(4)
  Request ensureRequest() => $_ensure(3);

  @$pb.TagNumber(5)
  Ping get ping => $_getN(4);
  @$pb.TagNumber(5)
  set ping(Ping value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasPing() => $_has(4);
  @$pb.TagNumber(5)
  void clearPing() => $_clearField(5);
  @$pb.TagNumber(5)
  Ping ensurePing() => $_ensure(4);

  @$pb.TagNumber(10)
  KeyEvent get keyEvent => $_getN(5);
  @$pb.TagNumber(10)
  set keyEvent(KeyEvent value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasKeyEvent() => $_has(5);
  @$pb.TagNumber(10)
  void clearKeyEvent() => $_clearField(10);
  @$pb.TagNumber(10)
  KeyEvent ensureKeyEvent() => $_ensure(5);

  @$pb.TagNumber(11)
  EncoderEvent get encoderEvent => $_getN(6);
  @$pb.TagNumber(11)
  set encoderEvent(EncoderEvent value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasEncoderEvent() => $_has(6);
  @$pb.TagNumber(11)
  void clearEncoderEvent() => $_clearField(11);
  @$pb.TagNumber(11)
  EncoderEvent ensureEncoderEvent() => $_ensure(6);

  @$pb.TagNumber(12)
  FaderEvent get faderEvent => $_getN(7);
  @$pb.TagNumber(12)
  set faderEvent(FaderEvent value) => $_setField(12, value);
  @$pb.TagNumber(12)
  $core.bool hasFaderEvent() => $_has(7);
  @$pb.TagNumber(12)
  void clearFaderEvent() => $_clearField(12);
  @$pb.TagNumber(12)
  FaderEvent ensureFaderEvent() => $_ensure(7);

  @$pb.TagNumber(13)
  KeyPage get keyPage => $_getN(8);
  @$pb.TagNumber(13)
  set keyPage(KeyPage value) => $_setField(13, value);
  @$pb.TagNumber(13)
  $core.bool hasKeyPage() => $_has(8);
  @$pb.TagNumber(13)
  void clearKeyPage() => $_clearField(13);
  @$pb.TagNumber(13)
  KeyPage ensureKeyPage() => $_ensure(8);

  @$pb.TagNumber(20)
  StateUpdate get stateUpdate => $_getN(9);
  @$pb.TagNumber(20)
  set stateUpdate(StateUpdate value) => $_setField(20, value);
  @$pb.TagNumber(20)
  $core.bool hasStateUpdate() => $_has(9);
  @$pb.TagNumber(20)
  void clearStateUpdate() => $_clearField(20);
  @$pb.TagNumber(20)
  StateUpdate ensureStateUpdate() => $_ensure(9);

  @$pb.TagNumber(21)
  Levels get levels => $_getN(10);
  @$pb.TagNumber(21)
  set levels(Levels value) => $_setField(21, value);
  @$pb.TagNumber(21)
  $core.bool hasLevels() => $_has(10);
  @$pb.TagNumber(21)
  void clearLevels() => $_clearField(21);
  @$pb.TagNumber(21)
  Levels ensureLevels() => $_ensure(10);

  @$pb.TagNumber(22)
  SessionState get sessionState => $_getN(11);
  @$pb.TagNumber(22)
  set sessionState(SessionState value) => $_setField(22, value);
  @$pb.TagNumber(22)
  $core.bool hasSessionState() => $_has(11);
  @$pb.TagNumber(22)
  void clearSessionState() => $_clearField(22);
  @$pb.TagNumber(22)
  SessionState ensureSessionState() => $_ensure(11);

  @$pb.TagNumber(30)
  Inventory get inventory => $_getN(12);
  @$pb.TagNumber(30)
  set inventory(Inventory value) => $_setField(30, value);
  @$pb.TagNumber(30)
  $core.bool hasInventory() => $_has(12);
  @$pb.TagNumber(30)
  void clearInventory() => $_clearField(30);
  @$pb.TagNumber(30)
  Inventory ensureInventory() => $_ensure(12);

  @$pb.TagNumber(31)
  ModuleEvent get moduleEvent => $_getN(13);
  @$pb.TagNumber(31)
  set moduleEvent(ModuleEvent value) => $_setField(31, value);
  @$pb.TagNumber(31)
  $core.bool hasModuleEvent() => $_has(13);
  @$pb.TagNumber(31)
  void clearModuleEvent() => $_clearField(31);
  @$pb.TagNumber(31)
  ModuleEvent ensureModuleEvent() => $_ensure(13);

  @$pb.TagNumber(32)
  Identify get identify => $_getN(14);
  @$pb.TagNumber(32)
  set identify(Identify value) => $_setField(32, value);
  @$pb.TagNumber(32)
  $core.bool hasIdentify() => $_has(14);
  @$pb.TagNumber(32)
  void clearIdentify() => $_clearField(32);
  @$pb.TagNumber(32)
  Identify ensureIdentify() => $_ensure(14);

  @$pb.TagNumber(33)
  Versions get versions => $_getN(15);
  @$pb.TagNumber(33)
  set versions(Versions value) => $_setField(33, value);
  @$pb.TagNumber(33)
  $core.bool hasVersions() => $_has(15);
  @$pb.TagNumber(33)
  void clearVersions() => $_clearField(33);
  @$pb.TagNumber(33)
  Versions ensureVersions() => $_ensure(15);

  @$pb.TagNumber(40)
  ProfileList get profileList => $_getN(16);
  @$pb.TagNumber(40)
  set profileList(ProfileList value) => $_setField(40, value);
  @$pb.TagNumber(40)
  $core.bool hasProfileList() => $_has(16);
  @$pb.TagNumber(40)
  void clearProfileList() => $_clearField(40);
  @$pb.TagNumber(40)
  ProfileList ensureProfileList() => $_ensure(16);

  @$pb.TagNumber(41)
  ProfileRead get profileRead => $_getN(17);
  @$pb.TagNumber(41)
  set profileRead(ProfileRead value) => $_setField(41, value);
  @$pb.TagNumber(41)
  $core.bool hasProfileRead() => $_has(17);
  @$pb.TagNumber(41)
  void clearProfileRead() => $_clearField(41);
  @$pb.TagNumber(41)
  ProfileRead ensureProfileRead() => $_ensure(17);

  @$pb.TagNumber(42)
  ProfileDelete get profileDelete => $_getN(18);
  @$pb.TagNumber(42)
  set profileDelete(ProfileDelete value) => $_setField(42, value);
  @$pb.TagNumber(42)
  $core.bool hasProfileDelete() => $_has(18);
  @$pb.TagNumber(42)
  void clearProfileDelete() => $_clearField(42);
  @$pb.TagNumber(42)
  ProfileDelete ensureProfileDelete() => $_ensure(18);

  @$pb.TagNumber(43)
  ProfileActivate get profileActivate => $_getN(19);
  @$pb.TagNumber(43)
  set profileActivate(ProfileActivate value) => $_setField(43, value);
  @$pb.TagNumber(43)
  $core.bool hasProfileActivate() => $_has(19);
  @$pb.TagNumber(43)
  void clearProfileActivate() => $_clearField(43);
  @$pb.TagNumber(43)
  ProfileActivate ensureProfileActivate() => $_ensure(19);

  @$pb.TagNumber(50)
  TransferBegin get transferBegin => $_getN(20);
  @$pb.TagNumber(50)
  set transferBegin(TransferBegin value) => $_setField(50, value);
  @$pb.TagNumber(50)
  $core.bool hasTransferBegin() => $_has(20);
  @$pb.TagNumber(50)
  void clearTransferBegin() => $_clearField(50);
  @$pb.TagNumber(50)
  TransferBegin ensureTransferBegin() => $_ensure(20);

  @$pb.TagNumber(51)
  TransferProgress get transferProgress => $_getN(21);
  @$pb.TagNumber(51)
  set transferProgress(TransferProgress value) => $_setField(51, value);
  @$pb.TagNumber(51)
  $core.bool hasTransferProgress() => $_has(21);
  @$pb.TagNumber(51)
  void clearTransferProgress() => $_clearField(51);
  @$pb.TagNumber(51)
  TransferProgress ensureTransferProgress() => $_ensure(21);

  @$pb.TagNumber(52)
  TransferEnd get transferEnd => $_getN(22);
  @$pb.TagNumber(52)
  set transferEnd(TransferEnd value) => $_setField(52, value);
  @$pb.TagNumber(52)
  $core.bool hasTransferEnd() => $_has(22);
  @$pb.TagNumber(52)
  void clearTransferEnd() => $_clearField(52);
  @$pb.TagNumber(52)
  TransferEnd ensureTransferEnd() => $_ensure(22);

  @$pb.TagNumber(53)
  KeyFileList get keyFileList => $_getN(23);
  @$pb.TagNumber(53)
  set keyFileList(KeyFileList value) => $_setField(53, value);
  @$pb.TagNumber(53)
  $core.bool hasKeyFileList() => $_has(23);
  @$pb.TagNumber(53)
  void clearKeyFileList() => $_clearField(53);
  @$pb.TagNumber(53)
  KeyFileList ensureKeyFileList() => $_ensure(23);

  @$pb.TagNumber(54)
  KeyFileDelete get keyFileDelete => $_getN(24);
  @$pb.TagNumber(54)
  set keyFileDelete(KeyFileDelete value) => $_setField(54, value);
  @$pb.TagNumber(54)
  $core.bool hasKeyFileDelete() => $_has(24);
  @$pb.TagNumber(54)
  void clearKeyFileDelete() => $_clearField(54);
  @$pb.TagNumber(54)
  KeyFileDelete ensureKeyFileDelete() => $_ensure(24);

  @$pb.TagNumber(60)
  FirmwareInstall get firmwareInstall => $_getN(25);
  @$pb.TagNumber(60)
  set firmwareInstall(FirmwareInstall value) => $_setField(60, value);
  @$pb.TagNumber(60)
  $core.bool hasFirmwareInstall() => $_has(25);
  @$pb.TagNumber(60)
  void clearFirmwareInstall() => $_clearField(60);
  @$pb.TagNumber(60)
  FirmwareInstall ensureFirmwareInstall() => $_ensure(25);

  @$pb.TagNumber(61)
  FirmwareStatus get firmwareStatus => $_getN(26);
  @$pb.TagNumber(61)
  set firmwareStatus(FirmwareStatus value) => $_setField(61, value);
  @$pb.TagNumber(61)
  $core.bool hasFirmwareStatus() => $_has(26);
  @$pb.TagNumber(61)
  void clearFirmwareStatus() => $_clearField(61);
  @$pb.TagNumber(61)
  FirmwareStatus ensureFirmwareStatus() => $_ensure(26);

  @$pb.TagNumber(62)
  FirmwareOffer get firmwareOffer => $_getN(27);
  @$pb.TagNumber(62)
  set firmwareOffer(FirmwareOffer value) => $_setField(62, value);
  @$pb.TagNumber(62)
  $core.bool hasFirmwareOffer() => $_has(27);
  @$pb.TagNumber(62)
  void clearFirmwareOffer() => $_clearField(62);
  @$pb.TagNumber(62)
  FirmwareOffer ensureFirmwareOffer() => $_ensure(27);

  @$pb.TagNumber(63)
  FirmwareAnswer get firmwareAnswer => $_getN(28);
  @$pb.TagNumber(63)
  set firmwareAnswer(FirmwareAnswer value) => $_setField(63, value);
  @$pb.TagNumber(63)
  $core.bool hasFirmwareAnswer() => $_has(28);
  @$pb.TagNumber(63)
  void clearFirmwareAnswer() => $_clearField(63);
  @$pb.TagNumber(63)
  FirmwareAnswer ensureFirmwareAnswer() => $_ensure(28);

  @$pb.TagNumber(64)
  FirmwareGoBack get firmwareGoBack => $_getN(29);
  @$pb.TagNumber(64)
  set firmwareGoBack(FirmwareGoBack value) => $_setField(64, value);
  @$pb.TagNumber(64)
  $core.bool hasFirmwareGoBack() => $_has(29);
  @$pb.TagNumber(64)
  void clearFirmwareGoBack() => $_clearField(64);
  @$pb.TagNumber(64)
  FirmwareGoBack ensureFirmwareGoBack() => $_ensure(29);

  @$pb.TagNumber(70)
  PowerStatus get powerStatus => $_getN(30);
  @$pb.TagNumber(70)
  set powerStatus(PowerStatus value) => $_setField(70, value);
  @$pb.TagNumber(70)
  $core.bool hasPowerStatus() => $_has(30);
  @$pb.TagNumber(70)
  void clearPowerStatus() => $_clearField(70);
  @$pb.TagNumber(70)
  PowerStatus ensurePowerStatus() => $_ensure(30);

  @$pb.TagNumber(71)
  BatteryStatus get batteryStatus => $_getN(31);
  @$pb.TagNumber(71)
  set batteryStatus(BatteryStatus value) => $_setField(71, value);
  @$pb.TagNumber(71)
  $core.bool hasBatteryStatus() => $_has(31);
  @$pb.TagNumber(71)
  void clearBatteryStatus() => $_clearField(71);
  @$pb.TagNumber(71)
  BatteryStatus ensureBatteryStatus() => $_ensure(31);

  @$pb.TagNumber(80)
  Settings get settings => $_getN(32);
  @$pb.TagNumber(80)
  set settings(Settings value) => $_setField(80, value);
  @$pb.TagNumber(80)
  $core.bool hasSettings() => $_has(32);
  @$pb.TagNumber(80)
  void clearSettings() => $_clearField(80);
  @$pb.TagNumber(80)
  Settings ensureSettings() => $_ensure(32);

  @$pb.TagNumber(81)
  FaderCalibrate get faderCalibrate => $_getN(33);
  @$pb.TagNumber(81)
  set faderCalibrate(FaderCalibrate value) => $_setField(81, value);
  @$pb.TagNumber(81)
  $core.bool hasFaderCalibrate() => $_has(33);
  @$pb.TagNumber(81)
  void clearFaderCalibrate() => $_clearField(81);
  @$pb.TagNumber(81)
  FaderCalibrate ensureFaderCalibrate() => $_ensure(33);

  @$pb.TagNumber(82)
  FactoryReset get factoryReset => $_getN(34);
  @$pb.TagNumber(82)
  set factoryReset(FactoryReset value) => $_setField(82, value);
  @$pb.TagNumber(82)
  $core.bool hasFactoryReset() => $_has(34);
  @$pb.TagNumber(82)
  void clearFactoryReset() => $_clearField(82);
  @$pb.TagNumber(82)
  FactoryReset ensureFactoryReset() => $_ensure(34);

  @$pb.TagNumber(90)
  WifiScan get wifiScan => $_getN(35);
  @$pb.TagNumber(90)
  set wifiScan(WifiScan value) => $_setField(90, value);
  @$pb.TagNumber(90)
  $core.bool hasWifiScan() => $_has(35);
  @$pb.TagNumber(90)
  void clearWifiScan() => $_clearField(90);
  @$pb.TagNumber(90)
  WifiScan ensureWifiScan() => $_ensure(35);

  @$pb.TagNumber(91)
  WifiJoin get wifiJoin => $_getN(36);
  @$pb.TagNumber(91)
  set wifiJoin(WifiJoin value) => $_setField(91, value);
  @$pb.TagNumber(91)
  $core.bool hasWifiJoin() => $_has(36);
  @$pb.TagNumber(91)
  void clearWifiJoin() => $_clearField(91);
  @$pb.TagNumber(91)
  WifiJoin ensureWifiJoin() => $_ensure(36);

  @$pb.TagNumber(92)
  WifiForget get wifiForget => $_getN(37);
  @$pb.TagNumber(92)
  set wifiForget(WifiForget value) => $_setField(92, value);
  @$pb.TagNumber(92)
  $core.bool hasWifiForget() => $_has(37);
  @$pb.TagNumber(92)
  void clearWifiForget() => $_clearField(92);
  @$pb.TagNumber(92)
  WifiForget ensureWifiForget() => $_ensure(37);

  @$pb.TagNumber(93)
  WifiStatus get wifiStatus => $_getN(38);
  @$pb.TagNumber(93)
  set wifiStatus(WifiStatus value) => $_setField(93, value);
  @$pb.TagNumber(93)
  $core.bool hasWifiStatus() => $_has(38);
  @$pb.TagNumber(93)
  void clearWifiStatus() => $_clearField(93);
  @$pb.TagNumber(93)
  WifiStatus ensureWifiStatus() => $_ensure(38);

  @$pb.TagNumber(94)
  RouteSettings get routeSettings => $_getN(39);
  @$pb.TagNumber(94)
  set routeSettings(RouteSettings value) => $_setField(94, value);
  @$pb.TagNumber(94)
  $core.bool hasRouteSettings() => $_has(39);
  @$pb.TagNumber(94)
  void clearRouteSettings() => $_clearField(94);
  @$pb.TagNumber(94)
  RouteSettings ensureRouteSettings() => $_ensure(39);

  @$pb.TagNumber(100)
  PairingOffer get pairingOffer => $_getN(40);
  @$pb.TagNumber(100)
  set pairingOffer(PairingOffer value) => $_setField(100, value);
  @$pb.TagNumber(100)
  $core.bool hasPairingOffer() => $_has(40);
  @$pb.TagNumber(100)
  void clearPairingOffer() => $_clearField(100);
  @$pb.TagNumber(100)
  PairingOffer ensurePairingOffer() => $_ensure(40);

  @$pb.TagNumber(101)
  PairingStatus get pairingStatus => $_getN(41);
  @$pb.TagNumber(101)
  set pairingStatus(PairingStatus value) => $_setField(101, value);
  @$pb.TagNumber(101)
  $core.bool hasPairingStatus() => $_has(41);
  @$pb.TagNumber(101)
  void clearPairingStatus() => $_clearField(101);
  @$pb.TagNumber(101)
  PairingStatus ensurePairingStatus() => $_ensure(41);

  @$pb.TagNumber(102)
  PairingList get pairingList => $_getN(42);
  @$pb.TagNumber(102)
  set pairingList(PairingList value) => $_setField(102, value);
  @$pb.TagNumber(102)
  $core.bool hasPairingList() => $_has(42);
  @$pb.TagNumber(102)
  void clearPairingList() => $_clearField(102);
  @$pb.TagNumber(102)
  PairingList ensurePairingList() => $_ensure(42);

  @$pb.TagNumber(103)
  PairingRemove get pairingRemove => $_getN(43);
  @$pb.TagNumber(103)
  set pairingRemove(PairingRemove value) => $_setField(103, value);
  @$pb.TagNumber(103)
  $core.bool hasPairingRemove() => $_has(43);
  @$pb.TagNumber(103)
  void clearPairingRemove() => $_clearField(103);
  @$pb.TagNumber(103)
  PairingRemove ensurePairingRemove() => $_ensure(43);

  @$pb.TagNumber(110)
  Diagnostics get diagnostics => $_getN(44);
  @$pb.TagNumber(110)
  set diagnostics(Diagnostics value) => $_setField(110, value);
  @$pb.TagNumber(110)
  $core.bool hasDiagnostics() => $_has(44);
  @$pb.TagNumber(110)
  void clearDiagnostics() => $_clearField(110);
  @$pb.TagNumber(110)
  Diagnostics ensureDiagnostics() => $_ensure(44);

  @$pb.TagNumber(111)
  DeviceLog get deviceLog => $_getN(45);
  @$pb.TagNumber(111)
  set deviceLog(DeviceLog value) => $_setField(111, value);
  @$pb.TagNumber(111)
  $core.bool hasDeviceLog() => $_has(45);
  @$pb.TagNumber(111)
  void clearDeviceLog() => $_clearField(111);
  @$pb.TagNumber(111)
  DeviceLog ensureDeviceLog() => $_ensure(45);

  @$pb.TagNumber(120)
  DemoStart get demoStart => $_getN(46);
  @$pb.TagNumber(120)
  set demoStart(DemoStart value) => $_setField(120, value);
  @$pb.TagNumber(120)
  $core.bool hasDemoStart() => $_has(46);
  @$pb.TagNumber(120)
  void clearDemoStart() => $_clearField(120);
  @$pb.TagNumber(120)
  DemoStart ensureDemoStart() => $_ensure(46);

  @$pb.TagNumber(121)
  DemoStop get demoStop => $_getN(47);
  @$pb.TagNumber(121)
  set demoStop(DemoStop value) => $_setField(121, value);
  @$pb.TagNumber(121)
  $core.bool hasDemoStop() => $_has(47);
  @$pb.TagNumber(121)
  void clearDemoStop() => $_clearField(121);
  @$pb.TagNumber(121)
  DemoStop ensureDemoStop() => $_ensure(47);

  @$pb.TagNumber(122)
  DemoState get demoState => $_getN(48);
  @$pb.TagNumber(122)
  set demoState(DemoState value) => $_setField(122, value);
  @$pb.TagNumber(122)
  $core.bool hasDemoState() => $_has(48);
  @$pb.TagNumber(122)
  void clearDemoState() => $_clearField(122);
  @$pb.TagNumber(122)
  DemoState ensureDemoState() => $_ensure(48);

  @$pb.TagNumber(123)
  TourState get tourState => $_getN(49);
  @$pb.TagNumber(123)
  set tourState(TourState value) => $_setField(123, value);
  @$pb.TagNumber(123)
  $core.bool hasTourState() => $_has(49);
  @$pb.TagNumber(123)
  void clearTourState() => $_clearField(123);
  @$pb.TagNumber(123)
  TourState ensureTourState() => $_ensure(49);

  @$pb.TagNumber(124)
  ProjectRequest get projectRequest => $_getN(50);
  @$pb.TagNumber(124)
  set projectRequest(ProjectRequest value) => $_setField(124, value);
  @$pb.TagNumber(124)
  $core.bool hasProjectRequest() => $_has(50);
  @$pb.TagNumber(124)
  void clearProjectRequest() => $_clearField(124);
  @$pb.TagNumber(124)
  ProjectRequest ensureProjectRequest() => $_ensure(50);

  @$pb.TagNumber(125)
  ProjectStatus get projectStatus => $_getN(51);
  @$pb.TagNumber(125)
  set projectStatus(ProjectStatus value) => $_setField(125, value);
  @$pb.TagNumber(125)
  $core.bool hasProjectStatus() => $_has(51);
  @$pb.TagNumber(125)
  void clearProjectStatus() => $_clearField(125);
  @$pb.TagNumber(125)
  ProjectStatus ensureProjectStatus() => $_ensure(51);

  @$pb.TagNumber(126)
  UnlockChallenge get unlockChallenge => $_getN(52);
  @$pb.TagNumber(126)
  set unlockChallenge(UnlockChallenge value) => $_setField(126, value);
  @$pb.TagNumber(126)
  $core.bool hasUnlockChallenge() => $_has(52);
  @$pb.TagNumber(126)
  void clearUnlockChallenge() => $_clearField(126);
  @$pb.TagNumber(126)
  UnlockChallenge ensureUnlockChallenge() => $_ensure(52);

  @$pb.TagNumber(127)
  Unlock get unlock => $_getN(53);
  @$pb.TagNumber(127)
  set unlock(Unlock value) => $_setField(127, value);
  @$pb.TagNumber(127)
  $core.bool hasUnlock() => $_has(53);
  @$pb.TagNumber(127)
  void clearUnlock() => $_clearField(127);
  @$pb.TagNumber(127)
  Unlock ensureUnlock() => $_ensure(53);

  @$pb.TagNumber(128)
  TourStop get tourStop => $_getN(54);
  @$pb.TagNumber(128)
  set tourStop(TourStop value) => $_setField(128, value);
  @$pb.TagNumber(128)
  $core.bool hasTourStop() => $_has(54);
  @$pb.TagNumber(128)
  void clearTourStop() => $_clearField(128);
  @$pb.TagNumber(128)
  TourStop ensureTourStop() => $_ensure(54);

  @$pb.TagNumber(129)
  LockState get lockState => $_getN(55);
  @$pb.TagNumber(129)
  set lockState(LockState value) => $_setField(129, value);
  @$pb.TagNumber(129)
  $core.bool hasLockState() => $_has(55);
  @$pb.TagNumber(129)
  void clearLockState() => $_clearField(129);
  @$pb.TagNumber(129)
  LockState ensureLockState() => $_ensure(55);

  @$pb.TagNumber(130)
  ProjectOffer get projectOffer => $_getN(56);
  @$pb.TagNumber(130)
  set projectOffer(ProjectOffer value) => $_setField(130, value);
  @$pb.TagNumber(130)
  $core.bool hasProjectOffer() => $_has(56);
  @$pb.TagNumber(130)
  void clearProjectOffer() => $_clearField(130);
  @$pb.TagNumber(130)
  ProjectOffer ensureProjectOffer() => $_ensure(56);

  @$pb.TagNumber(131)
  TourStart get tourStart => $_getN(57);
  @$pb.TagNumber(131)
  set tourStart(TourStart value) => $_setField(131, value);
  @$pb.TagNumber(131)
  $core.bool hasTourStart() => $_has(57);
  @$pb.TagNumber(131)
  void clearTourStart() => $_clearField(131);
  @$pb.TagNumber(131)
  TourStart ensureTourStart() => $_ensure(57);

  @$pb.TagNumber(132)
  LockChange get lockChange => $_getN(58);
  @$pb.TagNumber(132)
  set lockChange(LockChange value) => $_setField(132, value);
  @$pb.TagNumber(132)
  $core.bool hasLockChange() => $_has(58);
  @$pb.TagNumber(132)
  void clearLockChange() => $_clearField(132);
  @$pb.TagNumber(132)
  LockChange ensureLockChange() => $_ensure(58);

  @$pb.TagNumber(133)
  DemoControl get demoControl => $_getN(59);
  @$pb.TagNumber(133)
  set demoControl(DemoControl value) => $_setField(133, value);
  @$pb.TagNumber(133)
  $core.bool hasDemoControl() => $_has(59);
  @$pb.TagNumber(133)
  void clearDemoControl() => $_clearField(133);
  @$pb.TagNumber(133)
  DemoControl ensureDemoControl() => $_ensure(59);

  @$pb.TagNumber(134)
  LockCodeStatus get lockCodeStatus => $_getN(60);
  @$pb.TagNumber(134)
  set lockCodeStatus(LockCodeStatus value) => $_setField(134, value);
  @$pb.TagNumber(134)
  $core.bool hasLockCodeStatus() => $_has(60);
  @$pb.TagNumber(134)
  void clearLockCodeStatus() => $_clearField(134);
  @$pb.TagNumber(134)
  LockCodeStatus ensureLockCodeStatus() => $_ensure(60);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
