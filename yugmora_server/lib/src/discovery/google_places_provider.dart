import 'dart:convert';
import 'dart:io';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Raw place record returned by [GooglePlacesProvider] before Jagathi
/// association enrichment.
class GooglePlaceRecord {
  const GooglePlaceRecord({
    required this.googlePlaceId,
    required this.displayName,
    this.formattedAddress,
    required this.latitude,
    required this.longitude,
    this.primaryType,
    this.types = const [],
    this.websiteUri,
  });

  final String googlePlaceId;
  final String displayName;
  final String? formattedAddress;
  final double latitude;
  final double longitude;
  final String? primaryType;
  final List<String> types;
  final String? websiteUri;
}

/// Server-side provider abstraction for Google Places API (New).
abstract class GooglePlacesProvider {
  Future<List<GooglePlaceRecord>> searchNearby({
    required Session session,
    required double latitude,
    required double longitude,
    required double radiusMeters,
    List<String>? includedTypes,
    required int maxResultCount,
  });

  Future<List<GooglePlaceRecord>> searchText({
    required Session session,
    required String query,
    double? latitude,
    double? longitude,
    double? radiusMeters,
    required int maxResultCount,
  });

  Future<GooglePlaceRecord> getPlaceDetails({
    required Session session,
    required String googlePlaceId,
  });
}

/// Production HTTP adapter for Google Places API (New) (`places.googleapis.com/v1`).
///
/// Reads the API key exclusively from `session.passwords['googlePlacesApiKey']`
/// (`shared.googlePlacesApiKey` in `config/passwords.yaml` locally or
/// Serverpod Cloud secrets in production). Never logs or returns the key.
class HttpGooglePlacesProvider implements GooglePlacesProvider {
  const HttpGooglePlacesProvider({
    this.baseUrl = 'https://places.googleapis.com/v1',
    this.timeout = const Duration(seconds: 15),
  });

  static const String _searchFieldMask =
      'places.id,places.displayName,places.formattedAddress,places.location,places.types,places.primaryType';
  static const String _detailsFieldMask =
      'id,displayName,formattedAddress,location,types,primaryType,websiteUri';

  final String baseUrl;
  final Duration timeout;

  @override
  Future<List<GooglePlaceRecord>> searchNearby({
    required Session session,
    required double latitude,
    required double longitude,
    required double radiusMeters,
    List<String>? includedTypes,
    required int maxResultCount,
  }) async {
    final body = <String, dynamic>{
      'maxResultCount': maxResultCount,
      'locationRestriction': {
        'circle': {
          'center': {
            'latitude': latitude,
            'longitude': longitude,
          },
          'radius': radiusMeters,
        },
      },
      if (includedTypes != null && includedTypes.isNotEmpty)
        'includedTypes': includedTypes,
    };

    final decoded = await _sendJsonRequest(
      session: session,
      method: 'POST',
      uri: Uri.parse('$baseUrl/places:searchNearby'),
      fieldMask: _searchFieldMask,
      body: body,
    );

    return _parsePlaceList(decoded);
  }

  @override
  Future<List<GooglePlaceRecord>> searchText({
    required Session session,
    required String query,
    double? latitude,
    double? longitude,
    double? radiusMeters,
    required int maxResultCount,
  }) async {
    final body = <String, dynamic>{
      'textQuery': query,
      'maxResultCount': maxResultCount,
      if (latitude != null && longitude != null && radiusMeters != null)
        'locationBias': {
          'circle': {
            'center': {
              'latitude': latitude,
              'longitude': longitude,
            },
            'radius': radiusMeters,
          },
        },
    };

    final decoded = await _sendJsonRequest(
      session: session,
      method: 'POST',
      uri: Uri.parse('$baseUrl/places:searchText'),
      fieldMask: _searchFieldMask,
      body: body,
    );

    return _parsePlaceList(decoded);
  }

  @override
  Future<GooglePlaceRecord> getPlaceDetails({
    required Session session,
    required String googlePlaceId,
  }) async {
    final encodedId = Uri.encodeComponent(googlePlaceId);
    final decoded = await _sendJsonRequest(
      session: session,
      method: 'GET',
      uri: Uri.parse('$baseUrl/places/$encodedId'),
      fieldMask: _detailsFieldMask,
    );

    final record = _parsePlaceObject(decoded);
    if (record == null) {
      throw ApiException(
        code: 'EXTERNAL_SERVICE_ERROR',
        message: 'Google Places returned an incomplete place payload.',
      );
    }
    return record;
  }

