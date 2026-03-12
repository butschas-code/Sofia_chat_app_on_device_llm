// This is a generated file - do not edit.
//
// Generated from sofia.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

enum CallRequest_Payload { init, audio, ping, interrupt, signup, notSet }

/// ─── Client → Server Messages ───────────────────────────────────────────────
class CallRequest extends $pb.GeneratedMessage {
  factory CallRequest({
    CallInit? init,
    AudioChunk? audio,
    PingMessage? ping,
    InterruptSignal? interrupt,
    SignupRequest? signup,
  }) {
    final result = create();
    if (init != null) result.init = init;
    if (audio != null) result.audio = audio;
    if (ping != null) result.ping = ping;
    if (interrupt != null) result.interrupt = interrupt;
    if (signup != null) result.signup = signup;
    return result;
  }

  CallRequest._();

  factory CallRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CallRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, CallRequest_Payload>
      _CallRequest_PayloadByTag = {
    1: CallRequest_Payload.init,
    2: CallRequest_Payload.audio,
    3: CallRequest_Payload.ping,
    4: CallRequest_Payload.interrupt,
    5: CallRequest_Payload.signup,
    0: CallRequest_Payload.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CallRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sofia.voice'),
      createEmptyInstance: create)
    ..oo(0, [1, 2, 3, 4, 5])
    ..aOM<CallInit>(1, _omitFieldNames ? '' : 'init',
        subBuilder: CallInit.create)
    ..aOM<AudioChunk>(2, _omitFieldNames ? '' : 'audio',
        subBuilder: AudioChunk.create)
    ..aOM<PingMessage>(3, _omitFieldNames ? '' : 'ping',
        subBuilder: PingMessage.create)
    ..aOM<InterruptSignal>(4, _omitFieldNames ? '' : 'interrupt',
        subBuilder: InterruptSignal.create)
    ..aOM<SignupRequest>(5, _omitFieldNames ? '' : 'signup',
        subBuilder: SignupRequest.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CallRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CallRequest copyWith(void Function(CallRequest) updates) =>
      super.copyWith((message) => updates(message as CallRequest))
          as CallRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CallRequest create() => CallRequest._();
  @$core.override
  CallRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static CallRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CallRequest>(create);
  static CallRequest? _defaultInstance;

  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  @$pb.TagNumber(3)
  @$pb.TagNumber(4)
  @$pb.TagNumber(5)
  CallRequest_Payload whichPayload() =>
      _CallRequest_PayloadByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  @$pb.TagNumber(3)
  @$pb.TagNumber(4)
  @$pb.TagNumber(5)
  void clearPayload() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  CallInit get init => $_getN(0);
  @$pb.TagNumber(1)
  set init(CallInit value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasInit() => $_has(0);
  @$pb.TagNumber(1)
  void clearInit() => $_clearField(1);
  @$pb.TagNumber(1)
  CallInit ensureInit() => $_ensure(0);

  @$pb.TagNumber(2)
  AudioChunk get audio => $_getN(1);
  @$pb.TagNumber(2)
  set audio(AudioChunk value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasAudio() => $_has(1);
  @$pb.TagNumber(2)
  void clearAudio() => $_clearField(2);
  @$pb.TagNumber(2)
  AudioChunk ensureAudio() => $_ensure(1);

  @$pb.TagNumber(3)
  PingMessage get ping => $_getN(2);
  @$pb.TagNumber(3)
  set ping(PingMessage value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasPing() => $_has(2);
  @$pb.TagNumber(3)
  void clearPing() => $_clearField(3);
  @$pb.TagNumber(3)
  PingMessage ensurePing() => $_ensure(2);

  @$pb.TagNumber(4)
  InterruptSignal get interrupt => $_getN(3);
  @$pb.TagNumber(4)
  set interrupt(InterruptSignal value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasInterrupt() => $_has(3);
  @$pb.TagNumber(4)
  void clearInterrupt() => $_clearField(4);
  @$pb.TagNumber(4)
  InterruptSignal ensureInterrupt() => $_ensure(3);

  @$pb.TagNumber(5)
  SignupRequest get signup => $_getN(4);
  @$pb.TagNumber(5)
  set signup(SignupRequest value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasSignup() => $_has(4);
  @$pb.TagNumber(5)
  void clearSignup() => $_clearField(5);
  @$pb.TagNumber(5)
  SignupRequest ensureSignup() => $_ensure(4);
}

/// AEDE Voice Signup — triggered during a call when user wants to sign up
class SignupRequest extends $pb.GeneratedMessage {
  factory SignupRequest({
    $core.String? name,
    $core.String? email,
    $core.String? company,
    $core.String? role,
  }) {
    final result = create();
    if (name != null) result.name = name;
    if (email != null) result.email = email;
    if (company != null) result.company = company;
    if (role != null) result.role = role;
    return result;
  }

  SignupRequest._();

  factory SignupRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SignupRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SignupRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sofia.voice'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..aOS(2, _omitFieldNames ? '' : 'email')
    ..aOS(3, _omitFieldNames ? '' : 'company')
    ..aOS(4, _omitFieldNames ? '' : 'role')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SignupRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SignupRequest copyWith(void Function(SignupRequest) updates) =>
      super.copyWith((message) => updates(message as SignupRequest))
          as SignupRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SignupRequest create() => SignupRequest._();
  @$core.override
  SignupRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static SignupRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SignupRequest>(create);
  static SignupRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get email => $_getSZ(1);
  @$pb.TagNumber(2)
  set email($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasEmail() => $_has(1);
  @$pb.TagNumber(2)
  void clearEmail() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get company => $_getSZ(2);
  @$pb.TagNumber(3)
  set company($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCompany() => $_has(2);
  @$pb.TagNumber(3)
  void clearCompany() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get role => $_getSZ(3);
  @$pb.TagNumber(4)
  set role($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasRole() => $_has(3);
  @$pb.TagNumber(4)
  void clearRole() => $_clearField(4);
}

class CallInit extends $pb.GeneratedMessage {
  factory CallInit({
    $core.String? lang,
    $core.String? clientIp,
    $core.String? clientId,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? metadata,
    $core.String? voiceId,
  }) {
    final result = create();
    if (lang != null) result.lang = lang;
    if (clientIp != null) result.clientIp = clientIp;
    if (clientId != null) result.clientId = clientId;
    if (metadata != null) result.metadata.addEntries(metadata);
    if (voiceId != null) result.voiceId = voiceId;
    return result;
  }

  CallInit._();

  factory CallInit.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CallInit.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CallInit',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sofia.voice'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'lang')
    ..aOS(2, _omitFieldNames ? '' : 'clientIp')
    ..aOS(3, _omitFieldNames ? '' : 'clientId')
    ..m<$core.String, $core.String>(4, _omitFieldNames ? '' : 'metadata',
        entryClassName: 'CallInit.MetadataEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('sofia.voice'))
    ..aOS(5, _omitFieldNames ? '' : 'voiceId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CallInit clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CallInit copyWith(void Function(CallInit) updates) =>
      super.copyWith((message) => updates(message as CallInit)) as CallInit;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CallInit create() => CallInit._();
  @$core.override
  CallInit createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static CallInit getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<CallInit>(create);
  static CallInit? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get lang => $_getSZ(0);
  @$pb.TagNumber(1)
  set lang($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasLang() => $_has(0);
  @$pb.TagNumber(1)
  void clearLang() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get clientIp => $_getSZ(1);
  @$pb.TagNumber(2)
  set clientIp($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasClientIp() => $_has(1);
  @$pb.TagNumber(2)
  void clearClientIp() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get clientId => $_getSZ(2);
  @$pb.TagNumber(3)
  set clientId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasClientId() => $_has(2);
  @$pb.TagNumber(3)
  void clearClientId() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbMap<$core.String, $core.String> get metadata => $_getMap(3);

  @$pb.TagNumber(5)
  $core.String get voiceId => $_getSZ(4);
  @$pb.TagNumber(5)
  set voiceId($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasVoiceId() => $_has(4);
  @$pb.TagNumber(5)
  void clearVoiceId() => $_clearField(5);
}

class AudioChunk extends $pb.GeneratedMessage {
  factory AudioChunk({
    $core.List<$core.int>? pcmData,
    $core.int? sampleRate,
    $core.int? channels,
  }) {
    final result = create();
    if (pcmData != null) result.pcmData = pcmData;
    if (sampleRate != null) result.sampleRate = sampleRate;
    if (channels != null) result.channels = channels;
    return result;
  }

  AudioChunk._();

  factory AudioChunk.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory AudioChunk.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AudioChunk',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sofia.voice'),
      createEmptyInstance: create)
    ..a<$core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'pcmData', $pb.PbFieldType.OY)
    ..aI(2, _omitFieldNames ? '' : 'sampleRate')
    ..aI(3, _omitFieldNames ? '' : 'channels')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AudioChunk clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AudioChunk copyWith(void Function(AudioChunk) updates) =>
      super.copyWith((message) => updates(message as AudioChunk)) as AudioChunk;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static AudioChunk create() => AudioChunk._();
  @$core.override
  AudioChunk createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static AudioChunk getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AudioChunk>(create);
  static AudioChunk? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get pcmData => $_getN(0);
  @$pb.TagNumber(1)
  set pcmData($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPcmData() => $_has(0);
  @$pb.TagNumber(1)
  void clearPcmData() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get sampleRate => $_getIZ(1);
  @$pb.TagNumber(2)
  set sampleRate($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSampleRate() => $_has(1);
  @$pb.TagNumber(2)
  void clearSampleRate() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get channels => $_getIZ(2);
  @$pb.TagNumber(3)
  set channels($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasChannels() => $_has(2);
  @$pb.TagNumber(3)
  void clearChannels() => $_clearField(3);
}

class PingMessage extends $pb.GeneratedMessage {
  factory PingMessage({
    $fixnum.Int64? clientTs,
  }) {
    final result = create();
    if (clientTs != null) result.clientTs = clientTs;
    return result;
  }

  PingMessage._();

  factory PingMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory PingMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PingMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sofia.voice'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'clientTs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PingMessage clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PingMessage copyWith(void Function(PingMessage) updates) =>
      super.copyWith((message) => updates(message as PingMessage))
          as PingMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PingMessage create() => PingMessage._();
  @$core.override
  PingMessage createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static PingMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PingMessage>(create);
  static PingMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get clientTs => $_getI64(0);
  @$pb.TagNumber(1)
  set clientTs($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasClientTs() => $_has(0);
  @$pb.TagNumber(1)
  void clearClientTs() => $_clearField(1);
}

class InterruptSignal extends $pb.GeneratedMessage {
  factory InterruptSignal() => create();

  InterruptSignal._();

  factory InterruptSignal.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory InterruptSignal.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'InterruptSignal',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sofia.voice'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InterruptSignal clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InterruptSignal copyWith(void Function(InterruptSignal) updates) =>
      super.copyWith((message) => updates(message as InterruptSignal))
          as InterruptSignal;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static InterruptSignal create() => InterruptSignal._();
  @$core.override
  InterruptSignal createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static InterruptSignal getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<InterruptSignal>(create);
  static InterruptSignal? _defaultInstance;
}

enum CallResponse_Payload {
  sessionReady,
  audio,
  sofiaSpeaking,
  sofiaDone,
  clearBuffer,
  timeExceeded,
  serverOverloaded,
  reconnecting,
  reconnected,
  pong,
  error,
  voiceVerified,
  signupResult,
  qualityLevel,
  voiceSwitched,
  notSet
}

/// ─── Server → Client Messages ───────────────────────────────────────────────
class CallResponse extends $pb.GeneratedMessage {
  factory CallResponse({
    SessionReady? sessionReady,
    AudioChunk? audio,
    SofiaSpeaking? sofiaSpeaking,
    SofiaDone? sofiaDone,
    ClearBuffer? clearBuffer,
    TimeExceeded? timeExceeded,
    ServerOverloaded? serverOverloaded,
    Reconnecting? reconnecting,
    Reconnected? reconnected,
    PongMessage? pong,
    ErrorMessage? error,
    VoiceVerified? voiceVerified,
    SignupResult? signupResult,
    QualityLevel? qualityLevel,
    VoiceSwitched? voiceSwitched,
  }) {
    final result = create();
    if (sessionReady != null) result.sessionReady = sessionReady;
    if (audio != null) result.audio = audio;
    if (sofiaSpeaking != null) result.sofiaSpeaking = sofiaSpeaking;
    if (sofiaDone != null) result.sofiaDone = sofiaDone;
    if (clearBuffer != null) result.clearBuffer = clearBuffer;
    if (timeExceeded != null) result.timeExceeded = timeExceeded;
    if (serverOverloaded != null) result.serverOverloaded = serverOverloaded;
    if (reconnecting != null) result.reconnecting = reconnecting;
    if (reconnected != null) result.reconnected = reconnected;
    if (pong != null) result.pong = pong;
    if (error != null) result.error = error;
    if (voiceVerified != null) result.voiceVerified = voiceVerified;
    if (signupResult != null) result.signupResult = signupResult;
    if (qualityLevel != null) result.qualityLevel = qualityLevel;
    if (voiceSwitched != null) result.voiceSwitched = voiceSwitched;
    return result;
  }

  CallResponse._();

  factory CallResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CallResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, CallResponse_Payload>
      _CallResponse_PayloadByTag = {
    1: CallResponse_Payload.sessionReady,
    2: CallResponse_Payload.audio,
    3: CallResponse_Payload.sofiaSpeaking,
    4: CallResponse_Payload.sofiaDone,
    5: CallResponse_Payload.clearBuffer,
    6: CallResponse_Payload.timeExceeded,
    7: CallResponse_Payload.serverOverloaded,
    8: CallResponse_Payload.reconnecting,
    9: CallResponse_Payload.reconnected,
    10: CallResponse_Payload.pong,
    11: CallResponse_Payload.error,
    12: CallResponse_Payload.voiceVerified,
    13: CallResponse_Payload.signupResult,
    14: CallResponse_Payload.qualityLevel,
    15: CallResponse_Payload.voiceSwitched,
    0: CallResponse_Payload.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CallResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sofia.voice'),
      createEmptyInstance: create)
    ..oo(0, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15])
    ..aOM<SessionReady>(1, _omitFieldNames ? '' : 'sessionReady',
        subBuilder: SessionReady.create)
    ..aOM<AudioChunk>(2, _omitFieldNames ? '' : 'audio',
        subBuilder: AudioChunk.create)
    ..aOM<SofiaSpeaking>(3, _omitFieldNames ? '' : 'sofiaSpeaking',
        subBuilder: SofiaSpeaking.create)
    ..aOM<SofiaDone>(4, _omitFieldNames ? '' : 'sofiaDone',
        subBuilder: SofiaDone.create)
    ..aOM<ClearBuffer>(5, _omitFieldNames ? '' : 'clearBuffer',
        subBuilder: ClearBuffer.create)
    ..aOM<TimeExceeded>(6, _omitFieldNames ? '' : 'timeExceeded',
        subBuilder: TimeExceeded.create)
    ..aOM<ServerOverloaded>(7, _omitFieldNames ? '' : 'serverOverloaded',
        subBuilder: ServerOverloaded.create)
    ..aOM<Reconnecting>(8, _omitFieldNames ? '' : 'reconnecting',
        subBuilder: Reconnecting.create)
    ..aOM<Reconnected>(9, _omitFieldNames ? '' : 'reconnected',
        subBuilder: Reconnected.create)
    ..aOM<PongMessage>(10, _omitFieldNames ? '' : 'pong',
        subBuilder: PongMessage.create)
    ..aOM<ErrorMessage>(11, _omitFieldNames ? '' : 'error',
        subBuilder: ErrorMessage.create)
    ..aOM<VoiceVerified>(12, _omitFieldNames ? '' : 'voiceVerified',
        subBuilder: VoiceVerified.create)
    ..aOM<SignupResult>(13, _omitFieldNames ? '' : 'signupResult',
        subBuilder: SignupResult.create)
    ..aOM<QualityLevel>(14, _omitFieldNames ? '' : 'qualityLevel',
        subBuilder: QualityLevel.create)
    ..aOM<VoiceSwitched>(15, _omitFieldNames ? '' : 'voiceSwitched',
        subBuilder: VoiceSwitched.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CallResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CallResponse copyWith(void Function(CallResponse) updates) =>
      super.copyWith((message) => updates(message as CallResponse))
          as CallResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CallResponse create() => CallResponse._();
  @$core.override
  CallResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static CallResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CallResponse>(create);
  static CallResponse? _defaultInstance;

  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  @$pb.TagNumber(3)
  @$pb.TagNumber(4)
  @$pb.TagNumber(5)
  @$pb.TagNumber(6)
  @$pb.TagNumber(7)
  @$pb.TagNumber(8)
  @$pb.TagNumber(9)
  @$pb.TagNumber(10)
  @$pb.TagNumber(11)
  @$pb.TagNumber(12)
  @$pb.TagNumber(13)
  @$pb.TagNumber(14)
  @$pb.TagNumber(15)
  CallResponse_Payload whichPayload() =>
      _CallResponse_PayloadByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  @$pb.TagNumber(3)
  @$pb.TagNumber(4)
  @$pb.TagNumber(5)
  @$pb.TagNumber(6)
  @$pb.TagNumber(7)
  @$pb.TagNumber(8)
  @$pb.TagNumber(9)
  @$pb.TagNumber(10)
  @$pb.TagNumber(11)
  @$pb.TagNumber(12)
  @$pb.TagNumber(13)
  @$pb.TagNumber(14)
  @$pb.TagNumber(15)
  void clearPayload() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  SessionReady get sessionReady => $_getN(0);
  @$pb.TagNumber(1)
  set sessionReady(SessionReady value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionReady() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionReady() => $_clearField(1);
  @$pb.TagNumber(1)
  SessionReady ensureSessionReady() => $_ensure(0);

  @$pb.TagNumber(2)
  AudioChunk get audio => $_getN(1);
  @$pb.TagNumber(2)
  set audio(AudioChunk value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasAudio() => $_has(1);
  @$pb.TagNumber(2)
  void clearAudio() => $_clearField(2);
  @$pb.TagNumber(2)
  AudioChunk ensureAudio() => $_ensure(1);

  @$pb.TagNumber(3)
  SofiaSpeaking get sofiaSpeaking => $_getN(2);
  @$pb.TagNumber(3)
  set sofiaSpeaking(SofiaSpeaking value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasSofiaSpeaking() => $_has(2);
  @$pb.TagNumber(3)
  void clearSofiaSpeaking() => $_clearField(3);
  @$pb.TagNumber(3)
  SofiaSpeaking ensureSofiaSpeaking() => $_ensure(2);

  @$pb.TagNumber(4)
  SofiaDone get sofiaDone => $_getN(3);
  @$pb.TagNumber(4)
  set sofiaDone(SofiaDone value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasSofiaDone() => $_has(3);
  @$pb.TagNumber(4)
  void clearSofiaDone() => $_clearField(4);
  @$pb.TagNumber(4)
  SofiaDone ensureSofiaDone() => $_ensure(3);

  @$pb.TagNumber(5)
  ClearBuffer get clearBuffer => $_getN(4);
  @$pb.TagNumber(5)
  set clearBuffer(ClearBuffer value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasClearBuffer() => $_has(4);
  @$pb.TagNumber(5)
  void clearClearBuffer() => $_clearField(5);
  @$pb.TagNumber(5)
  ClearBuffer ensureClearBuffer() => $_ensure(4);

  @$pb.TagNumber(6)
  TimeExceeded get timeExceeded => $_getN(5);
  @$pb.TagNumber(6)
  set timeExceeded(TimeExceeded value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasTimeExceeded() => $_has(5);
  @$pb.TagNumber(6)
  void clearTimeExceeded() => $_clearField(6);
  @$pb.TagNumber(6)
  TimeExceeded ensureTimeExceeded() => $_ensure(5);

  @$pb.TagNumber(7)
  ServerOverloaded get serverOverloaded => $_getN(6);
  @$pb.TagNumber(7)
  set serverOverloaded(ServerOverloaded value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasServerOverloaded() => $_has(6);
  @$pb.TagNumber(7)
  void clearServerOverloaded() => $_clearField(7);
  @$pb.TagNumber(7)
  ServerOverloaded ensureServerOverloaded() => $_ensure(6);

  @$pb.TagNumber(8)
  Reconnecting get reconnecting => $_getN(7);
  @$pb.TagNumber(8)
  set reconnecting(Reconnecting value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasReconnecting() => $_has(7);
  @$pb.TagNumber(8)
  void clearReconnecting() => $_clearField(8);
  @$pb.TagNumber(8)
  Reconnecting ensureReconnecting() => $_ensure(7);

  @$pb.TagNumber(9)
  Reconnected get reconnected => $_getN(8);
  @$pb.TagNumber(9)
  set reconnected(Reconnected value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasReconnected() => $_has(8);
  @$pb.TagNumber(9)
  void clearReconnected() => $_clearField(9);
  @$pb.TagNumber(9)
  Reconnected ensureReconnected() => $_ensure(8);

  @$pb.TagNumber(10)
  PongMessage get pong => $_getN(9);
  @$pb.TagNumber(10)
  set pong(PongMessage value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasPong() => $_has(9);
  @$pb.TagNumber(10)
  void clearPong() => $_clearField(10);
  @$pb.TagNumber(10)
  PongMessage ensurePong() => $_ensure(9);

  @$pb.TagNumber(11)
  ErrorMessage get error => $_getN(10);
  @$pb.TagNumber(11)
  set error(ErrorMessage value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasError() => $_has(10);
  @$pb.TagNumber(11)
  void clearError() => $_clearField(11);
  @$pb.TagNumber(11)
  ErrorMessage ensureError() => $_ensure(10);

  @$pb.TagNumber(12)
  VoiceVerified get voiceVerified => $_getN(11);
  @$pb.TagNumber(12)
  set voiceVerified(VoiceVerified value) => $_setField(12, value);
  @$pb.TagNumber(12)
  $core.bool hasVoiceVerified() => $_has(11);
  @$pb.TagNumber(12)
  void clearVoiceVerified() => $_clearField(12);
  @$pb.TagNumber(12)
  VoiceVerified ensureVoiceVerified() => $_ensure(11);

  @$pb.TagNumber(13)
  SignupResult get signupResult => $_getN(12);
  @$pb.TagNumber(13)
  set signupResult(SignupResult value) => $_setField(13, value);
  @$pb.TagNumber(13)
  $core.bool hasSignupResult() => $_has(12);
  @$pb.TagNumber(13)
  void clearSignupResult() => $_clearField(13);
  @$pb.TagNumber(13)
  SignupResult ensureSignupResult() => $_ensure(12);

  @$pb.TagNumber(14)
  QualityLevel get qualityLevel => $_getN(13);
  @$pb.TagNumber(14)
  set qualityLevel(QualityLevel value) => $_setField(14, value);
  @$pb.TagNumber(14)
  $core.bool hasQualityLevel() => $_has(13);
  @$pb.TagNumber(14)
  void clearQualityLevel() => $_clearField(14);
  @$pb.TagNumber(14)
  QualityLevel ensureQualityLevel() => $_ensure(13);

  @$pb.TagNumber(15)
  VoiceSwitched get voiceSwitched => $_getN(14);
  @$pb.TagNumber(15)
  set voiceSwitched(VoiceSwitched value) => $_setField(15, value);
  @$pb.TagNumber(15)
  $core.bool hasVoiceSwitched() => $_has(14);
  @$pb.TagNumber(15)
  void clearVoiceSwitched() => $_clearField(15);
  @$pb.TagNumber(15)
  VoiceSwitched ensureVoiceSwitched() => $_ensure(14);
}

class VoiceVerified extends $pb.GeneratedMessage {
  factory VoiceVerified({
    $core.String? callType,
    $core.String? voiceId,
    $core.String? userName,
    $core.int? callCount,
    $core.double? similarity,
    $core.bool? isNew,
  }) {
    final result = create();
    if (callType != null) result.callType = callType;
    if (voiceId != null) result.voiceId = voiceId;
    if (userName != null) result.userName = userName;
    if (callCount != null) result.callCount = callCount;
    if (similarity != null) result.similarity = similarity;
    if (isNew != null) result.isNew = isNew;
    return result;
  }

  VoiceVerified._();

  factory VoiceVerified.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory VoiceVerified.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'VoiceVerified',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sofia.voice'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'callType')
    ..aOS(2, _omitFieldNames ? '' : 'voiceId')
    ..aOS(3, _omitFieldNames ? '' : 'userName')
    ..aI(4, _omitFieldNames ? '' : 'callCount')
    ..aD(5, _omitFieldNames ? '' : 'similarity', fieldType: $pb.PbFieldType.OF)
    ..aOB(6, _omitFieldNames ? '' : 'isNew')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VoiceVerified clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VoiceVerified copyWith(void Function(VoiceVerified) updates) =>
      super.copyWith((message) => updates(message as VoiceVerified))
          as VoiceVerified;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static VoiceVerified create() => VoiceVerified._();
  @$core.override
  VoiceVerified createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static VoiceVerified getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<VoiceVerified>(create);
  static VoiceVerified? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get callType => $_getSZ(0);
  @$pb.TagNumber(1)
  set callType($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCallType() => $_has(0);
  @$pb.TagNumber(1)
  void clearCallType() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get voiceId => $_getSZ(1);
  @$pb.TagNumber(2)
  set voiceId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasVoiceId() => $_has(1);
  @$pb.TagNumber(2)
  void clearVoiceId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get userName => $_getSZ(2);
  @$pb.TagNumber(3)
  set userName($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasUserName() => $_has(2);
  @$pb.TagNumber(3)
  void clearUserName() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get callCount => $_getIZ(3);
  @$pb.TagNumber(4)
  set callCount($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCallCount() => $_has(3);
  @$pb.TagNumber(4)
  void clearCallCount() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.double get similarity => $_getN(4);
  @$pb.TagNumber(5)
  set similarity($core.double value) => $_setFloat(4, value);
  @$pb.TagNumber(5)
  $core.bool hasSimilarity() => $_has(4);
  @$pb.TagNumber(5)
  void clearSimilarity() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get isNew => $_getBF(5);
  @$pb.TagNumber(6)
  set isNew($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasIsNew() => $_has(5);
  @$pb.TagNumber(6)
  void clearIsNew() => $_clearField(6);
}

class SignupResult extends $pb.GeneratedMessage {
  factory SignupResult({
    $core.String? status,
    $core.String? voiceId,
    $core.String? userId,
    $core.String? enrollmentId,
    $core.String? userName,
    $core.String? error,
  }) {
    final result = create();
    if (status != null) result.status = status;
    if (voiceId != null) result.voiceId = voiceId;
    if (userId != null) result.userId = userId;
    if (enrollmentId != null) result.enrollmentId = enrollmentId;
    if (userName != null) result.userName = userName;
    if (error != null) result.error = error;
    return result;
  }

  SignupResult._();

  factory SignupResult.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SignupResult.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SignupResult',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sofia.voice'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'status')
    ..aOS(2, _omitFieldNames ? '' : 'voiceId')
    ..aOS(3, _omitFieldNames ? '' : 'userId')
    ..aOS(4, _omitFieldNames ? '' : 'enrollmentId')
    ..aOS(5, _omitFieldNames ? '' : 'userName')
    ..aOS(6, _omitFieldNames ? '' : 'error')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SignupResult clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SignupResult copyWith(void Function(SignupResult) updates) =>
      super.copyWith((message) => updates(message as SignupResult))
          as SignupResult;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SignupResult create() => SignupResult._();
  @$core.override
  SignupResult createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static SignupResult getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SignupResult>(create);
  static SignupResult? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get status => $_getSZ(0);
  @$pb.TagNumber(1)
  set status($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasStatus() => $_has(0);
  @$pb.TagNumber(1)
  void clearStatus() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get voiceId => $_getSZ(1);
  @$pb.TagNumber(2)
  set voiceId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasVoiceId() => $_has(1);
  @$pb.TagNumber(2)
  void clearVoiceId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get userId => $_getSZ(2);
  @$pb.TagNumber(3)
  set userId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasUserId() => $_has(2);
  @$pb.TagNumber(3)
  void clearUserId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get enrollmentId => $_getSZ(3);
  @$pb.TagNumber(4)
  set enrollmentId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasEnrollmentId() => $_has(3);
  @$pb.TagNumber(4)
  void clearEnrollmentId() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get userName => $_getSZ(4);
  @$pb.TagNumber(5)
  set userName($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasUserName() => $_has(4);
  @$pb.TagNumber(5)
  void clearUserName() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get error => $_getSZ(5);
  @$pb.TagNumber(6)
  set error($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasError() => $_has(5);
  @$pb.TagNumber(6)
  void clearError() => $_clearField(6);
}

class SessionReady extends $pb.GeneratedMessage {
  factory SessionReady({
    $core.String? sessionId,
    $core.int? remainingMs,
  }) {
    final result = create();
    if (sessionId != null) result.sessionId = sessionId;
    if (remainingMs != null) result.remainingMs = remainingMs;
    return result;
  }

  SessionReady._();

  factory SessionReady.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SessionReady.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SessionReady',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sofia.voice'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..aI(2, _omitFieldNames ? '' : 'remainingMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionReady clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionReady copyWith(void Function(SessionReady) updates) =>
      super.copyWith((message) => updates(message as SessionReady))
          as SessionReady;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SessionReady create() => SessionReady._();
  @$core.override
  SessionReady createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static SessionReady getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SessionReady>(create);
  static SessionReady? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get remainingMs => $_getIZ(1);
  @$pb.TagNumber(2)
  set remainingMs($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRemainingMs() => $_has(1);
  @$pb.TagNumber(2)
  void clearRemainingMs() => $_clearField(2);
}

class SofiaSpeaking extends $pb.GeneratedMessage {
  factory SofiaSpeaking({
    $core.String? text,
  }) {
    final result = create();
    if (text != null) result.text = text;
    return result;
  }

  SofiaSpeaking._();

  factory SofiaSpeaking.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SofiaSpeaking.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SofiaSpeaking',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sofia.voice'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'text')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SofiaSpeaking clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SofiaSpeaking copyWith(void Function(SofiaSpeaking) updates) =>
      super.copyWith((message) => updates(message as SofiaSpeaking))
          as SofiaSpeaking;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SofiaSpeaking create() => SofiaSpeaking._();
  @$core.override
  SofiaSpeaking createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static SofiaSpeaking getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SofiaSpeaking>(create);
  static SofiaSpeaking? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get text => $_getSZ(0);
  @$pb.TagNumber(1)
  set text($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasText() => $_has(0);
  @$pb.TagNumber(1)
  void clearText() => $_clearField(1);
}

class SofiaDone extends $pb.GeneratedMessage {
  factory SofiaDone() => create();

  SofiaDone._();

  factory SofiaDone.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SofiaDone.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SofiaDone',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sofia.voice'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SofiaDone clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SofiaDone copyWith(void Function(SofiaDone) updates) =>
      super.copyWith((message) => updates(message as SofiaDone)) as SofiaDone;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SofiaDone create() => SofiaDone._();
  @$core.override
  SofiaDone createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static SofiaDone getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SofiaDone>(create);
  static SofiaDone? _defaultInstance;
}

class ClearBuffer extends $pb.GeneratedMessage {
  factory ClearBuffer() => create();

  ClearBuffer._();

  factory ClearBuffer.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ClearBuffer.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ClearBuffer',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sofia.voice'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ClearBuffer clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ClearBuffer copyWith(void Function(ClearBuffer) updates) =>
      super.copyWith((message) => updates(message as ClearBuffer))
          as ClearBuffer;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ClearBuffer create() => ClearBuffer._();
  @$core.override
  ClearBuffer createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static ClearBuffer getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ClearBuffer>(create);
  static ClearBuffer? _defaultInstance;
}

class TimeExceeded extends $pb.GeneratedMessage {
  factory TimeExceeded({
    $core.String? message,
  }) {
    final result = create();
    if (message != null) result.message = message;
    return result;
  }

  TimeExceeded._();

  factory TimeExceeded.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TimeExceeded.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TimeExceeded',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sofia.voice'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'message')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TimeExceeded clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TimeExceeded copyWith(void Function(TimeExceeded) updates) =>
      super.copyWith((message) => updates(message as TimeExceeded))
          as TimeExceeded;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TimeExceeded create() => TimeExceeded._();
  @$core.override
  TimeExceeded createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static TimeExceeded getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TimeExceeded>(create);
  static TimeExceeded? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get message => $_getSZ(0);
  @$pb.TagNumber(1)
  set message($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasMessage() => $_has(0);
  @$pb.TagNumber(1)
  void clearMessage() => $_clearField(1);
}

class ServerOverloaded extends $pb.GeneratedMessage {
  factory ServerOverloaded({
    $core.String? message,
    $core.String? reason,
  }) {
    final result = create();
    if (message != null) result.message = message;
    if (reason != null) result.reason = reason;
    return result;
  }

  ServerOverloaded._();

  factory ServerOverloaded.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ServerOverloaded.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ServerOverloaded',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sofia.voice'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'message')
    ..aOS(2, _omitFieldNames ? '' : 'reason')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ServerOverloaded clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ServerOverloaded copyWith(void Function(ServerOverloaded) updates) =>
      super.copyWith((message) => updates(message as ServerOverloaded))
          as ServerOverloaded;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ServerOverloaded create() => ServerOverloaded._();
  @$core.override
  ServerOverloaded createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static ServerOverloaded getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ServerOverloaded>(create);
  static ServerOverloaded? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get message => $_getSZ(0);
  @$pb.TagNumber(1)
  set message($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasMessage() => $_has(0);
  @$pb.TagNumber(1)
  void clearMessage() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get reason => $_getSZ(1);
  @$pb.TagNumber(2)
  set reason($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasReason() => $_has(1);
  @$pb.TagNumber(2)
  void clearReason() => $_clearField(2);
}

class Reconnecting extends $pb.GeneratedMessage {
  factory Reconnecting({
    $core.int? attempt,
    $core.int? maxAttempts,
  }) {
    final result = create();
    if (attempt != null) result.attempt = attempt;
    if (maxAttempts != null) result.maxAttempts = maxAttempts;
    return result;
  }

  Reconnecting._();

  factory Reconnecting.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Reconnecting.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Reconnecting',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sofia.voice'),
      createEmptyInstance: create)
    ..aI(1, _omitFieldNames ? '' : 'attempt')
    ..aI(2, _omitFieldNames ? '' : 'maxAttempts')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Reconnecting clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Reconnecting copyWith(void Function(Reconnecting) updates) =>
      super.copyWith((message) => updates(message as Reconnecting))
          as Reconnecting;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Reconnecting create() => Reconnecting._();
  @$core.override
  Reconnecting createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static Reconnecting getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Reconnecting>(create);
  static Reconnecting? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get attempt => $_getIZ(0);
  @$pb.TagNumber(1)
  set attempt($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAttempt() => $_has(0);
  @$pb.TagNumber(1)
  void clearAttempt() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get maxAttempts => $_getIZ(1);
  @$pb.TagNumber(2)
  set maxAttempts($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMaxAttempts() => $_has(1);
  @$pb.TagNumber(2)
  void clearMaxAttempts() => $_clearField(2);
}

class Reconnected extends $pb.GeneratedMessage {
  factory Reconnected() => create();

  Reconnected._();

  factory Reconnected.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Reconnected.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Reconnected',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sofia.voice'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Reconnected clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Reconnected copyWith(void Function(Reconnected) updates) =>
      super.copyWith((message) => updates(message as Reconnected))
          as Reconnected;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Reconnected create() => Reconnected._();
  @$core.override
  Reconnected createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static Reconnected getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Reconnected>(create);
  static Reconnected? _defaultInstance;
}

class PongMessage extends $pb.GeneratedMessage {
  factory PongMessage({
    $fixnum.Int64? serverTs,
  }) {
    final result = create();
    if (serverTs != null) result.serverTs = serverTs;
    return result;
  }

  PongMessage._();

  factory PongMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory PongMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PongMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sofia.voice'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'serverTs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PongMessage clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PongMessage copyWith(void Function(PongMessage) updates) =>
      super.copyWith((message) => updates(message as PongMessage))
          as PongMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PongMessage create() => PongMessage._();
  @$core.override
  PongMessage createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static PongMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PongMessage>(create);
  static PongMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get serverTs => $_getI64(0);
  @$pb.TagNumber(1)
  set serverTs($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasServerTs() => $_has(0);
  @$pb.TagNumber(1)
  void clearServerTs() => $_clearField(1);
}

class ErrorMessage extends $pb.GeneratedMessage {
  factory ErrorMessage({
    $core.String? message,
    $core.String? code,
  }) {
    final result = create();
    if (message != null) result.message = message;
    if (code != null) result.code = code;
    return result;
  }

  ErrorMessage._();

  factory ErrorMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ErrorMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ErrorMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sofia.voice'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'message')
    ..aOS(2, _omitFieldNames ? '' : 'code')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ErrorMessage clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ErrorMessage copyWith(void Function(ErrorMessage) updates) =>
      super.copyWith((message) => updates(message as ErrorMessage))
          as ErrorMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ErrorMessage create() => ErrorMessage._();
  @$core.override
  ErrorMessage createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static ErrorMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ErrorMessage>(create);
  static ErrorMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get message => $_getSZ(0);
  @$pb.TagNumber(1)
  set message($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasMessage() => $_has(0);
  @$pb.TagNumber(1)
  void clearMessage() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get code => $_getSZ(1);
  @$pb.TagNumber(2)
  set code($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCode() => $_has(1);
  @$pb.TagNumber(2)
  void clearCode() => $_clearField(2);
}

class QualityLevel extends $pb.GeneratedMessage {
  factory QualityLevel({
    $core.String? level,
    $core.int? elapsed,
    $core.int? remaining,
    $core.double? pct,
  }) {
    final result = create();
    if (level != null) result.level = level;
    if (elapsed != null) result.elapsed = elapsed;
    if (remaining != null) result.remaining = remaining;
    if (pct != null) result.pct = pct;
    return result;
  }

  QualityLevel._();

  factory QualityLevel.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory QualityLevel.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'QualityLevel',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sofia.voice'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'level')
    ..aI(2, _omitFieldNames ? '' : 'elapsed')
    ..aI(3, _omitFieldNames ? '' : 'remaining')
    ..aD(4, _omitFieldNames ? '' : 'pct', fieldType: $pb.PbFieldType.OF)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  QualityLevel clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  QualityLevel copyWith(void Function(QualityLevel) updates) =>
      super.copyWith((message) => updates(message as QualityLevel))
          as QualityLevel;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static QualityLevel create() => QualityLevel._();
  @$core.override
  QualityLevel createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static QualityLevel getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<QualityLevel>(create);
  static QualityLevel? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get level => $_getSZ(0);
  @$pb.TagNumber(1)
  set level($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasLevel() => $_has(0);
  @$pb.TagNumber(1)
  void clearLevel() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get elapsed => $_getIZ(1);
  @$pb.TagNumber(2)
  set elapsed($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasElapsed() => $_has(1);
  @$pb.TagNumber(2)
  void clearElapsed() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get remaining => $_getIZ(2);
  @$pb.TagNumber(3)
  set remaining($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRemaining() => $_has(2);
  @$pb.TagNumber(3)
  void clearRemaining() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.double get pct => $_getN(3);
  @$pb.TagNumber(4)
  set pct($core.double value) => $_setFloat(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPct() => $_has(3);
  @$pb.TagNumber(4)
  void clearPct() => $_clearField(4);
}

class VoiceSwitched extends $pb.GeneratedMessage {
  factory VoiceSwitched({
    $core.String? fromVoice,
    $core.String? toVoice,
    $core.String? toName,
  }) {
    final result = create();
    if (fromVoice != null) result.fromVoice = fromVoice;
    if (toVoice != null) result.toVoice = toVoice;
    if (toName != null) result.toName = toName;
    return result;
  }

  VoiceSwitched._();

  factory VoiceSwitched.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory VoiceSwitched.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'VoiceSwitched',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sofia.voice'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'fromVoice')
    ..aOS(2, _omitFieldNames ? '' : 'toVoice')
    ..aOS(3, _omitFieldNames ? '' : 'toName')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VoiceSwitched clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VoiceSwitched copyWith(void Function(VoiceSwitched) updates) =>
      super.copyWith((message) => updates(message as VoiceSwitched))
          as VoiceSwitched;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static VoiceSwitched create() => VoiceSwitched._();
  @$core.override
  VoiceSwitched createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static VoiceSwitched getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<VoiceSwitched>(create);
  static VoiceSwitched? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get fromVoice => $_getSZ(0);
  @$pb.TagNumber(1)
  set fromVoice($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasFromVoice() => $_has(0);
  @$pb.TagNumber(1)
  void clearFromVoice() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get toVoice => $_getSZ(1);
  @$pb.TagNumber(2)
  set toVoice($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasToVoice() => $_has(1);
  @$pb.TagNumber(2)
  void clearToVoice() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get toName => $_getSZ(2);
  @$pb.TagNumber(3)
  set toName($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasToName() => $_has(2);
  @$pb.TagNumber(3)
  void clearToName() => $_clearField(3);
}

/// ─── Availability Check ─────────────────────────────────────────────────────
class AvailabilityRequest extends $pb.GeneratedMessage {
  factory AvailabilityRequest({
    $core.String? clientIp,
  }) {
    final result = create();
    if (clientIp != null) result.clientIp = clientIp;
    return result;
  }

  AvailabilityRequest._();

  factory AvailabilityRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory AvailabilityRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AvailabilityRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sofia.voice'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'clientIp')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AvailabilityRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AvailabilityRequest copyWith(void Function(AvailabilityRequest) updates) =>
      super.copyWith((message) => updates(message as AvailabilityRequest))
          as AvailabilityRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static AvailabilityRequest create() => AvailabilityRequest._();
  @$core.override
  AvailabilityRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static AvailabilityRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AvailabilityRequest>(create);
  static AvailabilityRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get clientIp => $_getSZ(0);
  @$pb.TagNumber(1)
  set clientIp($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasClientIp() => $_has(0);
  @$pb.TagNumber(1)
  void clearClientIp() => $_clearField(1);
}

class AvailabilityResponse extends $pb.GeneratedMessage {
  factory AvailabilityResponse({
    $core.bool? available,
    $core.bool? allowed,
    $core.int? remainingMs,
    $core.int? maxUsageMs,
    $core.bool? serverOverloaded,
    $core.String? overloadReason,
    $core.int? activeCalls,
    $core.int? maxCalls,
  }) {
    final result = create();
    if (available != null) result.available = available;
    if (allowed != null) result.allowed = allowed;
    if (remainingMs != null) result.remainingMs = remainingMs;
    if (maxUsageMs != null) result.maxUsageMs = maxUsageMs;
    if (serverOverloaded != null) result.serverOverloaded = serverOverloaded;
    if (overloadReason != null) result.overloadReason = overloadReason;
    if (activeCalls != null) result.activeCalls = activeCalls;
    if (maxCalls != null) result.maxCalls = maxCalls;
    return result;
  }

  AvailabilityResponse._();

  factory AvailabilityResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory AvailabilityResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AvailabilityResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sofia.voice'),
      createEmptyInstance: create)
    ..aOB(1, _omitFieldNames ? '' : 'available')
    ..aOB(2, _omitFieldNames ? '' : 'allowed')
    ..aI(3, _omitFieldNames ? '' : 'remainingMs')
    ..aI(4, _omitFieldNames ? '' : 'maxUsageMs')
    ..aOB(5, _omitFieldNames ? '' : 'serverOverloaded')
    ..aOS(6, _omitFieldNames ? '' : 'overloadReason')
    ..aI(7, _omitFieldNames ? '' : 'activeCalls')
    ..aI(8, _omitFieldNames ? '' : 'maxCalls')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AvailabilityResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AvailabilityResponse copyWith(void Function(AvailabilityResponse) updates) =>
      super.copyWith((message) => updates(message as AvailabilityResponse))
          as AvailabilityResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static AvailabilityResponse create() => AvailabilityResponse._();
  @$core.override
  AvailabilityResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static AvailabilityResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AvailabilityResponse>(create);
  static AvailabilityResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get available => $_getBF(0);
  @$pb.TagNumber(1)
  set available($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAvailable() => $_has(0);
  @$pb.TagNumber(1)
  void clearAvailable() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get allowed => $_getBF(1);
  @$pb.TagNumber(2)
  set allowed($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAllowed() => $_has(1);
  @$pb.TagNumber(2)
  void clearAllowed() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get remainingMs => $_getIZ(2);
  @$pb.TagNumber(3)
  set remainingMs($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRemainingMs() => $_has(2);
  @$pb.TagNumber(3)
  void clearRemainingMs() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get maxUsageMs => $_getIZ(3);
  @$pb.TagNumber(4)
  set maxUsageMs($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasMaxUsageMs() => $_has(3);
  @$pb.TagNumber(4)
  void clearMaxUsageMs() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get serverOverloaded => $_getBF(4);
  @$pb.TagNumber(5)
  set serverOverloaded($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasServerOverloaded() => $_has(4);
  @$pb.TagNumber(5)
  void clearServerOverloaded() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get overloadReason => $_getSZ(5);
  @$pb.TagNumber(6)
  set overloadReason($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasOverloadReason() => $_has(5);
  @$pb.TagNumber(6)
  void clearOverloadReason() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.int get activeCalls => $_getIZ(6);
  @$pb.TagNumber(7)
  set activeCalls($core.int value) => $_setSignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasActiveCalls() => $_has(6);
  @$pb.TagNumber(7)
  void clearActiveCalls() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.int get maxCalls => $_getIZ(7);
  @$pb.TagNumber(8)
  set maxCalls($core.int value) => $_setSignedInt32(7, value);
  @$pb.TagNumber(8)
  $core.bool hasMaxCalls() => $_has(7);
  @$pb.TagNumber(8)
  void clearMaxCalls() => $_clearField(8);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
