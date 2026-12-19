import 'dart:convert';
import 'dart:io';

import 'package:serverpod/serverpod.dart';

import '../contributions/contribution_constants.dart';
import '../generated/protocol.dart';

/// Server-side abstraction for Wikimedia / Wikipedia REST APIs.
abstract class WikimediaProvider {
  Future<List<WikimediaSearchHit>> searchArticles({
    required Session session,
    required String query,
    required String languageCode,
    required int limit,
  });

  Future<WikimediaArticleSummary> getArticleSummary({
    required Session session,
    required String title,
    required String languageCode,
  });
}

/// Production HTTP adapter for Wikipedia REST APIs.
///
/// Sends a descriptive Jagathi `User-Agent` header on every request, respects
/// `429` / `Retry-After` responses, and never silently substitutes another
/// language's content when a requested wiki language has no match.
class HttpWikimediaProvider implements WikimediaProvider {
  const HttpWikimediaProvider({
    this.timeout = const Duration(seconds: 15),
    this.userAgent =
        'JagathiYugmora/1.0 (https://github.com/AkshayaReddyCh/YUGMORA-TRISYNC; contact: yugmora-dev)',
  });

  static const String _attribution = 'Wikipedia / Wikimedia Foundation';
  static const String _licenseName = 'CC BY-SA 4.0';
  static const String _licenseUrl =
      'https://creativecommons.org/licenses/by-sa/4.0/';

  final Duration timeout;
  final String userAgent;

  @override
  Future<List<WikimediaSearchHit>> searchArticles({
    required Session session,
    required String query,
    required String languageCode,
    required int limit,
  }) async {
    final lang = normalizeAndValidateLanguage(languageCode);
    final uri = Uri.https(
      '$lang.wikipedia.org',
      '/w/rest.php/v1/search/page',
      {
        'q': query,
        'limit': '$limit',
      },
    );

    final decoded = await _getJson(session: session, uri: uri);
    final pages = decoded['pages'];
    if (pages == null) return const [];
    if (pages is! List) {
      throw ApiException(
        code: 'EXTERNAL_SERVICE_ERROR',
        message: 'Wikimedia search returned an unexpected payload.',
      );
    }

    final hits = <WikimediaSearchHit>[];
    for (final item in pages) {
      if (item is! Map<String, dynamic>) continue;
      final title = item['title'];
      final key = item['key'];
      if (title is! String || key is! String) continue;

      final thumbnail = item['thumbnail'];
      String? thumbUrl;
      if (thumbnail is Map<String, dynamic> && thumbnail['url'] is String) {
        final rawThumb = thumbnail['url'] as String;
        thumbUrl = rawThumb.startsWith('//') ? 'https:$rawThumb' : rawThumb;
      }

      hits.add(
        WikimediaSearchHit(
          title: title,
          pageKey: key,
          languageCode: lang,
          description: item['description'] as String?,
          excerpt: item['excerpt'] as String?,
          sourceUrl:
              'https://$lang.wikipedia.org/wiki/${Uri.encodeComponent(key)}',
          thumbnailUrl: thumbUrl,
        ),
      );
    }
    return hits;
  }

  @override
  Future<WikimediaArticleSummary> getArticleSummary({
    required Session session,
    required String title,
    required String languageCode,
  }) async {
    final lang = normalizeAndValidateLanguage(languageCode);
    final normalizedTitle = title.trim().replaceAll(' ', '_');
    final encodedTitle = Uri.encodeComponent(normalizedTitle);
    final uri = Uri.https(
      '$lang.wikipedia.org',
      '/api/rest_v1/page/summary/$encodedTitle',
    );

    final decoded = await _getJson(session: session, uri: uri);
    final resolvedTitle = decoded['title'];
    final extract = decoded['extract'];
    if (resolvedTitle is! String || extract is! String) {
      throw ApiException(
        code: 'EXTERNAL_SERVICE_ERROR',
        message: 'Wikimedia summary response was incomplete.',
      );
    }

    String sourceUrl = 'https://$lang.wikipedia.org/wiki/$encodedTitle';
    final contentUrls = decoded['content_urls'];
    if (contentUrls is Map<String, dynamic>) {
      final desktop = contentUrls['desktop'];
      if (desktop is Map<String, dynamic> && desktop['page'] is String) {
        sourceUrl = desktop['page'] as String;
      }
    }

    String? thumbnailUrl;
    final thumbnail = decoded['thumbnail'];
    if (thumbnail is Map<String, dynamic> && thumbnail['source'] is String) {
      thumbnailUrl = thumbnail['source'] as String;
    }

    return WikimediaArticleSummary(
      title: resolvedTitle,
      languageCode: lang,
      description: decoded['description'] as String?,
      extract: extract,
      sourceUrl: sourceUrl,
      thumbnailUrl: thumbnailUrl,
      attribution: _attribution,
      licenseName: _licenseName,
      licenseUrl: _licenseUrl,
      isExternalReferenceOnly: true,
    );
  }

  Future<Map<String, dynamic>> _getJson({
    required Session session,
    required Uri uri,
  }) async {
    final client = HttpClient()..connectionTimeout = timeout;
    try {
      final request = await client.getUrl(uri).timeout(timeout);
      request.headers.set(HttpHeaders.userAgentHeader, userAgent);
      request.headers.set(HttpHeaders.acceptHeader, 'application/json');

      final response = await request.close().timeout(timeout);
      final responseBody = await utf8.decoder
          .bind(response)
          .join()
          .timeout(timeout);

      if (response.statusCode == 429) {
        final retryAfter = response.headers.value('retry-after');
        final suffix = retryAfter != null ? ' Retry after ${retryAfter}s.' : '';
        throw ApiException(
          code: 'RATE_LIMITED',
          message: 'Wikimedia rate limit exceeded.$suffix',
        );
      }
      if (response.statusCode == 404) {
        throw ApiException(
          code: 'NOT_FOUND',
          message: 'Requested Wikimedia article was not found.',
        );
      }
      if (response.statusCode < 200 || response.statusCode >= 300) {
        session.log(
          'Wikimedia API returned HTTP ${response.statusCode}.',
          level: LogLevel.warning,
        );
        throw ApiException(
          code: 'EXTERNAL_SERVICE_ERROR',
          message:
              'Wikimedia API request failed with status ${response.statusCode}.',
        );
      }

      final decoded = jsonDecode(responseBody);
      if (decoded is! Map<String, dynamic>) {
        throw ApiException(
          code: 'EXTERNAL_SERVICE_ERROR',
          message: 'Wikimedia API returned an unexpected response.',
        );
      }
      return decoded;
    } on ApiException {
      rethrow;
    } on FormatException {
      throw ApiException(
        code: 'EXTERNAL_SERVICE_ERROR',
        message: 'Wikimedia API returned malformed JSON.',
      );
    } on Exception catch (e) {
      session.log(
        'Wikimedia API request failed: ${e.runtimeType}.',
        level: LogLevel.error,
      );
      throw ApiException(
        code: 'EXTERNAL_SERVICE_ERROR',
        message: 'Wikimedia service is currently unavailable.',
      );
    } finally {
      client.close(force: true);
    }
  }
}
