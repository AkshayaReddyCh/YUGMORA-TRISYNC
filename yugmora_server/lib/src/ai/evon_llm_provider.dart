import 'dart:convert';
import 'dart:io';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Chat message passed to [EvonLlmProvider].
class LlmChatMessage {
  const LlmChatMessage({
    required this.role,
    required this.content,
  });

  final String role;
  final String content;

  Map<String, dynamic> toJson() => {
    'role': role,
    'content': content,
  };
}

/// Completion returned by [EvonLlmProvider].
class LlmCompletionResult {
  const LlmCompletionResult({
    required this.content,
    required this.model,
    this.completionId,
    this.totalTokens,
  });

  final String content;
  final String model;
  final String? completionId;
  final int? totalTokens;
}

/// Server-side abstraction for Gnani Evon LLM chat completions.
abstract class EvonLlmProvider {
  Future<LlmCompletionResult> completeChat({
    required Session session,
    required List<LlmChatMessage> messages,
    int maxTokens = 512,
    double temperature = 0.2,
    bool disableReasoning = true,
  });
}

/// Gnani AI Evon v3.5 Chat Completions adapter.
///
/// Uses `POST https://api.vachana.ai/v1/chat/completions` with
/// `Authorization: Bearer <gnaniApiKey>` and model ID `evon-v3.5`
/// (verified against the live API; `gnani-evon-3.5` returns 404).
///
/// Reads `session.passwords['gnaniApiKey']` (`shared.gnaniApiKey`). Never logs
/// credentials or story contents.
class GnaniEvonLlmProvider implements EvonLlmProvider {
  const GnaniEvonLlmProvider({
    this.baseUrl = 'https://api.vachana.ai/v1',
    this.model = 'evon-v3.5',
    this.timeout = const Duration(seconds: 45),
  });

  static const int maxInputCharacters = 24000;
  static const int maxAllowedOutputTokens = 1024;

  final String baseUrl;
  final String model;
  final Duration timeout;

  @override
  Future<LlmCompletionResult> completeChat({
    required Session session,
    required List<LlmChatMessage> messages,
    int maxTokens = 512,
    double temperature = 0.2,
    bool disableReasoning = true,
  }) async {
    final apiKey = session.passwords['gnaniApiKey']?.trim();
    if (apiKey == null || apiKey.isEmpty) {
      throw ApiException(
        code: 'AI_NOT_CONFIGURED',
        message: 'Gnani AI credentials are not configured on the server.',
      );
    }

    if (messages.isEmpty) {
      throw ApiException(
        code: 'INVALID_INPUT',
        message: 'At least one chat message is required.',
      );
    }

    var totalChars = 0;
    for (final m in messages) {
      totalChars += m.content.length;
    }
    if (totalChars > maxInputCharacters) {
      throw ApiException(
        code: 'INVALID_INPUT',
        message:
            'Prompt input exceeds maximum allowed length ($maxInputCharacters characters).',
      );
    }

    if (maxTokens <= 0 || maxTokens > maxAllowedOutputTokens) {
      throw ApiException(
        code: 'INVALID_INPUT',
        message: 'maxTokens must be between 1 and $maxAllowedOutputTokens.',
      );
    }
    if (temperature < 0.0 || temperature > 1.0 || temperature.isNaN) {
      throw ApiException(
        code: 'INVALID_INPUT',
        message: 'temperature must be between 0.0 and 1.0.',
      );
    }

    final uri = Uri.parse('$baseUrl/chat/completions');
    final payload = jsonEncode({
      'model': model,
      'messages': messages.map((m) => m.toJson()).toList(growable: false),
      'max_tokens': maxTokens,
      'temperature': temperature,
      'stream': false,
      if (disableReasoning) 'reasoning_effort': 'none',
    });

    final client = HttpClient()..connectionTimeout = timeout;
    try {
      final request = await client.postUrl(uri).timeout(timeout);
      request.headers.set(
        HttpHeaders.authorizationHeader,
        'Bearer $apiKey',
      );
      request.headers.set(
        HttpHeaders.contentTypeHeader,
        'application/json; charset=utf-8',
      );
      final encoded = utf8.encode(payload);
      request.contentLength = encoded.length;
      request.add(encoded);

      final response = await request.close().timeout(timeout);
      final responseBody = await utf8.decoder
          .bind(response)
          .join()
          .timeout(timeout);

      if (response.statusCode == 401 || response.statusCode == 403) {
        throw ApiException(
          code: 'EXTERNAL_AUTH_ERROR',
          message: 'Gnani Evon LLM authentication failed.',
        );
      }
      if (response.statusCode == 429) {
        throw ApiException(
          code: 'RATE_LIMITED',
          message: 'Gnani Evon LLM rate limit exceeded.',
        );
      }
      if (response.statusCode < 200 || response.statusCode >= 300) {
        session.log(
          'Gnani Evon LLM returned HTTP ${response.statusCode}.',
          level: LogLevel.warning,
        );
        throw ApiException(
          code: 'EXTERNAL_SERVICE_ERROR',
          message:
              'Gnani Evon LLM request failed with status ${response.statusCode}.',
        );
      }

      final decoded = jsonDecode(responseBody);
      if (decoded is! Map<String, dynamic>) {
        throw ApiException(
          code: 'EXTERNAL_SERVICE_ERROR',
          message: 'Gnani Evon LLM returned an unexpected response.',
        );
      }

      final choices = decoded['choices'];
      if (choices is! List || choices.isEmpty) {
        throw ApiException(
          code: 'EXTERNAL_SERVICE_ERROR',
          message: 'Gnani Evon LLM returned no completion choices.',
        );
      }

      final first = choices.first;
      if (first is! Map<String, dynamic>) {
        throw ApiException(
          code: 'EXTERNAL_SERVICE_ERROR',
          message: 'Gnani Evon LLM returned an invalid choice payload.',
        );
      }

      final message = first['message'];
      final content = message is Map<String, dynamic>
          ? message['content']
          : null;
      if (content is! String || content.trim().isEmpty) {
        throw ApiException(
          code: 'EXTERNAL_SERVICE_ERROR',
          message: 'Gnani Evon LLM returned empty output.',
        );
      }

      int? totalTokens;
      final usage = decoded['usage'];
      if (usage is Map<String, dynamic> && usage['total_tokens'] is int) {
        totalTokens = usage['total_tokens'] as int;
      }

      return LlmCompletionResult(
        content: content.trim(),
        model: (decoded['model'] as String?) ?? model,
        completionId: decoded['id'] as String?,
        totalTokens: totalTokens,
      );
    } on ApiException {
      rethrow;
    } on FormatException {
      throw ApiException(
        code: 'EXTERNAL_SERVICE_ERROR',
        message: 'Gnani Evon LLM returned malformed JSON.',
      );
    } on Exception catch (e) {
      session.log(
        'Gnani Evon LLM request failed: ${e.runtimeType}.',
        level: LogLevel.error,
      );
      throw ApiException(
        code: 'EXTERNAL_SERVICE_ERROR',
        message: 'Gnani Evon LLM service is currently unavailable.',
      );
    } finally {
      client.close(force: true);
    }
  }
}
