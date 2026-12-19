import 'package:serverpod/serverpod.dart';

import '../contributions/contribution_constants.dart';
import '../generated/protocol.dart';
import '../users/role_service.dart';
import 'discovery_service.dart';
import 'google_places_provider.dart';
import 'wikimedia_provider.dart';

/// Authenticated endpoint for external Google Places API (New) and Wikimedia
/// reference discovery, plus explicit Jagathi Place association.
class DiscoveryEndpoint extends Endpoint {
  static const int _minResultCount = 1;
  static const int _maxGoogleResultCount = 20;
  static const int _maxWikiResultCount = 20;
  static const double _maxRadiusMeters = 50000.0;
  static const int _maxQueryLength = 200;

  static GooglePlacesProvider? googlePlacesProviderOverride;
  static WikimediaProvider? wikimediaProviderOverride;

  static const GooglePlacesProvider _defaultGooglePlacesProvider =
      HttpGooglePlacesProvider();
  static const WikimediaProvider _defaultWikimediaProvider =
      HttpWikimediaProvider();

  @override
  bool get requireLogin => true;

  DiscoveryService get _service => DiscoveryService(
    googlePlacesProvider:
        googlePlacesProviderOverride ?? _defaultGooglePlacesProvider,
    wikimediaProvider: wikimediaProviderOverride ?? _defaultWikimediaProvider,
  );

  /// Searches nearby external places via Google Places API (New).
  /// Never creates permanent Jagathi [Place] rows.
  Future<List<ExternalGooglePlace>> searchNearbyGooglePlaces(
    Session session,
    double latitude,
    double longitude, {
    double radiusMeters = 1000.0,
    List<String>? includedTypes,
    int maxResultCount = 10,
  }) async {
    requireAuthUserId(session);
    _validateCoordinates(latitude, longitude);
    _validateRadiusMeters(radiusMeters);
    _validateCount(maxResultCount, max: _maxGoogleResultCount);

    final sanitizedTypes = includedTypes
        ?.map((t) => t.trim())
        .where((t) => t.isNotEmpty)
        .toList(growable: false);

    return _service.searchNearby(
      session: session,
      latitude: latitude,
      longitude: longitude,
      radiusMeters: radiusMeters,
      includedTypes: sanitizedTypes,
      maxResultCount: maxResultCount,
    );
  }

  /// Searches external places by text query via Google Places API (New).
  /// Never creates permanent Jagathi [Place] rows.
  Future<List<ExternalGooglePlace>> searchGooglePlacesByText(
    Session session,
    String query, {
    double? latitude,
    double? longitude,
    double? radiusMeters,
    int maxResultCount = 10,
  }) async {
    requireAuthUserId(session);
    final trimmedQuery = _validateNonEmptyText(query, fieldName: 'query');
    _validateCount(maxResultCount, max: _maxGoogleResultCount);

    final hasBias = [
      latitude,
      longitude,
      radiusMeters,
    ].whereType<double>().length;
    if (hasBias != 0 && hasBias != 3) {
      throw ApiException(
        code: 'INVALID_INPUT',
        message:
            'latitude, longitude, and radiusMeters must all be provided together.',
      );
    }
    if (hasBias == 3) {
      _validateCoordinates(latitude!, longitude!);
      _validateRadiusMeters(radiusMeters!);
    }

    return _service.searchText(
      session: session,
      query: trimmedQuery,
      latitude: latitude,
      longitude: longitude,
      radiusMeters: radiusMeters,
      maxResultCount: maxResultCount,
    );
  }

  /// Retrieves details for a Google Place ID via Google Places API (New).
  Future<ExternalGooglePlace> getGooglePlaceDetails(
    Session session,
    String googlePlaceId,
  ) async {
    requireAuthUserId(session);
    final trimmedId = _validateGooglePlaceId(googlePlaceId);
    return _service.getGooglePlaceDetails(
      session: session,
      googlePlaceId: trimmedId,
    );
  }

  /// Searches Wikimedia articles in one of the five supported languages.
  Future<List<WikimediaSearchHit>> searchWikimediaArticles(
    Session session,
    String query, {
    String languageCode = 'en',
    int limit = 10,
  }) async {
    requireAuthUserId(session);
    final trimmedQuery = _validateNonEmptyText(query, fieldName: 'query');
    final lang = normalizeAndValidateLanguage(languageCode);
    _validateCount(limit, max: _maxWikiResultCount);

    return _service.searchWikimedia(
      session: session,
      query: trimmedQuery,
      languageCode: lang,
      limit: limit,
    );
  }

