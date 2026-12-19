import 'package:test/test.dart';
import 'package:yugmora_server/src/generated/protocol.dart';
import 'package:yugmora_server/src/seed/demo_seed.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given Place and Story endpoints', (sessionBuilder, endpoints) {
    Future<Place> insertPlace(
      String name, {
      String description = 'Test description',
      double latitude = 17.44,
      double longitude = 78.35,
      String address = 'Test Address',
      String category = 'landmark',
    }) {
      final now = DateTime.now().toUtc();
      return Place.db.insertRow(
        sessionBuilder.build(),
        Place(
          name: name,
          description: description,
          latitude: latitude,
          longitude: longitude,
          address: address,
          category: category,
          createdAt: now,
          updatedAt: now,
        ),
      );
    }

    Future<Story> insertStory(
      int placeId,
      String title, {
      String content = 'Test content',
      StoryCategory category = StoryCategory.community_story,
      String language = 'en',
      CredibilityLabel credibilityLabel = CredibilityLabel.pending_review,
    }) {
      final now = DateTime.now().toUtc();
      return Story.db.insertRow(
        sessionBuilder.build(),
        Story(
          placeId: placeId,
          title: title,
          content: content,
          category: category,
          language: language,
          credibilityLabel: credibilityLabel,
          createdAt: now,
          updatedAt: now,
        ),
      );
    }

    test('discoverPlaces returns empty page when no places match', () async {
      final page = await endpoints.place.discoverPlaces(
        sessionBuilder,
        limit: 20,
        offset: 0,
        search: 'nonexistent-place-xyz',
      );
      expect(page.items, isEmpty);
      expect(page.totalCount, 0);
    });

    test('discoverPlaces supports pagination and text search', () async {
      await insertPlace('Alpha Tea Stall', category: 'food');
      await insertPlace('Beta Market', category: 'market');
      await insertPlace('Gamma Tea Corner', category: 'food');

      final firstPage = await endpoints.place.discoverPlaces(
        sessionBuilder,
        limit: 2,
        offset: 0,
      );
      expect(firstPage.totalCount, 3);
      expect(firstPage.items.length, 2);

      final secondPage = await endpoints.place.discoverPlaces(
        sessionBuilder,
        limit: 2,
        offset: 2,
      );
      expect(secondPage.totalCount, 3);
      expect(secondPage.items.length, 1);

      final searchPage = await endpoints.place.discoverPlaces(
        sessionBuilder,
        limit: 20,
        offset: 0,
        search: 'tea',
      );
      expect(searchPage.totalCount, 2);
      expect(
        searchPage.items.map((p) => p.name),
        containsAll(['Alpha Tea Stall', 'Gamma Tea Corner']),
      );
    });

    test('discoverPlaces filters by geographic radius', () async {
      await insertPlace('Near Spot', latitude: 17.4400, longitude: 78.3489);
      await insertPlace('Far Spot', latitude: 28.6139, longitude: 77.2090);

      final page = await endpoints.place.discoverPlaces(
        sessionBuilder,
        limit: 20,
        offset: 0,
        latitude: 17.4410,
        longitude: 78.3490,
        radiusKm: 5,
      );
      expect(page.totalCount, 1);
      expect(page.items.single.name, 'Near Spot');
    });

    test(
      'discoverPlaces rejects invalid pagination and partial geo args',
      () async {
        await expectLater(
          () => endpoints.place.discoverPlaces(
            sessionBuilder,
            limit: 0,
            offset: 0,
          ),
          throwsA(
            isA<ApiException>().having((e) => e.code, 'code', 'INVALID_INPUT'),
          ),
        );
        await expectLater(
          () => endpoints.place.discoverPlaces(
            sessionBuilder,
            limit: 20,
            offset: -1,
          ),
          throwsA(
            isA<ApiException>().having((e) => e.code, 'code', 'INVALID_INPUT'),
          ),
        );
        await expectLater(
          () => endpoints.place.discoverPlaces(
            sessionBuilder,
            limit: 20,
            offset: 0,
            latitude: 17.44,
          ),
          throwsA(
            isA<ApiException>().having((e) => e.code, 'code', 'INVALID_INPUT'),
          ),
        );
      },
    );

    test('getPlaceDetails returns place and handles invalid IDs', () async {
      final created = await insertPlace('Clock Tower');
      final fetched = await endpoints.place.getPlaceDetails(
        sessionBuilder,
        created.id!,
      );
      expect(fetched.id, created.id);
      expect(fetched.name, 'Clock Tower');

      await expectLater(
        () => endpoints.place.getPlaceDetails(sessionBuilder, 0),
        throwsA(
          isA<ApiException>().having((e) => e.code, 'code', 'INVALID_INPUT'),
        ),
      );
      await expectLater(
        () => endpoints.place.getPlaceDetails(sessionBuilder, 999999),
        throwsA(
          isA<ApiException>().having((e) => e.code, 'code', 'NOT_FOUND'),
        ),
      );
    });

    test(
      'getStoriesForPlace handles relationship, pagination, category filter, and empty results',
      () async {
        final placeA = await insertPlace('Place A');
        final placeB = await insertPlace('Place B');

        await insertStory(
          placeA.id!,
          'A History',
          category: StoryCategory.history,
          credibilityLabel: CredibilityLabel.pending_review,
        );
        await insertStory(
          placeA.id!,
          'A Memory',
          category: StoryCategory.personal_memory,
          credibilityLabel: CredibilityLabel.personal_memory,
        );
        await insertStory(
          placeA.id!,
          'A Legend',
          category: StoryCategory.local_legend,
          credibilityLabel: CredibilityLabel.local_legend,
        );

        final emptyPage = await endpoints.story.getStoriesForPlace(
          sessionBuilder,
          placeB.id!,
          limit: 20,
          offset: 0,
        );
        expect(emptyPage.items, isEmpty);
        expect(emptyPage.totalCount, 0);

        final firstPage = await endpoints.story.getStoriesForPlace(
          sessionBuilder,
          placeA.id!,
          limit: 2,
          offset: 0,
        );
        expect(firstPage.totalCount, 3);
        expect(firstPage.items.length, 2);

        final filtered = await endpoints.story.getStoriesForPlace(
          sessionBuilder,
          placeA.id!,
          limit: 20,
          offset: 0,
          category: StoryCategory.local_legend,
        );
        expect(filtered.totalCount, 1);
        expect(filtered.items.single.title, 'A Legend');
        expect(
          filtered.items.single.credibilityLabel,
          CredibilityLabel.local_legend,
        );
      },
    );

    test('getStoryDetails returns story and handles invalid IDs', () async {
      final place = await insertPlace('Story Host');
      final created = await insertStory(
        place.id!,
        'Single Story',
        category: StoryCategory.living_culture,
      );

      final fetched = await endpoints.story.getStoryDetails(
        sessionBuilder,
        created.id!,
      );
      expect(fetched.id, created.id);
      expect(fetched.placeId, place.id);
      expect(fetched.category, StoryCategory.living_culture);

      await expectLater(
        () => endpoints.story.getStoryDetails(sessionBuilder, -5),
        throwsA(
          isA<ApiException>().having((e) => e.code, 'code', 'INVALID_INPUT'),
        ),
      );
      await expectLater(
        () => endpoints.story.getStoryDetails(sessionBuilder, 999999),
        throwsA(
          isA<ApiException>().having((e) => e.code, 'code', 'NOT_FOUND'),
        ),
      );
    });

    test('seedDemoData inserts 3 places and 6 stories idempotently', () async {
      final session = sessionBuilder.build();
      final firstRun = await seedDemoData(session);
      expect(firstRun.placesInserted, 3);
      expect(firstRun.storiesInserted, 6);

      final secondRun = await seedDemoData(session);
      expect(secondRun.placesInserted, 0);
      expect(secondRun.storiesInserted, 0);

      final places = await endpoints.place.discoverPlaces(
        sessionBuilder,
        limit: 20,
        offset: 0,
      );
      expect(places.totalCount, 3);
    });
  });
}
