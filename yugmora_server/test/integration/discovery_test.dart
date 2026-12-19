import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:test/test.dart';
import 'package:yugmora_server/src/discovery/discovery_endpoint.dart';
import 'package:yugmora_server/src/discovery/google_places_provider.dart';
import 'package:yugmora_server/src/discovery/wikimedia_provider.dart';
import 'package:yugmora_server/src/generated/protocol.dart';

import 'test_tools/serverpod_test_tools.dart';

class _FakeGooglePlacesProvider implements GooglePlacesProvider {
  _FakeGooglePlacesProvider({
    this.nearbyResults = const [],
    this.textResults = const [],
    this.detailsResult,
    this.error,
  });

  final List<GooglePlaceRecord> nearbyResults;
  final List<GooglePlaceRecord> textResults;
  final GooglePlaceRecord? detailsResult;
  final Exception? error;

  @override
  Future<List<GooglePlaceRecord>> searchNearby({
    required Session session,
    required double latitude,
    required double longitude,
    required double radiusMeters,
    List<String>? includedTypes,
    required int maxResultCount,
  }) async {
    if (error != null) throw error!;
    return nearbyResults;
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
    if (error != null) throw error!;
    return textResults;
  }

  @override
  Future<GooglePlaceRecord> getPlaceDetails({
    required Session session,
    required String googlePlaceId,
  }) async {
    if (error != null) throw error!;
    return detailsResult!;
  }
}

class _FakeWikimediaProvider implements WikimediaProvider {
  _FakeWikimediaProvider({
    this.searchHits = const [],
    this.summary,
    this.error,
  });

  final List<WikimediaSearchHit> searchHits;
  final WikimediaArticleSummary? summary;
  final Exception? error;

  @override
  Future<List<WikimediaSearchHit>> searchArticles({
    required Session session,
    required String query,
    required String languageCode,
    required int limit,
  }) async {
    if (error != null) throw error!;
    return searchHits;
  }

  @override
  Future<WikimediaArticleSummary> getArticleSummary({
    required Session session,
    required String title,
    required String languageCode,
  }) async {
    if (error != null) throw error!;
    return summary!;
  }
}

