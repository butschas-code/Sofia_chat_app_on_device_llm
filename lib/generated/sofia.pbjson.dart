// This is a generated file - do not edit.
//
// Generated from sofia.proto.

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

@$core.Deprecated('Use callRequestDescriptor instead')
const CallRequest$json = {
  '1': 'CallRequest',
  '2': [
    {
      '1': 'init',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.sofia.voice.CallInit',
      '9': 0,
      '10': 'init'
    },
    {
      '1': 'audio',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.sofia.voice.AudioChunk',
      '9': 0,
      '10': 'audio'
    },
    {
      '1': 'ping',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.sofia.voice.PingMessage',
      '9': 0,
      '10': 'ping'
    },
    {
      '1': 'interrupt',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.sofia.voice.InterruptSignal',
      '9': 0,
      '10': 'interrupt'
    },
    {
      '1': 'signup',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.sofia.voice.SignupRequest',
      '9': 0,
      '10': 'signup'
    },
  ],
  '8': [
    {'1': 'payload'},
  ],
};

/// Descriptor for `CallRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List callRequestDescriptor = $convert.base64Decode(
    'CgtDYWxsUmVxdWVzdBIrCgRpbml0GAEgASgLMhUuc29maWEudm9pY2UuQ2FsbEluaXRIAFIEaW'
    '5pdBIvCgVhdWRpbxgCIAEoCzIXLnNvZmlhLnZvaWNlLkF1ZGlvQ2h1bmtIAFIFYXVkaW8SLgoE'
    'cGluZxgDIAEoCzIYLnNvZmlhLnZvaWNlLlBpbmdNZXNzYWdlSABSBHBpbmcSPAoJaW50ZXJydX'
    'B0GAQgASgLMhwuc29maWEudm9pY2UuSW50ZXJydXB0U2lnbmFsSABSCWludGVycnVwdBI0CgZz'
    'aWdudXAYBSABKAsyGi5zb2ZpYS52b2ljZS5TaWdudXBSZXF1ZXN0SABSBnNpZ251cEIJCgdwYX'
    'lsb2Fk');

@$core.Deprecated('Use signupRequestDescriptor instead')
const SignupRequest$json = {
  '1': 'SignupRequest',
  '2': [
    {'1': 'name', '3': 1, '4': 1, '5': 9, '10': 'name'},
    {'1': 'email', '3': 2, '4': 1, '5': 9, '10': 'email'},
    {'1': 'company', '3': 3, '4': 1, '5': 9, '10': 'company'},
    {'1': 'role', '3': 4, '4': 1, '5': 9, '10': 'role'},
  ],
};

/// Descriptor for `SignupRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List signupRequestDescriptor = $convert.base64Decode(
    'Cg1TaWdudXBSZXF1ZXN0EhIKBG5hbWUYASABKAlSBG5hbWUSFAoFZW1haWwYAiABKAlSBWVtYW'
    'lsEhgKB2NvbXBhbnkYAyABKAlSB2NvbXBhbnkSEgoEcm9sZRgEIAEoCVIEcm9sZQ==');

@$core.Deprecated('Use callInitDescriptor instead')
const CallInit$json = {
  '1': 'CallInit',
  '2': [
    {'1': 'lang', '3': 1, '4': 1, '5': 9, '10': 'lang'},
    {'1': 'client_ip', '3': 2, '4': 1, '5': 9, '10': 'clientIp'},
    {'1': 'client_id', '3': 3, '4': 1, '5': 9, '10': 'clientId'},
    {
      '1': 'metadata',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.sofia.voice.CallInit.MetadataEntry',
      '10': 'metadata'
    },
    {'1': 'voice_id', '3': 5, '4': 1, '5': 9, '10': 'voiceId'},
  ],
  '3': [CallInit_MetadataEntry$json],
};

