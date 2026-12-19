import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

import '../contributions/contribution_constants.dart';
import '../generated/protocol.dart';

/// Result returned by a speech-to-text provider.
class SttResult {
  const SttResult({
    required this.transcript,
    this.detectedLanguageCode,
    this.requestId,
  });

  final String transcript;
  final String? detectedLanguageCode;
  final String? requestId;
}

/// Server-side abstraction for speech-to-text providers.
abstract class SpeechToTextProvider {
  String get providerName;

  Future<SttResult> transcribe({
    required Session session,
    required Uint8List audioBytes,
    required String filename,
    required String mimeType,
    required String languageCode,
  });
}

/// Gnani AI Prisma REST STT provider.
///
/// Uses the documented Vachana REST endpoint (`POST https://api.vachana.ai/stt/v3`)
/// with header `X-API-Key-ID`, form fields `audio_file`, `model=prisma-v3.0`,
/// and `language_code` (BCP-47, e.g. `te-IN`).
///
/// Credentials are read exclusively from `session.passwords['gnaniApiKey']`
/// (configured under `shared.gnaniApiKey` in `config/passwords.yaml` locally
/// or Serverpod Cloud secrets in production). Never logs or exposes the key.
///
/// Note: The synchronous REST `/stt/v3` endpoint supports clips up to 30s;
/// longer recordings require the asynchronous `/stt/v3/batch/jobs` API.
class GnaniPrismaSttProvider implements SpeechToTextProvider {
  const GnaniPrismaSttProvider({
    this.baseUrl = 'https://api.vachana.ai',
    this.model = 'prisma-v3.0',
    this.timeout = const Duration(seconds: 45),
  });

  final String baseUrl;
  final String model;
  final Duration timeout;

  @override
  String get providerName => 'gnani_prisma';

  @override
  Future<SttResult> transcribe({
    required Session session,
    required Uint8List audioBytes,
    required String filename,
    required String mimeType,
    required String languageCode,
  }) async {
    final apiKey = session.passwords['gnaniApiKey']?.trim();
    if (apiKey == null || apiKey.isEmpty) {
      throw ApiException(
        code: 'STT_NOT_CONFIGURED',
        message: 'Speech-to-text credentials are not configured on the server.',
      );
    }

    final gnaniLang = gnaniLanguageCodes[languageCode] ?? 'indic-auto';
    final uri = Uri.parse('$baseUrl/stt/v3');
    final boundary = '----YugmoraStt${DateTime.now().microsecondsSinceEpoch}';

    final bodyBytes = _buildMultipartBody(
      boundary: boundary,
      audioBytes: audioBytes,
      filename: filename,
      mimeType: mimeType,
      model: model,
      languageCode: gnaniLang,
    );

    final client = HttpClient()..connectionTimeout = timeout;
    try {
      final request = await client.postUrl(uri).timeout(timeout);
      request.headers.set('X-API-Key-ID', apiKey);
      request.headers.set(
        HttpHeaders.contentTypeHeader,
        'multipart/form-data; boundary=$boundary',
      );
      request.contentLength = bodyBytes.length;
      request.add(bodyBytes);

      final response = await request.close().timeout(timeout);
      final responseBody = await utf8.decoder
          .bind(response)
          .join()
          .timeout(timeout);

      if (response.statusCode < 200 || response.statusCode >= 300) {
        session.log(
          'Gnani Prisma STT returned HTTP ${response.statusCode}.',
          level: LogLevel.warning,
        );
        throw ApiException(
          code: 'EXTERNAL_SERVICE_ERROR',
          message:
              'Speech-to-text service failed with status ${response.statusCode}.',
        );
      }

      final decoded = jsonDecode(responseBody);
      if (decoded is! Map<String, dynamic>) {
        throw ApiException(
          code: 'EXTERNAL_SERVICE_ERROR',
          message: 'Speech-to-text service returned an unexpected response.',
        );
      }

      final success = decoded['success'];
      if (success is bool && !success) {
        throw ApiException(
          code: 'EXTERNAL_SERVICE_ERROR',
          message: 'Speech-to-text service reported an unsuccessful result.',
        );
      }

      final transcript = decoded['transcript'];
      if (transcript is! String) {
        throw ApiException(
          code: 'EXTERNAL_SERVICE_ERROR',
          message: 'Speech-to-text response did not contain a transcript.',
        );
      }

      final detectedLang = decoded['detected_language_code'];
      final requestId = decoded['request_id'];

      return SttResult(
        transcript: transcript,
        detectedLanguageCode: detectedLang is String ? detectedLang : null,
        requestId: requestId is String ? requestId : null,
      );
    } on ApiException {
      rethrow;
    } on Exception catch (e) {
      session.log(
        'Gnani Prisma STT request failed: ${e.runtimeType}.',
        level: LogLevel.error,
      );
      throw ApiException(
        code: 'EXTERNAL_SERVICE_ERROR',
        message: 'Speech-to-text service is currently unavailable.',
      );
    } finally {
      client.close(force: true);
    }
  }

  Uint8List _buildMultipartBody({
    required String boundary,
    required Uint8List audioBytes,
    required String filename,
    required String mimeType,
    required String model,
    required String languageCode,
  }) {
    final builder = BytesBuilder(copy: false);
    final safeFilename = filename.replaceAll('"', '_');

    void addField(String name, String value) {
      builder.add(
        utf8.encode(
          '--$boundary\r\n'
          'Content-Disposition: form-data; name="$name"\r\n\r\n'
          '$value\r\n',
        ),
      );
    }

    addField('model', model);
    addField('language_code', languageCode);

    builder.add(
      utf8.encode(
        '--$boundary\r\n'
        'Content-Disposition: form-data; name="audio_file"; filename="$safeFilename"\r\n'
        'Content-Type: $mimeType\r\n\r\n',
      ),
    );
    builder.add(audioBytes);
    builder.add(utf8.encode('\r\n--$boundary--\r\n'));

    return builder.toBytes();
  }
}