  /// Retrieves a Wikimedia article summary with source URL and license
  /// attribution metadata. External reference only.
  Future<WikimediaArticleSummary> getWikimediaArticleSummary(
    Session session,
    String title, {
    String languageCode = 'en',
  }) async {
    requireAuthUserId(session);
    final trimmedTitle = _validateNonEmptyText(title, fieldName: 'title');
    final lang = normalizeAndValidateLanguage(languageCode);

    return _service.getWikimediaSummary(
      session: session,
      title: trimmedTitle,
      languageCode: lang,
    );
  }

  /// Explicitly associates an existing Jagathi [Place] with a stable Google
  /// Place ID. Restricted to `moderator` and `admin` roles.
  Future<Place> associateGooglePlaceWithJagathi(
    Session session,
    int placeId,
    String googlePlaceId,
  ) async {
    final userId = requireAuthUserId(session);
    final isModerator = await userHasRole(session, userId, AppRole.moderator);
    final isAdmin = await userHasRole(session, userId, AppRole.admin);
    if (!isModerator && !isAdmin) {
      throw ApiException(
        code: 'FORBIDDEN',
        message: 'Moderator or administrator role is required.',
      );
    }

    if (placeId <= 0) {
      throw ApiException(
        code: 'INVALID_INPUT',
        message: 'placeId must be a positive integer.',
      );
    }
    final trimmedGoogleId = _validateGooglePlaceId(googlePlaceId);

    final place = await Place.db.findById(session, placeId);
    if (place == null) {
      throw ApiException(
        code: 'NOT_FOUND',
        message: 'Place with id $placeId was not found.',
      );
    }

    final existingAssociation = await Place.db.findFirstRow(
      session,
      where: (t) => t.externalGooglePlaceId.equals(trimmedGoogleId),
    );
    if (existingAssociation != null && existingAssociation.id != placeId) {
      throw ApiException(
        code: 'CONFLICT',
        message:
            'Google Place ID "$trimmedGoogleId" is already associated with Place ${existingAssociation.id}.',
      );
    }

    try {
      return await Place.db.updateRow(
        session,
        place.copyWith(
          externalGooglePlaceId: trimmedGoogleId,
          updatedAt: DateTime.now().toUtc(),
        ),
      );
    } on DatabaseUniqueViolationException {
      throw ApiException(
        code: 'CONFLICT',
        message:
            'Google Place ID "$trimmedGoogleId" is already associated with another Place.',
      );
    }
  }

  void _validateCoordinates(double latitude, double longitude) {
    if (latitude.isNaN || latitude < -90.0 || latitude > 90.0) {
      throw ApiException(
        code: 'INVALID_INPUT',
        message: 'latitude must be between -90 and 90.',
      );
    }
    if (longitude.isNaN || longitude < -180.0 || longitude > 180.0) {
      throw ApiException(
        code: 'INVALID_INPUT',
        message: 'longitude must be between -180 and 180.',
      );
    }
  }

  void _validateRadiusMeters(double radiusMeters) {
    if (radiusMeters.isNaN ||
        radiusMeters <= 0 ||
        radiusMeters > _maxRadiusMeters) {
      throw ApiException(
        code: 'INVALID_INPUT',
        message:
            'radiusMeters must be greater than 0 and at most $_maxRadiusMeters.',
      );
    }
  }

  void _validateCount(int count, {required int max}) {
    if (count < _minResultCount || count > max) {
      throw ApiException(
        code: 'INVALID_INPUT',
        message:
            'limit/maxResultCount must be between $_minResultCount and $max.',
      );
    }
  }

  String _validateNonEmptyText(String value, {required String fieldName}) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) {
      throw ApiException(
        code: 'INVALID_INPUT',
        message: '$fieldName must not be empty.',
      );
    }
    if (trimmed.length > _maxQueryLength) {
      throw ApiException(
        code: 'INVALID_INPUT',
        message: '$fieldName must be at most $_maxQueryLength characters.',
      );
    }
    return trimmed;
  }

  String _validateGooglePlaceId(String googlePlaceId) {
    final trimmed = googlePlaceId.trim();
    if (trimmed.isEmpty ||
        trimmed.length > 200 ||
        !RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(trimmed)) {
      throw ApiException(
        code: 'INVALID_INPUT',
        message: 'googlePlaceId contains invalid characters.',
      );
    }
    return trimmed;
  }
}
