import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

import '../contributions/contribution_constants.dart';
import '../generated/protocol.dart';

/// Result returned by a text-to-speech provider.
class TtsResult {
  const TtsResult({
    required this.audioBytes,
    required this.mimeType,
    required this.voice,
  });

  final Uint8List audioBytes;
  final String mimeType;
  final String voice;
}

/// Server-side abstraction for text-to-speech providers.
abstract class TextToSpeechProvider {
  String get providerName;

  Future<TtsResult> synthesize({
    required Session session,
    required String text,
    required String languageCode,
    required String voice,
  });
}

/// Gnani AI Timbre REST TTS provider.
///
/// Uses the documented REST endpoint
/// `POST https://api.vachana.ai/api/v1/tts/inference` with header
/// `X-API-Key-ID`, model `timbre-v3.0`, BCP-47 `language` (`en-IN`, `te-IN`,
/// `hi-IN`, `mr-IN`, `kn-IN`), `voice`, and `audio_config` (`wav`).
///
/// Reads `session.passwords['gnaniApiKey']` (`shared.gnaniApiKey`). Never logs
/// narration text or credentials.
class GnaniTimbreTtsProvider implements TextToSpeechProvider {
  const GnaniTimbreTtsProvider({
    this.baseUrl = 'https://api.vachana.ai',
    this.model = 'timbre-v3.0',
    this.sampleRate = 48000,
    this.timeout = const Duration(seconds: 45),
  });

  static const String defaultVoice = 'Shivani';

  final String baseUrl;
  final String model;
  final int sampleRate;
  final Duration timeout;

  @override
  String get providerName => 'gnani_timbre';

  @override
  Future<TtsResult> synthesize({
    required Session session,
    required String text,
    required String languageCode,
    required String voice,
  }) async {
    final apiKey = session.passwords['gnaniApiKey']?.trim();
    if (apiKey == null || apiKey.isEmpty) {
      throw ApiException(
        code: 'TTS_NOT_CONFIGURED',
        message: 'Text-to-speech credentials are not configured on the server.',
      );
    }

    final gnaniLang = gnaniLanguageCodes[languageCode];
    if (gnaniLang == null) {
      throw ApiException(
        code: 'INVALID_INPUT',
        message: 'Unsupported narration language "$languageCode".',
      );
    }

    final uri = Uri.parse('$baseUrl/api/v1/tts/inference');
    final payload = jsonEncode({
      'text': text,
      'voice': voice,
      'model': model,
      'language': gnaniLang,
      'audio_config': {
        'sample_rate': sampleRate,
        'encoding': 'linear_pcm',
        'container': 'wav',
      },
    });

    final client = HttpClient()..connectionTimeout = timeout;
    try {
      final request = await client.postUrl(uri).timeout(timeout);
      request.headers.set('X-API-Key-ID', apiKey);
      request.headers.set(
        HttpHeaders.contentTypeHeader,
        'application/json; charset=utf-8',
      );
      final encoded = utf8.encode(payload);
      request.contentLength = encoded.length;
      request.add(encoded);

      final response = await request.close().timeout(timeout);
      final builder = BytesBuilder(copy: false);
      await for (final chunk in response.timeout(timeout)) {
        builder.add(chunk);
      }
      final bytes = builder.toBytes();

      if (response.statusCode == 401 || response.statusCode == 403) {
        throw ApiException(
          code: 'EXTERNAL_AUTH_ERROR',
          message: 'Text-to-speech provider authentication failed.',
        );
      }
      if (response.statusCode == 429) {
        throw ApiException(
          code: 'RATE_LIMITED',
          message: 'Text-to-speech rate limit exceeded.',
        );
      }
      if (response.statusCode < 200 || response.statusCode >= 300) {
        session.log(
          'Gnani Timbre TTS returned HTTP ${response.statusCode}.',
          level: LogLevel.warning,
        );
        throw ApiException(
          code: 'EXTERNAL_SERVICE_ERROR',
          message:
              'Text-to-speech service failed with status ${response.statusCode}.',
        );
      }

      // Verify non-empty WAV payload ("RIFF").
      if (bytes.length < 44 ||
          bytes[0] != 0x52 ||
          bytes[1] != 0x49 ||
          bytes[2] != 0x46 ||
          bytes[3] != 0x46) {
        throw ApiException(
          code: 'EXTERNAL_SERVICE_ERROR',
          message:
              'Text-to-speech service returned a malformed audio response.',
        );
      }

      return TtsResult(
        audioBytes: bytes,
        mimeType: 'audio/wav',
        voice: voice,
      );
    } on ApiException {
      rethrow;
    } on Exception catch (e) {
      session.log(
        'Gnani Timbre TTS request failed: ${e.runtimeType}.',
        level: LogLevel.error,
      );
      throw ApiException(
        code: 'EXTERNAL_SERVICE_ERROR',
        message: 'Text-to-speech service is currently unavailable.',
      );
    } finally {
      client.close(force: true);
    }
  }
}
