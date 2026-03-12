// This is a generated file - do not edit.
//
// Generated from sofia.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:async' as $async;
import 'dart:core' as $core;

import 'package:grpc/service_api.dart' as $grpc;
import 'package:protobuf/protobuf.dart' as $pb;

import 'sofia.pb.dart' as $0;

export 'sofia.pb.dart';

/// ─── Main Voice Service ─────────────────────────────────────────────────────
@$pb.GrpcServiceName('sofia.voice.VoiceService')
class VoiceServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  VoiceServiceClient(super.channel, {super.options, super.interceptors});

  /// Bidirectional streaming: client sends audio + control, server sends audio + events.
  /// One RPC call = one phone call session.
  $grpc.ResponseStream<$0.CallResponse> startCall(
    $async.Stream<$0.CallRequest> request, {
    $grpc.CallOptions? options,
  }) {
    return $createStreamingCall(_$startCall, request, options: options);
  }

  /// Unary: check server health & capacity before initiating a call.
  $grpc.ResponseFuture<$0.AvailabilityResponse> checkAvailability(
    $0.AvailabilityRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$checkAvailability, request, options: options);
  }

  // method descriptors

  static final _$startCall =
      $grpc.ClientMethod<$0.CallRequest, $0.CallResponse>(
          '/sofia.voice.VoiceService/StartCall',
          ($0.CallRequest value) => value.writeToBuffer(),
          $0.CallResponse.fromBuffer);
  static final _$checkAvailability =
      $grpc.ClientMethod<$0.AvailabilityRequest, $0.AvailabilityResponse>(
          '/sofia.voice.VoiceService/CheckAvailability',
          ($0.AvailabilityRequest value) => value.writeToBuffer(),
          $0.AvailabilityResponse.fromBuffer);
}

@$pb.GrpcServiceName('sofia.voice.VoiceService')
abstract class VoiceServiceBase extends $grpc.Service {
  $core.String get $name => 'sofia.voice.VoiceService';

  VoiceServiceBase() {
    $addMethod($grpc.ServiceMethod<$0.CallRequest, $0.CallResponse>(
        'StartCall',
        startCall,
        true,
        true,
        ($core.List<$core.int> value) => $0.CallRequest.fromBuffer(value),
        ($0.CallResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.AvailabilityRequest, $0.AvailabilityResponse>(
            'CheckAvailability',
            checkAvailability_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.AvailabilityRequest.fromBuffer(value),
            ($0.AvailabilityResponse value) => value.writeToBuffer()));
  }

  $async.Stream<$0.CallResponse> startCall(
      $grpc.ServiceCall call, $async.Stream<$0.CallRequest> request);

  $async.Future<$0.AvailabilityResponse> checkAvailability_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.AvailabilityRequest> $request) async {
    return checkAvailability($call, await $request);
  }

  $async.Future<$0.AvailabilityResponse> checkAvailability(
      $grpc.ServiceCall call, $0.AvailabilityRequest request);
}