void main() {
  tearDown(() {
    DiscoveryEndpoint.googlePlacesProviderOverride = null;
    DiscoveryEndpoint.wikimediaProviderOverride = null;
  });

  test('HttpWikimediaProvider defines meaningful Jagathi User-Agent', () {
    const provider = HttpWikimediaProvider();
    expect(provider.userAgent, contains('Jagathi'));
    expect(provider.userAgent, isNot(contains('Mozilla')));
  });

  withServerpod('Given Phase 4B Discovery endpoint', (
    sessionBuilder,
    endpoints,
  ) {
    Future<AuthUser> createAuthUser({AppRole? role}) async {
      final dbSession = sessionBuilder.build();
      final user = await AuthUser.db.insertRow(
        dbSession,
        AuthUser(scopeNames: {}),
      );
      if (role != null) {
        await UserRole.db.insertRow(
          dbSession,
          UserRole(
            userId: user.id!,
            role: role,
            createdAt: DateTime.now().toUtc(),
          ),
        );
      }
      return user;
    }

    TestSessionBuilder authSessionFor(UuidValue authUserId) {
      return sessionBuilder.copyWith(
        authentication: AuthenticationOverride.authenticationInfo(
          authUserId.uuid,
          {},
        ),
      );
    }

    test('rejects unauthenticated access to discovery endpoints', () async {
      await expectLater(
        () => endpoints.discovery.searchNearbyGooglePlaces(
          sessionBuilder,
          17.44,
          78.35,
          radiusMeters: 1000,
          maxResultCount: 10,
        ),
        throwsA(isA<ServerpodUnauthenticatedException>()),
      );
      await expectLater(
        () => endpoints.discovery.searchWikimediaArticles(
          sessionBuilder,
          'Charminar',
          languageCode: 'en',
          limit: 5,
        ),
        throwsA(isA<ServerpodUnauthenticatedException>()),
      );
    });

    test('validates nearby, text search, and place details inputs', () async {
      final user = await createAuthUser();
      final userSession = authSessionFor(user.id!);

      // Invalid latitude
      await expectLater(
        () => endpoints.discovery.searchNearbyGooglePlaces(
          userSession,
          95.0,
          78.35,
          radiusMeters: 1000,
          maxResultCount: 10,
        ),
        throwsA(
          isA<ApiException>().having((e) => e.code, 'code', 'INVALID_INPUT'),
        ),
      );
      // Invalid radius (> 50000m)
      await expectLater(
        () => endpoints.discovery.searchNearbyGooglePlaces(
          userSession,
          17.44,
          78.35,
          radiusMeters: 60000,
          maxResultCount: 10,
        ),
        throwsA(
          isA<ApiException>().having((e) => e.code, 'code', 'INVALID_INPUT'),
        ),
      );
      // Empty text query
      await expectLater(
        () => endpoints.discovery.searchGooglePlacesByText(
          userSession,
          '   ',
          maxResultCount: 10,
        ),
        throwsA(
          isA<ApiException>().having((e) => e.code, 'code', 'INVALID_INPUT'),
        ),
      );
      // Partial locationBias
      await expectLater(
        () => endpoints.discovery.searchGooglePlacesByText(
          userSession,
          'Market',
          latitude: 17.44,
          maxResultCount: 10,
        ),
        throwsA(
          isA<ApiException>().having((e) => e.code, 'code', 'INVALID_INPUT'),
        ),
      );
      // Invalid googlePlaceId (path traversal attempt)
      await expectLater(
        () => endpoints.discovery.getGooglePlaceDetails(
          userSession,
          '../bad/id',
        ),
        throwsA(
          isA<ApiException>().having((e) => e.code, 'code', 'INVALID_INPUT'),
        ),
      );
    });

    test(
      'handles missing Google Places API key cleanly without leaking secrets',
      () async {
        final user = await createAuthUser();
        final userSession = authSessionFor(user.id!);

        // Clear any password override for googlePlacesApiKey on this session.
        final session = userSession.build();
        session.passwords.remove('googlePlacesApiKey');

        const httpProvider = HttpGooglePlacesProvider();
        await expectLater(
          () => httpProvider.searchNearby(
            session: session,
            latitude: 17.44,
            longitude: 78.35,
            radiusMeters: 1000,
            maxResultCount: 5,
          ),
          throwsA(
            isA<ApiException>().having(
              (e) => e.code,
              'code',
              'DISCOVERY_NOT_CONFIGURED',
            ),
          ),
        );
      },
    );

    test(
      'Google Places discovery enriches existing Jagathi associations without creating Place rows',
      () async {
        final user = await createAuthUser();
        final mod = await createAuthUser(role: AppRole.moderator);
        final userSession = authSessionFor(user.id!);
        final modSession = authSessionFor(mod.id!);
        final dbSession = sessionBuilder.build();
        final now = DateTime.now().toUtc();

        final jagathiPlace1 = await Place.db.insertRow(
          dbSession,
          Place(
            name: 'Jagathi Tea Corner',
            description: 'Community spot',
            latitude: 17.44,
            longitude: 78.35,
            address: 'Lane 1',
            category: 'food',
            createdAt: now,
            updatedAt: now,
          ),
        );
        final jagathiPlace2 = await Place.db.insertRow(
          dbSession,
          Place(
            name: 'Another Place',
            description: 'Second spot',
            latitude: 17.45,
            longitude: 78.36,
            address: 'Lane 2',
            category: 'market',
            createdAt: now,
            updatedAt: now,
          ),
        );

        // Non-moderator cannot associate.
        await expectLater(
          () => endpoints.discovery.associateGooglePlaceWithJagathi(
            userSession,
            jagathiPlace1.id!,
            'ChIJ_TEST_1',
          ),
          throwsA(
            isA<ApiException>().having((e) => e.code, 'code', 'FORBIDDEN'),
          ),
        );

        // Moderator associates ChIJ_TEST_1 with jagathiPlace1.
        final associated = await endpoints.discovery
            .associateGooglePlaceWithJagathi(
              modSession,
              jagathiPlace1.id!,
              'ChIJ_TEST_1',
            );
        expect(associated.externalGooglePlaceId, 'ChIJ_TEST_1');

        // Duplicate association to jagathiPlace2 fails with CONFLICT.
        await expectLater(
          () => endpoints.discovery.associateGooglePlaceWithJagathi(
            modSession,
            jagathiPlace2.id!,
            'ChIJ_TEST_1',
          ),
          throwsA(
            isA<ApiException>().having((e) => e.code, 'code', 'CONFLICT'),
          ),
        );

        DiscoveryEndpoint.googlePlacesProviderOverride =
            _FakeGooglePlacesProvider(
              nearbyResults: const [
                GooglePlaceRecord(
                  googlePlaceId: 'ChIJ_TEST_1',
                  displayName: 'Google Tea Corner',
                  formattedAddress: '123 Road',
                  latitude: 17.44,
                  longitude: 78.35,
                  primaryType: 'cafe',
                  types: ['cafe', 'food'],
                ),
                GooglePlaceRecord(
                  googlePlaceId: 'ChIJ_UNLINKED_2',
                  displayName: 'External Park',
                  formattedAddress: '456 Park Ave',
                  latitude: 17.442,
                  longitude: 78.352,
                  primaryType: 'park',
                  types: ['park'],
                ),
              ],
              textResults: const [
                GooglePlaceRecord(
                  googlePlaceId: 'ChIJ_TEST_1',
                  displayName: 'Google Tea Corner',
                  formattedAddress: '123 Road',
                  latitude: 17.44,
                  longitude: 78.35,
                  primaryType: 'cafe',
                  types: ['cafe'],
                ),
              ],
              detailsResult: const GooglePlaceRecord(
                googlePlaceId: 'ChIJ_UNLINKED_2',
                displayName: 'External Park',
                formattedAddress: '456 Park Ave',
                latitude: 17.442,
                longitude: 78.352,
                primaryType: 'park',
                types: ['park'],
                websiteUri: 'https://example.org/park',
              ),
            );

        final nearby = await endpoints.discovery.searchNearbyGooglePlaces(
          userSession,
          17.44,
          78.35,
          radiusMeters: 1500,
          maxResultCount: 10,
        );
        expect(nearby.length, 2);
        expect(nearby[0].isAssociatedWithJagathi, isTrue);
        expect(nearby[0].linkedJagathiPlace?.id, jagathiPlace1.id);
        expect(nearby[0].attributionText, contains('Google'));

        expect(nearby[1].isAssociatedWithJagathi, isFalse);
        expect(nearby[1].linkedJagathiPlace, isNull);

        final textMatches = await endpoints.discovery.searchGooglePlacesByText(
          userSession,
          'Tea Corner',
          maxResultCount: 5,
        );
        expect(textMatches.single.isAssociatedWithJagathi, isTrue);

        final details = await endpoints.discovery.getGooglePlaceDetails(
          userSession,
          'ChIJ_UNLINKED_2',
        );
        expect(details.websiteUri, 'https://example.org/park');
        expect(details.isAssociatedWithJagathi, isFalse);

        // Searching external places did NOT create any new Jagathi Place rows.
        expect(await Place.db.count(dbSession), 2);
      },
    );

    test(
      'handles Google provider rate limits and errors gracefully',
      () async {
        final user = await createAuthUser();
        final userSession = authSessionFor(user.id!);

        DiscoveryEndpoint.googlePlacesProviderOverride =
            _FakeGooglePlacesProvider(
              error: ApiException(
                code: 'RATE_LIMITED',
                message: 'Google Places quota or rate limit exceeded.',
              ),
            );

        await expectLater(
          () => endpoints.discovery.searchGooglePlacesByText(
            userSession,
            'Bazaar',
            maxResultCount: 5,
          ),
          throwsA(
            isA<ApiException>().having((e) => e.code, 'code', 'RATE_LIMITED'),
          ),
        );
      },
    );

    test(
      'Wikimedia search & summary validate languages, preserve attribution, and handle rate limits',
      () async {
        final user = await createAuthUser();
        final userSession = authSessionFor(user.id!);

        // Unsupported language rejected (never silently falls back to English).
        await expectLater(
          () => endpoints.discovery.getWikimediaArticleSummary(
            userSession,
            'Hyderabad',
            languageCode: 'fr',
          ),
          throwsA(
            isA<ApiException>().having((e) => e.code, 'code', 'INVALID_INPUT'),
          ),
        );

        DiscoveryEndpoint.wikimediaProviderOverride = _FakeWikimediaProvider(
          searchHits: [
            WikimediaSearchHit(
              title: 'చార్మినార్',
              pageKey: 'చార్మినార్',
              languageCode: 'te',
              description: 'హైదరాబాదులోని చారిత్రాత్మక కట్టడం',
              sourceUrl: 'https://te.wikipedia.org/wiki/Charminar',
            ),
          ],
          summary: WikimediaArticleSummary(
            title: 'చార్మినార్',
            languageCode: 'te',
            description: 'హైదరాబాదులోని చారిత్రాత్మక కట్టడం',
            extract: 'చార్మినార్ హైదరాబాద్ నగరంలో ఉన్న ప్రసిద్ధ కట్టడం.',
            sourceUrl: 'https://te.wikipedia.org/wiki/Charminar',
            thumbnailUrl: 'https://upload.wikimedia.org/example.jpg',
            attribution: 'Wikipedia / Wikimedia Foundation',
            licenseName: 'CC BY-SA 4.0',
            licenseUrl: 'https://creativecommons.org/licenses/by-sa/4.0/',
            isExternalReferenceOnly: true,
          ),
        );

        final hits = await endpoints.discovery.searchWikimediaArticles(
          userSession,
          'Charminar',
          languageCode: 'te',
          limit: 5,
        );
        expect(hits.single.languageCode, 'te');
        expect(hits.single.sourceUrl, contains('te.wikipedia.org'));

        final summary = await endpoints.discovery.getWikimediaArticleSummary(
          userSession,
          'చార్మినార్',
          languageCode: 'te',
        );
        expect(summary.languageCode, 'te');
        expect(summary.licenseName, 'CC BY-SA 4.0');
        expect(summary.attribution, contains('Wikimedia'));
        expect(summary.isExternalReferenceOnly, isTrue);

        // Rate limit propagation
        DiscoveryEndpoint.wikimediaProviderOverride = _FakeWikimediaProvider(
          error: ApiException(
            code: 'RATE_LIMITED',
            message: 'Wikimedia rate limit exceeded. Retry after 30s.',
          ),
        );
        await expectLater(
          () => endpoints.discovery.getWikimediaArticleSummary(
            userSession,
            'Charminar',
            languageCode: 'en',
          ),
          throwsA(
            isA<ApiException>().having((e) => e.code, 'code', 'RATE_LIMITED'),
          ),
        );
      },
    );
  });
}