@$core.Deprecated('Use callInitDescriptor instead')
const CallInit_MetadataEntry$json = {
  '1': 'MetadataEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `CallInit`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List callInitDescriptor = $convert.base64Decode(
    'CghDYWxsSW5pdBISCgRsYW5nGAEgASgJUgRsYW5nEhsKCWNsaWVudF9pcBgCIAEoCVIIY2xpZW'
    '50SXASGwoJY2xpZW50X2lkGAMgASgJUghjbGllbnRJZBI/CghtZXRhZGF0YRgEIAMoCzIjLnNv'
    'ZmlhLnZvaWNlLkNhbGxJbml0Lk1ldGFkYXRhRW50cnlSCG1ldGFkYXRhEhkKCHZvaWNlX2lkGA'
    'UgASgJUgd2b2ljZUlkGjsKDU1ldGFkYXRhRW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdmFs'
    'dWUYAiABKAlSBXZhbHVlOgI4AQ==');

@$core.Deprecated('Use audioChunkDescriptor instead')
const AudioChunk$json = {
  '1': 'AudioChunk',
  '2': [
    {'1': 'pcm_data', '3': 1, '4': 1, '5': 12, '10': 'pcmData'},
    {'1': 'sample_rate', '3': 2, '4': 1, '5': 5, '10': 'sampleRate'},
    {'1': 'channels', '3': 3, '4': 1, '5': 5, '10': 'channels'},
  ],
};

/// Descriptor for `AudioChunk`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List audioChunkDescriptor = $convert.base64Decode(
    'CgpBdWRpb0NodW5rEhkKCHBjbV9kYXRhGAEgASgMUgdwY21EYXRhEh8KC3NhbXBsZV9yYXRlGA'
    'IgASgFUgpzYW1wbGVSYXRlEhoKCGNoYW5uZWxzGAMgASgFUghjaGFubmVscw==');

@$core.Deprecated('Use pingMessageDescriptor instead')
const PingMessage$json = {
  '1': 'PingMessage',
  '2': [
    {'1': 'client_ts', '3': 1, '4': 1, '5': 3, '10': 'clientTs'},
  ],
};

/// Descriptor for `PingMessage`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pingMessageDescriptor = $convert
    .base64Decode('CgtQaW5nTWVzc2FnZRIbCgljbGllbnRfdHMYASABKANSCGNsaWVudFRz');

@$core.Deprecated('Use interruptSignalDescriptor instead')
const InterruptSignal$json = {
  '1': 'InterruptSignal',
};

/// Descriptor for `InterruptSignal`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List interruptSignalDescriptor =
    $convert.base64Decode('Cg9JbnRlcnJ1cHRTaWduYWw=');

@$core.Deprecated('Use callResponseDescriptor instead')
const CallResponse$json = {
  '1': 'CallResponse',
  '2': [
    {
      '1': 'session_ready',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.sofia.voice.SessionReady',
      '9': 0,
      '10': 'sessionReady'
    },
    {
      '1': 'audio',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.sofia.voice.AudioChunk',
      '9': 0,
      '10': 'audio'
    },
    {
      '1': 'sofia_speaking',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.sofia.voice.SofiaSpeaking',
      '9': 0,
      '10': 'sofiaSpeaking'
    },
    {
      '1': 'sofia_done',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.sofia.voice.SofiaDone',
      '9': 0,
      '10': 'sofiaDone'
    },
    {
      '1': 'clear_buffer',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.sofia.voice.ClearBuffer',
      '9': 0,
      '10': 'clearBuffer'
    },
    {
      '1': 'time_exceeded',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.sofia.voice.TimeExceeded',
      '9': 0,
      '10': 'timeExceeded'
    },
    {
      '1': 'server_overloaded',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.sofia.voice.ServerOverloaded',
      '9': 0,
      '10': 'serverOverloaded'
    },
    {
      '1': 'reconnecting',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.sofia.voice.Reconnecting',
      '9': 0,
      '10': 'reconnecting'
    },
    {
      '1': 'reconnected',
      '3': 9,
      '4': 1,
      '5': 11,
      '6': '.sofia.voice.Reconnected',
      '9': 0,
      '10': 'reconnected'
    },
    {
      '1': 'pong',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.sofia.voice.PongMessage',
      '9': 0,
      '10': 'pong'
    },
    {
      '1': 'error',
      '3': 11,
      '4': 1,
      '5': 11,
      '6': '.sofia.voice.ErrorMessage',
      '9': 0,
      '10': 'error'
    },
    {
      '1': 'voice_verified',
      '3': 12,
      '4': 1,
      '5': 11,
      '6': '.sofia.voice.VoiceVerified',
      '9': 0,
      '10': 'voiceVerified'
    },
    {
      '1': 'signup_result',
      '3': 13,
      '4': 1,
      '5': 11,
      '6': '.sofia.voice.SignupResult',
      '9': 0,
      '10': 'signupResult'
    },
    {
      '1': 'quality_level',
      '3': 14,
      '4': 1,
      '5': 11,
      '6': '.sofia.voice.QualityLevel',
      '9': 0,
      '10': 'qualityLevel'
    },
    {
      '1': 'voice_switched',
      '3': 15,
      '4': 1,
      '5': 11,
      '6': '.sofia.voice.VoiceSwitched',
      '9': 0,
      '10': 'voiceSwitched'
    },
  ],
  '8': [
    {'1': 'payload'},
  ],
};

