import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'google_places_provider.dart';
import 'wikimedia_provider.dart';

/// Coordinates external Google Places and Wikimedia providers and enriches
/// Google results with existing Jagathi [Place] associations without ever
/// creating permanent [Place] records from search results.
class DiscoveryService {
  const DiscoveryService({
    required this.googlePlacesProvider,
    required this.wikimediaProvider,
  });

  static const String googleAttributionText = 'Powered by Google Places';

  final GooglePlacesProvider googlePlacesProvider;
  final WikimediaProvider wikimediaProvider;

  Future<List<ExternalGooglePlace>> searchNearby({
    required Session session,
    required double latitude,
    required double longitude,
    required double radiusMeters,
    List<String>? includedTypes,
    required int maxResultCount,
  }) async {
    final records = await googlePlacesProvider.searchNearby(
      session: session,
      latitude: latitude,
      longitude: longitude,
      radiusMeters: radiusMeters,
      includedTypes: includedTypes,
      maxResultCount: maxResultCount,
    );
    return _attachJagathiAssociations(session, records);
  }

  Future<List<ExternalGooglePlace>> searchText({
    required Session session,
    required String query,
    double? latitude,
    double? longitude,
    double? radiusMeters,
    required int maxResultCount,
  }) async {
    final records = await googlePlacesProvider.searchText(
      session: session,
      query: query,
      latitude: latitude,
      longitude: longitude,
      radiusMeters: radiusMeters,
      maxResultCount: maxResultCount,
    );
    return _attachJagathiAssociations(session, records);
  }

  Future<ExternalGooglePlace> getGooglePlaceDetails({
    required Session session,
    required String googlePlaceId,
  }) async {
    final record = await googlePlacesProvider.getPlaceDetails(
      session: session,
      googlePlaceId: googlePlaceId,
    );
    final enriched = await _attachJagathiAssociations(session, [record]);
    return enriched.single;
  }

  Future<List<WikimediaSearchHit>> searchWikimedia({
    required Session session,
    required String query,
    required String languageCode,
    required int limit,
  }) {
    return wikimediaProvider.searchArticles(
      session: session,
      query: query,
      languageCode: languageCode,
      limit: limit,
    );
  }

  Future<WikimediaArticleSummary> getWikimediaSummary({
    required Session session,
    required String title,
    required String languageCode,
  }) {
    return wikimediaProvider.getArticleSummary(
      session: session,
      title: title,
      languageCode: languageCode,
    );
  }

  Future<List<ExternalGooglePlace>> _attachJagathiAssociations(
    Session session,
    List<GooglePlaceRecord> records,
  ) async {
    if (records.isEmpty) {
      return const [];
    }

    final ids = records.map((r) => r.googlePlaceId).toSet();
    final linkedPlaces = await Place.db.find(
      session,
      where: (t) => t.externalGooglePlaceId.inSet(ids),
    );
    final placeByGoogleId = {
      for (final p in linkedPlaces)
        if (p.externalGooglePlaceId != null) p.externalGooglePlaceId!: p,
    };

    return records
        .map((r) {
          final linked = placeByGoogleId[r.googlePlaceId];
          return ExternalGooglePlace(
            googlePlaceId: r.googlePlaceId,
            displayName: r.displayName,
            formattedAddress: r.formattedAddress,
            latitude: r.latitude,
            longitude: r.longitude,
            primaryType: r.primaryType,
            types: r.types,
            websiteUri: r.websiteUri,
            attributionText: googleAttributionText,
            isAssociatedWithJagathi: linked != null,
            linkedJagathiPlace: linked,
          );
        })
        .toList(growable: false);
  }
}
