import 'dart:math' as math;

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Endpoints for discovering and inspecting places in Yugmora.
class PlaceEndpoint extends Endpoint {
  static const int _minLimit = 1;
  static const int _maxLimit = 100;
  static const double _maxRadiusKm = 500.0;
  static const double _earthRadiusKm = 6371.0;

  /// Discovers places with pagination, optional text search, and optional
  /// geographic radius filtering.
  ///
  /// When any of [latitude], [longitude], or [radiusKm] is supplied, all three
  /// must be provided together.
  Future<PlacePage> discoverPlaces(
    Session session, {
    int limit = 20,
    int offset = 0,
    String? search,
    double? latitude,
    double? longitude,
    double? radiusKm,
  }) async {
    _validatePagination(limit: limit, offset: offset);
    final hasGeoFilter = _validateGeoFilter(
      latitude: latitude,
      longitude: longitude,
      radiusKm: radiusKm,
    );

    final trimmedSearch = search?.trim();
    final hasSearch = trimmedSearch != null && trimmedSearch.isNotEmpty;

    Expression? whereClause;

    if (hasSearch) {
      final pattern = '%$trimmedSearch%';
      final searchExpr =
          Place.t.name.ilike(pattern) |
          Place.t.description.ilike(pattern) |
          Place.t.address.ilike(pattern) |
          Place.t.category.ilike(pattern);
      whereClause = searchExpr;
    }

    if (hasGeoFilter) {
      final lat = latitude!;
      final lon = longitude!;
      final radius = radiusKm!;

      final latDelta = radius / 111.0;
      final cosLat = math.cos(lat * math.pi / 180.0).abs();
      final lonDelta = radius / (111.0 * math.max(cosLat, 0.01));

      final minLat = math.max(-90.0, lat - latDelta);
      final maxLat = math.min(90.0, lat + latDelta);
      final minLon = math.max(-180.0, lon - lonDelta);
      final maxLon = math.min(180.0, lon + lonDelta);

      final geoExpr =
          (Place.t.latitude >= minLat) &
          (Place.t.latitude <= maxLat) &
          (Place.t.longitude >= minLon) &
          (Place.t.longitude <= maxLon);

      whereClause = whereClause == null ? geoExpr : (whereClause & geoExpr);

      // Apply exact Haversine refinement inside the SQL bounding box so
      // pagination and totalCount remain accurate.
      final candidates = await Place.db.find(
        session,
        where: (_) => whereClause!,
        orderBy: (t) => t.id,
      );

      final matching = candidates
          .where(
            (p) => _haversineKm(lat, lon, p.latitude, p.longitude) <= radius,
          )
          .toList(growable: false);

      final totalCount = matching.length;
      final items = matching.skip(offset).take(limit).toList(growable: false);

      return PlacePage(
        items: items,
        totalCount: totalCount,
        limit: limit,
        offset: offset,
      );
    }

    final totalCount = await Place.db.count(
      session,
      where: whereClause == null ? null : (_) => whereClause!,
    );

    final items = await Place.db.find(
      session,
      where: whereClause == null ? null : (_) => whereClause!,
      orderBy: (t) => t.id,
      limit: limit,
      offset: offset,
    );

    return PlacePage(
      items: items,
      totalCount: totalCount,
      limit: limit,
      offset: offset,
    );
  }

  /// Retrieves a single place by its [placeId].
  ///
  /// Throws [ApiException] with `INVALID_INPUT` for non-positive IDs and
  /// `NOT_FOUND` when no matching place exists.
  Future<Place> getPlaceDetails(Session session, int placeId) async {
    if (placeId <= 0) {
      throw ApiException(
        code: 'INVALID_INPUT',
        message: 'placeId must be a positive integer.',
      );
    }

    final place = await Place.db.findById(session, placeId);
    if (place == null) {
      throw ApiException(
        code: 'NOT_FOUND',
        message: 'Place with id $placeId was not found.',
      );
    }

    return place;
  }

  void _validatePagination({required int limit, required int offset}) {
    if (limit < _minLimit || limit > _maxLimit) {
      throw ApiException(
        code: 'INVALID_INPUT',
        message: 'limit must be between $_minLimit and $_maxLimit.',
      );
    }
    if (offset < 0) {
      throw ApiException(
        code: 'INVALID_INPUT',
        message: 'offset must be zero or greater.',
      );
    }
  }

  bool _validateGeoFilter({
    required double? latitude,
    required double? longitude,
    required double? radiusKm,
  }) {
    final supplied = [latitude, longitude, radiusKm].whereType<double>().length;
    if (supplied == 0) {
      return false;
    }
    if (supplied != 3) {
      throw ApiException(
        code: 'INVALID_INPUT',
        message:
            'latitude, longitude, and radiusKm must all be provided together.',
      );
    }
    if (latitude! < -90.0 || latitude > 90.0 || latitude.isNaN) {
      throw ApiException(
        code: 'INVALID_INPUT',
        message: 'latitude must be between -90 and 90.',
      );
    }
    if (longitude! < -180.0 || longitude > 180.0 || longitude.isNaN) {
      throw ApiException(
        code: 'INVALID_INPUT',
        message: 'longitude must be between -180 and 180.',
      );
    }
    if (radiusKm! <= 0 || radiusKm > _maxRadiusKm || radiusKm.isNaN) {
      throw ApiException(
        code: 'INVALID_INPUT',
        message: 'radiusKm must be greater than 0 and at most $_maxRadiusKm.',
      );
    }
    return true;
  }

  double _haversineKm(double lat1, double lon1, double lat2, double lon2) {
    final dLat = (lat2 - lat1) * math.pi / 180.0;
    final dLon = (lon2 - lon1) * math.pi / 180.0;
    final rLat1 = lat1 * math.pi / 180.0;
    final rLat2 = lat2 * math.pi / 180.0;

    final a =
        math.sin(dLat / 2) * math.sin(dLat / 2) +
        math.cos(rLat1) *
            math.cos(rLat2) *
            math.sin(dLon / 2) *
            math.sin(dLon / 2);
    final c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
    return _earthRadiusKm * c;
  }
}