/// Descriptor for `CallResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List callResponseDescriptor = $convert.base64Decode(
    'CgxDYWxsUmVzcG9uc2USQAoNc2Vzc2lvbl9yZWFkeRgBIAEoCzIZLnNvZmlhLnZvaWNlLlNlc3'
    'Npb25SZWFkeUgAUgxzZXNzaW9uUmVhZHkSLwoFYXVkaW8YAiABKAsyFy5zb2ZpYS52b2ljZS5B'
    'dWRpb0NodW5rSABSBWF1ZGlvEkMKDnNvZmlhX3NwZWFraW5nGAMgASgLMhouc29maWEudm9pY2'
    'UuU29maWFTcGVha2luZ0gAUg1zb2ZpYVNwZWFraW5nEjcKCnNvZmlhX2RvbmUYBCABKAsyFi5z'
    'b2ZpYS52b2ljZS5Tb2ZpYURvbmVIAFIJc29maWFEb25lEj0KDGNsZWFyX2J1ZmZlchgFIAEoCz'
    'IYLnNvZmlhLnZvaWNlLkNsZWFyQnVmZmVySABSC2NsZWFyQnVmZmVyEkAKDXRpbWVfZXhjZWVk'
    'ZWQYBiABKAsyGS5zb2ZpYS52b2ljZS5UaW1lRXhjZWVkZWRIAFIMdGltZUV4Y2VlZGVkEkwKEX'
    'NlcnZlcl9vdmVybG9hZGVkGAcgASgLMh0uc29maWEudm9pY2UuU2VydmVyT3ZlcmxvYWRlZEgA'
    'UhBzZXJ2ZXJPdmVybG9hZGVkEj8KDHJlY29ubmVjdGluZxgIIAEoCzIZLnNvZmlhLnZvaWNlLl'
    'JlY29ubmVjdGluZ0gAUgxyZWNvbm5lY3RpbmcSPAoLcmVjb25uZWN0ZWQYCSABKAsyGC5zb2Zp'
    'YS52b2ljZS5SZWNvbm5lY3RlZEgAUgtyZWNvbm5lY3RlZBIuCgRwb25nGAogASgLMhguc29maW'
    'Eudm9pY2UuUG9uZ01lc3NhZ2VIAFIEcG9uZxIxCgVlcnJvchgLIAEoCzIZLnNvZmlhLnZvaWNl'
    'LkVycm9yTWVzc2FnZUgAUgVlcnJvchJDCg52b2ljZV92ZXJpZmllZBgMIAEoCzIaLnNvZmlhLn'
    'ZvaWNlLlZvaWNlVmVyaWZpZWRIAFINdm9pY2VWZXJpZmllZBJACg1zaWdudXBfcmVzdWx0GA0g'
    'ASgLMhkuc29maWEudm9pY2UuU2lnbnVwUmVzdWx0SABSDHNpZ251cFJlc3VsdBJACg1xdWFsaX'
    'R5X2xldmVsGA4gASgLMhkuc29maWEudm9pY2UuUXVhbGl0eUxldmVsSABSDHF1YWxpdHlMZXZl'
    'bBJDCg52b2ljZV9zd2l0Y2hlZBgPIAEoCzIaLnNvZmlhLnZvaWNlLlZvaWNlU3dpdGNoZWRIAF'
    'INdm9pY2VTd2l0Y2hlZEIJCgdwYXlsb2Fk');

