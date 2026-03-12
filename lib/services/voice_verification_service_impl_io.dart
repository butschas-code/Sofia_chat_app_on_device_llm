import 'dart:io';

import 'package:dio/dio.dart' as dio;
import 'package:supabase_flutter/supabase_flutter.dart';

import '../supabase_config.dart';
import 'voice_verification_service.dart';

/// Uploads recorded audio file to voice verification endpoint (NeMo). IO-only.
Future<VoiceVerificationResult> uploadAndVerifyPath(String path) async {
  final file = File(path);
  if (!await file.exists()) {
    return const VoiceVerificationResult(
      verified: false,
      message: 'Audiodatei nicht gefunden',
    );
  }

  final client = dio.Dio();
  final token = Supabase.instance.client.auth.currentSession?.accessToken;
  final headers = <String, dynamic>{
    'Authorization': 'Bearer $supabaseAnonKey',
    if (token != null) 'X-User-Token': token,
  };

  final formData = dio.FormData.fromMap({
    'audio': await dio.MultipartFile.fromFile(
      path,
      filename: 'voice.m4a',
    ),
  });

  try {
    final response = await client.post<Map<String, dynamic>>(
      voiceVerificationEndpoint,
      data: formData,
      options: dio.Options(
        headers: headers,
        contentType: 'multipart/form-data',
        responseType: dio.ResponseType.json,
      ),
    );

    final data = response.data;
    if (data == null) {
      return const VoiceVerificationResult(
        verified: false,
        message: 'Keine Antwort vom Server',
      );
    }

    return VoiceVerificationResult.fromJson(data);
  } catch (e) {
    return VoiceVerificationResult(
      verified: false,
      message: 'Serverfehler: $e',
    );
  } finally {
    try {
      await file.delete();
    } catch (_) {}
  }
}
