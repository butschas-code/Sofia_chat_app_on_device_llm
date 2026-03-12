#!/usr/bin/env bash
# Regenerate Dart gRPC code from lib/proto/sofia.proto (S.O.F.I.A. 2.0 VoiceService).
# Requires: brew install protobuf && dart pub global activate protoc_plugin
set -e
cd "$(dirname "$0")/.."
export PATH="$PATH:$HOME/.pub-cache/bin"
mkdir -p lib/generated
protoc --dart_out=grpc:lib/generated -Ilib/proto lib/proto/sofia.proto
echo "Generated lib/generated/ (VoiceService, CallRequest/Response, Availability)."