@$core.Deprecated('Use voiceVerifiedDescriptor instead')
const VoiceVerified$json = {
  '1': 'VoiceVerified',
  '2': [
    {'1': 'call_type', '3': 1, '4': 1, '5': 9, '10': 'callType'},
    {'1': 'voice_id', '3': 2, '4': 1, '5': 9, '10': 'voiceId'},
    {'1': 'user_name', '3': 3, '4': 1, '5': 9, '10': 'userName'},
    {'1': 'call_count', '3': 4, '4': 1, '5': 5, '10': 'callCount'},
    {'1': 'similarity', '3': 5, '4': 1, '5': 2, '10': 'similarity'},
    {'1': 'is_new', '3': 6, '4': 1, '5': 8, '10': 'isNew'},
  ],
};

/// Descriptor for `VoiceVerified`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List voiceVerifiedDescriptor = $convert.base64Decode(
    'Cg1Wb2ljZVZlcmlmaWVkEhsKCWNhbGxfdHlwZRgBIAEoCVIIY2FsbFR5cGUSGQoIdm9pY2VfaW'
    'QYAiABKAlSB3ZvaWNlSWQSGwoJdXNlcl9uYW1lGAMgASgJUgh1c2VyTmFtZRIdCgpjYWxsX2Nv'
    'dW50GAQgASgFUgljYWxsQ291bnQSHgoKc2ltaWxhcml0eRgFIAEoAlIKc2ltaWxhcml0eRIVCg'
    'Zpc19uZXcYBiABKAhSBWlzTmV3');

@$core.Deprecated('Use signupResultDescriptor instead')
const SignupResult$json = {
  '1': 'SignupResult',
  '2': [
    {'1': 'status', '3': 1, '4': 1, '5': 9, '10': 'status'},
    {'1': 'voice_id', '3': 2, '4': 1, '5': 9, '10': 'voiceId'},
    {'1': 'user_id', '3': 3, '4': 1, '5': 9, '10': 'userId'},
    {'1': 'enrollment_id', '3': 4, '4': 1, '5': 9, '10': 'enrollmentId'},
    {'1': 'user_name', '3': 5, '4': 1, '5': 9, '10': 'userName'},
    {'1': 'error', '3': 6, '4': 1, '5': 9, '10': 'error'},
  ],
};

/// Descriptor for `SignupResult`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List signupResultDescriptor = $convert.base64Decode(
    'CgxTaWdudXBSZXN1bHQSFgoGc3RhdHVzGAEgASgJUgZzdGF0dXMSGQoIdm9pY2VfaWQYAiABKA'
    'lSB3ZvaWNlSWQSFwoHdXNlcl9pZBgDIAEoCVIGdXNlcklkEiMKDWVucm9sbG1lbnRfaWQYBCAB'
    'KAlSDGVucm9sbG1lbnRJZBIbCgl1c2VyX25hbWUYBSABKAlSCHVzZXJOYW1lEhQKBWVycm9yGA'
    'YgASgJUgVlcnJvcg==');

@$core.Deprecated('Use sessionReadyDescriptor instead')
const SessionReady$json = {
  '1': 'SessionReady',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'remaining_ms', '3': 2, '4': 1, '5': 5, '10': 'remainingMs'},
  ],
};

/// Descriptor for `SessionReady`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sessionReadyDescriptor = $convert.base64Decode(
    'CgxTZXNzaW9uUmVhZHkSHQoKc2Vzc2lvbl9pZBgBIAEoCVIJc2Vzc2lvbklkEiEKDHJlbWFpbm'
    'luZ19tcxgCIAEoBVILcmVtYWluaW5nTXM=');

@$core.Deprecated('Use sofiaSpeakingDescriptor instead')
const SofiaSpeaking$json = {
  '1': 'SofiaSpeaking',
  '2': [
    {'1': 'text', '3': 1, '4': 1, '5': 9, '10': 'text'},
  ],
};

/// Descriptor for `SofiaSpeaking`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sofiaSpeakingDescriptor =
    $convert.base64Decode('Cg1Tb2ZpYVNwZWFraW5nEhIKBHRleHQYASABKAlSBHRleHQ=');

@$core.Deprecated('Use sofiaDoneDescriptor instead')
const SofiaDone$json = {
  '1': 'SofiaDone',
};

/// Descriptor for `SofiaDone`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sofiaDoneDescriptor =
    $convert.base64Decode('CglTb2ZpYURvbmU=');

