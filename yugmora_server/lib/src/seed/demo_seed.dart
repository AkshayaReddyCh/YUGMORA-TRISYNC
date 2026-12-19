import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Repeatable development seed data for the Place and Story vertical slice.
///
/// All records are explicitly labelled as fictional/demo content so that no
/// invented facts are mistaken for documented history. Running [seedDemoData]
/// multiple times does not create duplicate places or stories.
Future<({int placesInserted, int storiesInserted})> seedDemoData(
  Session session,
) async {
  final now = DateTime.now().toUtc();
  var placesInserted = 0;
  var storiesInserted = 0;

  for (final seedPlace in _demoPlaces) {
    var place = await Place.db.findFirstRow(
      session,
      where: (t) =>
          t.name.equals(seedPlace.name) & t.address.equals(seedPlace.address),
    );

    if (place == null) {
      place = await Place.db.insertRow(
        session,
        Place(
          name: seedPlace.name,
          description: seedPlace.description,
          latitude: seedPlace.latitude,
          longitude: seedPlace.longitude,
          address: seedPlace.address,
          category: seedPlace.category,
          createdAt: now,
          updatedAt: now,
        ),
      );
      placesInserted++;
    }

    final placeId = place.id!;

    for (final seedStory in seedPlace.stories) {
      final existingStory = await Story.db.findFirstRow(
        session,
        where: (t) =>
            t.placeId.equals(placeId) & t.title.equals(seedStory.title),
      );

      if (existingStory == null) {
        await Story.db.insertRow(
          session,
          Story(
            placeId: placeId,
            title: seedStory.title,
            content: seedStory.content,
            category: seedStory.category,
            language: seedStory.language,
            credibilityLabel: seedStory.credibilityLabel,
            createdAt: now,
            updatedAt: now,
          ),
        );
        storiesInserted++;
      }
    }
  }

  return (
    placesInserted: placesInserted,
    storiesInserted: storiesInserted,
  );
}

class _SeedPlace {
  const _SeedPlace({
    required this.name,
    required this.description,
    required this.latitude,
    required this.longitude,
    required this.address,
    required this.category,
    required this.stories,
  });

  final String name;
  final String description;
  final double latitude;
  final double longitude;
  final String address;
  final String category;
  final List<_SeedStory> stories;
}

class _SeedStory {
  const _SeedStory({
    required this.title,
    required this.content,
    required this.category,
    required this.language,
    required this.credibilityLabel,
  });

  final String title;
  final String content;
  final StoryCategory category;
  final String language;
  final CredibilityLabel credibilityLabel;
}

const List<_SeedPlace> _demoPlaces = [
  _SeedPlace(
    name: '[DEMO] Old Banyan Bus Stop',
    description:
        'Fictional demo location representing an everyday neighbourhood bus stop shaded by a wide banyan tree.',
    latitude: 17.4401,
    longitude: 78.3489,
    address: 'Demo Ward 4, Example Avenue (Fictional)',
    category: 'transit_landmark',
    stories: [
      _SeedStory(
        title: '[DEMO] The Morning Chai Line',
        content:
            'Fictional demo entry: Commuters gather beside the banyan roots every weekday morning for ginger tea and quick neighbourhood news.',
        category: StoryCategory.living_culture,
        language: 'en',
        credibilityLabel: CredibilityLabel.pending_review,
      ),
      _SeedStory(
        title: '[DEMO] Why the Banyan Never Fell',
        content:
            'Fictional demo legend: Neighbours joke that the road curved around this tree because every time workers brought an axe, the afternoon storm arrived.',
        category: StoryCategory.local_legend,
        language: 'en',
        credibilityLabel: CredibilityLabel.local_legend,
      ),
    ],
  ),
  _SeedPlace(
    name: '[DEMO] Copper Lane Market Square',
    description:
        'Fictional demo market square where flower sellers, tailors, and spice stalls share narrow lanes.',
    latitude: 17.4485,
    longitude: 78.3915,
    address: 'Demo Copper Lane, Market Quarter (Fictional)',
    category: 'market',
    stories: [
      _SeedStory(
        title: '[DEMO] Festival Lanterns of 1998',
        content:
            'Fictional demo personal memory: A resident recalls stringing paper lanterns above the stalls with cousins before the evening rain.',
        category: StoryCategory.personal_memory,
        language: 'en',
        credibilityLabel: CredibilityLabel.personal_memory,
      ),
      _SeedStory(
        title: '[DEMO] The Evening Flower Bell',
        content:
            'Fictional demo community story: Shopkeepers ring a small brass bell at dusk to signal fresh jasmine garlands arriving from the outskirts.',
        category: StoryCategory.community_story,
        language: 'en',
        credibilityLabel: CredibilityLabel.pending_review,
      ),
    ],
  ),
  _SeedPlace(
    name: '[DEMO] Riverside Stepwell Terrace',
    description:
        'Fictional demo terrace overlooking a quiet stepped tank, used for evening walks and sketching.',
    latitude: 17.3850,
    longitude: 78.4867,
    address: 'Demo Terrace Road, Old Quarter (Fictional)',
    category: 'heritage_site',
    stories: [
      _SeedStory(
        title: '[DEMO] Fictional Archive Note: Terrace Construction',
        content:
            'Fictional demo history placeholder — NOT a real historical fact. Demonstrates how a history entry stays pending_review until verified sources are linked.',
        category: StoryCategory.history,
        language: 'en',
        credibilityLabel: CredibilityLabel.pending_review,
      ),
      _SeedStory(
        title: '[DEMO] Echoes Below the Steps',
        content:
            'Fictional demo legend: Children say whispering from the third landing sends an echo back across the water after sunset.',
        category: StoryCategory.local_legend,
        language: 'en',
        credibilityLabel: CredibilityLabel.local_legend,
      ),
    ],
  ),
];