  Future<Map<String, dynamic>> _sendJsonRequest({
    required Session session,
    required String method,
    required Uri uri,
    required String fieldMask,
    Map<String, dynamic>? body,
  }) async {
    final apiKey = session.passwords['googlePlacesApiKey']?.trim();
    if (apiKey == null || apiKey.isEmpty) {
      throw ApiException(
        code: 'DISCOVERY_NOT_CONFIGURED',
        message: 'Google Places API credentials are not configured.',
      );
    }

    final client = HttpClient()..connectionTimeout = timeout;
    try {
      final request =
          await (method == 'GET' ? client.getUrl(uri) : client.postUrl(uri))
              .timeout(timeout);
      request.headers.set('X-Goog-Api-Key', apiKey);
      request.headers.set('X-Goog-FieldMask', fieldMask);
      if (body != null) {
        request.headers.set(
          HttpHeaders.contentTypeHeader,
          'application/json; charset=utf-8',
        );
        request.add(utf8.encode(jsonEncode(body)));
      }

      final response = await request.close().timeout(timeout);
      final responseBody = await utf8.decoder
          .bind(response)
          .join()
          .timeout(timeout);

      if (response.statusCode == 429) {
        throw ApiException(
          code: 'RATE_LIMITED',
          message: 'Google Places quota or rate limit exceeded.',
        );
      }
      if (response.statusCode == 404) {
        throw ApiException(
          code: 'NOT_FOUND',
          message: 'Requested Google Place was not found.',
        );
      }
      if (response.statusCode < 200 || response.statusCode >= 300) {
        session.log(
          'Google Places API returned HTTP ${response.statusCode}.',
          level: LogLevel.warning,
        );
        throw ApiException(
          code: 'EXTERNAL_SERVICE_ERROR',
          message:
              'Google Places API request failed with status ${response.statusCode}.',
        );
      }

      final decoded = jsonDecode(responseBody);
      if (decoded is! Map<String, dynamic>) {
        throw ApiException(
          code: 'EXTERNAL_SERVICE_ERROR',
          message: 'Google Places API returned an unexpected response.',
        );
      }
      return decoded;
    } on ApiException {
      rethrow;
    } on FormatException {
      throw ApiException(
        code: 'EXTERNAL_SERVICE_ERROR',
        message: 'Google Places API returned malformed JSON.',
      );
    } on Exception catch (e) {
      session.log(
        'Google Places API request failed: ${e.runtimeType}.',
        level: LogLevel.error,
      );
      throw ApiException(
        code: 'EXTERNAL_SERVICE_ERROR',
        message: 'Google Places service is currently unavailable.',
      );
    } finally {
      client.close(force: true);
    }
  }

  List<GooglePlaceRecord> _parsePlaceList(Map<String, dynamic> decoded) {
    final rawPlaces = decoded['places'];
    if (rawPlaces == null) {
      return const [];
    }
    if (rawPlaces is! List) {
      throw ApiException(
        code: 'EXTERNAL_SERVICE_ERROR',
        message: 'Google Places API returned an unexpected places list.',
      );
    }
    final results = <GooglePlaceRecord>[];
    for (final item in rawPlaces) {
      if (item is Map<String, dynamic>) {
        final parsed = _parsePlaceObject(item);
        if (parsed != null) {
          results.add(parsed);
        }
      }
    }
    return results;
  }

  GooglePlaceRecord? _parsePlaceObject(Map<String, dynamic> raw) {
    final id = raw['id'];
    final location = raw['location'];
    if (id is! String || id.isEmpty || location is! Map<String, dynamic>) {
      return null;
    }
    final lat = location['latitude'];
    final lon = location['longitude'];
    if (lat is! num || lon is! num) {
      return null;
    }

    String displayName = id;
    final displayNameObj = raw['displayName'];
    if (displayNameObj is Map<String, dynamic> &&
        displayNameObj['text'] is String) {
      displayName = displayNameObj['text'] as String;
    }

    final rawTypes = raw['types'];
    final types = rawTypes is List
        ? rawTypes.whereType<String>().toList(growable: false)
        : const <String>[];

    return GooglePlaceRecord(
      googlePlaceId: id,
      displayName: displayName,
      formattedAddress: raw['formattedAddress'] as String?,
      latitude: lat.toDouble(),
      longitude: lon.toDouble(),
      primaryType: raw['primaryType'] as String?,
      types: types,
      websiteUri: raw['websiteUri'] as String?,
    );
  }
}