@$core.Deprecated('Use clearBufferDescriptor instead')
const ClearBuffer$json = {
  '1': 'ClearBuffer',
};

/// Descriptor for `ClearBuffer`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List clearBufferDescriptor =
    $convert.base64Decode('CgtDbGVhckJ1ZmZlcg==');

@$core.Deprecated('Use timeExceededDescriptor instead')
const TimeExceeded$json = {
  '1': 'TimeExceeded',
  '2': [
    {'1': 'message', '3': 1, '4': 1, '5': 9, '10': 'message'},
  ],
};

/// Descriptor for `TimeExceeded`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List timeExceededDescriptor = $convert
    .base64Decode('CgxUaW1lRXhjZWVkZWQSGAoHbWVzc2FnZRgBIAEoCVIHbWVzc2FnZQ==');

@$core.Deprecated('Use serverOverloadedDescriptor instead')
const ServerOverloaded$json = {
  '1': 'ServerOverloaded',
  '2': [
    {'1': 'message', '3': 1, '4': 1, '5': 9, '10': 'message'},
    {'1': 'reason', '3': 2, '4': 1, '5': 9, '10': 'reason'},
  ],
};

/// Descriptor for `ServerOverloaded`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List serverOverloadedDescriptor = $convert.base64Decode(
    'ChBTZXJ2ZXJPdmVybG9hZGVkEhgKB21lc3NhZ2UYASABKAlSB21lc3NhZ2USFgoGcmVhc29uGA'
    'IgASgJUgZyZWFzb24=');

@$core.Deprecated('Use reconnectingDescriptor instead')
const Reconnecting$json = {
  '1': 'Reconnecting',
  '2': [
    {'1': 'attempt', '3': 1, '4': 1, '5': 5, '10': 'attempt'},
    {'1': 'max_attempts', '3': 2, '4': 1, '5': 5, '10': 'maxAttempts'},
  ],
};

/// Descriptor for `Reconnecting`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List reconnectingDescriptor = $convert.base64Decode(
    'CgxSZWNvbm5lY3RpbmcSGAoHYXR0ZW1wdBgBIAEoBVIHYXR0ZW1wdBIhCgxtYXhfYXR0ZW1wdH'
    'MYAiABKAVSC21heEF0dGVtcHRz');

@$core.Deprecated('Use reconnectedDescriptor instead')
const Reconnected$json = {
  '1': 'Reconnected',
};

/// Descriptor for `Reconnected`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List reconnectedDescriptor =
    $convert.base64Decode('CgtSZWNvbm5lY3RlZA==');

@$core.Deprecated('Use pongMessageDescriptor instead')
const PongMessage$json = {
  '1': 'PongMessage',
  '2': [
    {'1': 'server_ts', '3': 1, '4': 1, '5': 3, '10': 'serverTs'},
  ],
};

/// Descriptor for `PongMessage`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pongMessageDescriptor = $convert
    .base64Decode('CgtQb25nTWVzc2FnZRIbCglzZXJ2ZXJfdHMYASABKANSCHNlcnZlclRz');

@$core.Deprecated('Use errorMessageDescriptor instead')
const ErrorMessage$json = {
  '1': 'ErrorMessage',
  '2': [
    {'1': 'message', '3': 1, '4': 1, '5': 9, '10': 'message'},
    {'1': 'code', '3': 2, '4': 1, '5': 9, '10': 'code'},
  ],
};

/// Descriptor for `ErrorMessage`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List errorMessageDescriptor = $convert.base64Decode(
    'CgxFcnJvck1lc3NhZ2USGAoHbWVzc2FnZRgBIAEoCVIHbWVzc2FnZRISCgRjb2RlGAIgASgJUg'
    'Rjb2Rl');

@$core.Deprecated('Use qualityLevelDescriptor instead')
const QualityLevel$json = {
  '1': 'QualityLevel',
  '2': [
    {'1': 'level', '3': 1, '4': 1, '5': 9, '10': 'level'},
    {'1': 'elapsed', '3': 2, '4': 1, '5': 5, '10': 'elapsed'},
    {'1': 'remaining', '3': 3, '4': 1, '5': 5, '10': 'remaining'},
    {'1': 'pct', '3': 4, '4': 1, '5': 2, '10': 'pct'},
  ],
};

/// Descriptor for `QualityLevel`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List qualityLevelDescriptor = $convert.base64Decode(
    'CgxRdWFsaXR5TGV2ZWwSFAoFbGV2ZWwYASABKAlSBWxldmVsEhgKB2VsYXBzZWQYAiABKAVSB2'
    'VsYXBzZWQSHAoJcmVtYWluaW5nGAMgASgFUglyZW1haW5pbmcSEAoDcGN0GAQgASgCUgNwY3Q=');

@$core.Deprecated('Use voiceSwitchedDescriptor instead')
const VoiceSwitched$json = {
  '1': 'VoiceSwitched',
  '2': [
    {'1': 'from_voice', '3': 1, '4': 1, '5': 9, '10': 'fromVoice'},
    {'1': 'to_voice', '3': 2, '4': 1, '5': 9, '10': 'toVoice'},
    {'1': 'to_name', '3': 3, '4': 1, '5': 9, '10': 'toName'},
  ],
};

/// Descriptor for `VoiceSwitched`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List voiceSwitchedDescriptor = $convert.base64Decode(
    'Cg1Wb2ljZVN3aXRjaGVkEh0KCmZyb21fdm9pY2UYASABKAlSCWZyb21Wb2ljZRIZCgh0b192b2'
    'ljZRgCIAEoCVIHdG9Wb2ljZRIXCgd0b19uYW1lGAMgASgJUgZ0b05hbWU=');

@$core.Deprecated('Use availabilityRequestDescriptor instead')
const AvailabilityRequest$json = {
  '1': 'AvailabilityRequest',
  '2': [
    {'1': 'client_ip', '3': 1, '4': 1, '5': 9, '10': 'clientIp'},
  ],
};

/// Descriptor for `AvailabilityRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List availabilityRequestDescriptor =
    $convert.base64Decode(
        'ChNBdmFpbGFiaWxpdHlSZXF1ZXN0EhsKCWNsaWVudF9pcBgBIAEoCVIIY2xpZW50SXA=');

@$core.Deprecated('Use availabilityResponseDescriptor instead')
const AvailabilityResponse$json = {
  '1': 'AvailabilityResponse',
  '2': [
    {'1': 'available', '3': 1, '4': 1, '5': 8, '10': 'available'},
    {'1': 'allowed', '3': 2, '4': 1, '5': 8, '10': 'allowed'},
    {'1': 'remaining_ms', '3': 3, '4': 1, '5': 5, '10': 'remainingMs'},
    {'1': 'max_usage_ms', '3': 4, '4': 1, '5': 5, '10': 'maxUsageMs'},
    {
      '1': 'server_overloaded',
      '3': 5,
      '4': 1,
      '5': 8,
      '10': 'serverOverloaded'
    },
    {'1': 'overload_reason', '3': 6, '4': 1, '5': 9, '10': 'overloadReason'},
    {'1': 'active_calls', '3': 7, '4': 1, '5': 5, '10': 'activeCalls'},
    {'1': 'max_calls', '3': 8, '4': 1, '5': 5, '10': 'maxCalls'},
  ],
};

/// Descriptor for `AvailabilityResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List availabilityResponseDescriptor = $convert.base64Decode(
    'ChRBdmFpbGFiaWxpdHlSZXNwb25zZRIcCglhdmFpbGFibGUYASABKAhSCWF2YWlsYWJsZRIYCg'
    'dhbGxvd2VkGAIgASgIUgdhbGxvd2VkEiEKDHJlbWFpbmluZ19tcxgDIAEoBVILcmVtYWluaW5n'
    'TXMSIAoMbWF4X3VzYWdlX21zGAQgASgFUgptYXhVc2FnZU1zEisKEXNlcnZlcl9vdmVybG9hZG'
    'VkGAUgASgIUhBzZXJ2ZXJPdmVybG9hZGVkEicKD292ZXJsb2FkX3JlYXNvbhgGIAEoCVIOb3Zl'
    'cmxvYWRSZWFzb24SIQoMYWN0aXZlX2NhbGxzGAcgASgFUgthY3RpdmVDYWxscxIbCgltYXhfY2'
    'FsbHMYCCABKAVSCG1heENhbGxz');
