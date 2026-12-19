// Match the Material library used by Jagathi and Serverpod's widgets.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yugmora/main.dart';
import 'package:yugmora_client/yugmora_client.dart';

void main() {
  testWidgets(
    'Opens a place, reads a story and its provenance, then goes back',
    (
      tester,
    ) async {
      await tester.binding.setSurfaceSize(const Size(390, 820));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      final api = _TestClient(
        (method, _) => switch (method) {
          'place.discoverPlaces' => _places([_place]),
          'place.getPlaceDetails' => _place,
          'story.getStoriesForPlace' => _stories([_story]),
          'story.getStoryDetailWithProvenance' => _detail([_source]),
          _ => throw StateError('Unexpected request: $method'),
        },
      );
      await _openApp(tester, api);

      await _tapText(tester, _place.name);
      expect(find.text(_place.description), findsOneWidget);
      await _tapText(tester, _story.title);
      expect(find.text(_story.content), findsOneWidget);
      expect(find.text('Category: History'), findsOneWidget);
      expect(find.text('Credibility: Documented history'), findsOneWidget);
      expect(find.text('Original language: Telugu'), findsOneWidget);

      await _tapText(tester, 'View provenance (1)');
      expect(find.text(_source.title), findsOneWidget);
      expect(find.text('Book'), findsOneWidget);
      expect(
        find.text('Author or publisher: ${_source.authorOrPublisher}'),
        findsOneWidget,
      );
      expect(find.text(_source.excerpt!), findsOneWidget);
      expect(find.text('License: ${_source.licenseNote}'), findsOneWidget);
      expect(find.text(_source.url!), findsOneWidget);

      expect(api.calls.map((call) => call.method), [
        'place.discoverPlaces',
        'place.getPlaceDetails',
        'story.getStoriesForPlace',
        'story.getStoryDetailWithProvenance',
      ]);
      expect(api.calls[1].arguments, {'placeId': _place.id});
      expect(api.calls[2].arguments, containsPair('placeId', _place.id));
      expect(api.calls[3].arguments, {'storyId': _story.id});

      await _back(tester);
      expect(find.text(_story.content), findsOneWidget);
      await _back(tester);
      expect(find.text(_place.description), findsOneWidget);
      await _back(tester);
      expect(find.text('Search places'), findsOneWidget);
      expect(api.calls, hasLength(4));
    },
  );

  testWidgets(
    'Missing place and failed story list can be retried independently',
    (
      tester,
    ) async {
      var placeRequests = 0;
      var storiesRequests = 0;
      final api = _TestClient(
        (method, _) => switch (method) {
          'place.discoverPlaces' => _places([_place]),
          'place.getPlaceDetails' =>
            ++placeRequests == 1
                ? throw ApiException(code: 'NOT_FOUND', message: 'Test error')
                : _place,
          'story.getStoriesForPlace' =>
            ++storiesRequests == 1
                ? throw Exception('Test timeout')
                : _stories([]),
          _ => throw StateError('Unexpected request: $method'),
        },
      );
      await _openApp(tester, api);

      await _tapText(tester, _place.name);
      expect(find.text('Place unavailable'), findsOneWidget);
      expect(storiesRequests, 0);
      await _tapText(tester, 'Retry');
      expect(find.text(_place.description), findsOneWidget);
      expect(find.text('Couldn’t load stories for this place'), findsOneWidget);
      await _tapText(tester, 'Retry');
      expect(find.text('No stories published yet'), findsOneWidget);
      expect(placeRequests, 2);
      expect(storiesRequests, 2);
    },
  );

  testWidgets('Story retries and distinguishes an empty provenance list', (
    tester,
  ) async {
    var requests = 0;
    final api = _TestClient(
      (method, _) => switch (method) {
        'place.discoverPlaces' => _places([_place]),
        'place.getPlaceDetails' => _place,
        'story.getStoriesForPlace' => _stories([_story]),
        'story.getStoryDetailWithProvenance' =>
          ++requests == 1
              ? throw Exception('Test connection failure')
              : _detail([]),
        _ => throw StateError('Unexpected request: $method'),
      },
    );
    await _openApp(tester, api);

    await _tapText(tester, _place.name);
    await _tapText(tester, _story.title);
    expect(find.text('Couldn’t load this story'), findsOneWidget);
    await _tapText(tester, 'Retry');
    await _tapText(tester, 'View provenance (0)');
    expect(find.text('No sources attached'), findsOneWidget);
    expect(find.text('Copy source link'), findsNothing);
  });

  testWidgets('Discover requests the next page and search resets the offset', (
    tester,
  ) async {
    final api = _TestClient((method, args) {
      expect(method, 'place.discoverPlaces');
      final offset = args['offset'] as int;
      if (args['search'] != null) return _places([]);
      return _places([_place], offset: offset, total: 21);
    });
    await _openApp(tester, api);

    await _tapText(tester, 'Next page');
    expect(api.calls.last.arguments['offset'], 20);
    await tester.enterText(find.byType(TextField), '  market  ');
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pumpAndSettle();
    expect(api.calls.last.arguments['offset'], 0);
    expect(api.calls.last.arguments['search'], 'market');
    expect(find.text('No matching places'), findsOneWidget);
    await _tapText(tester, 'Clear search');
    expect(api.calls.last.arguments['search'], isNull);
    expect(find.text(_place.name), findsOneWidget);
  });
}

Future<void> _openApp(WidgetTester tester, _TestClient api) async {
  addTearDown(api.close);
  await tester.pumpWidget(
    JagathiApp(api: api, sessionReady: Future.value(true)),
  );
  await tester.pumpAndSettle();
}

Future<void> _tapText(WidgetTester tester, String label) async {
  await tester.ensureVisible(find.text(label));
  await tester.tap(find.text(label));
  await tester.pumpAndSettle();
}

Future<void> _back(WidgetTester tester) async {
  await tester.tap(find.byTooltip('Back'));
  await tester.pumpAndSettle();
}

class _TestClient extends Client {
  _TestClient(this.respond) : super('http://fixture.invalid/');

  final Object Function(String method, Map<String, dynamic> args) respond;
  final calls = <({String method, Map<String, dynamic> arguments})>[];

  @override
  Future<T> callServerEndpoint<T>(
    String endpoint,
    String method,
    Map<String, dynamic> args, {
    bool authenticated = true,
  }) async {
    final qualifiedMethod = '$endpoint.$method';
    calls.add((method: qualifiedMethod, arguments: args));
    return respond(qualifiedMethod, args) as T;
  }
}

final _date = DateTime.utc(2026);
final _place = Place(
  id: 7,
  name: 'Fixture courtyard',
  description: 'Courtyard details returned by the fixture.',
  latitude: 0,
  longitude: 0,
  address: 'Fixture address',
  category: 'test',
  createdAt: _date,
  updatedAt: _date,
);
final _story = Story(
  id: 12,
  placeId: 7,
  title: 'Fixture history',
  content: 'The original story text returned by the fixture.',
  category: StoryCategory.history,
  language: 'te',
  credibilityLabel: CredibilityLabel.documented_history,
  createdAt: _date,
  updatedAt: _date,
);
final _source = StorySource(
  storyId: 12,
  sourceType: EvidenceSourceType.book,
  title: 'Fixture book',
  authorOrPublisher: 'Fixture publisher',
  excerpt: 'Fixture excerpt.',
  licenseNote: 'Fixture license',
  url: 'https://example.invalid/catalog',
  createdAt: _date,
);

PlacePage _places(List<Place> items, {int offset = 0, int? total}) => PlacePage(
  items: items,
  totalCount: total ?? items.length,
  limit: 20,
  offset: offset,
);

StoryPage _stories(List<Story> items) =>
    StoryPage(items: items, totalCount: items.length, limit: 20, offset: 0);

StoryDetail _detail(List<StorySource> sources) =>
    StoryDetail(story: _story, sources: sources, media: [], isSaved: false);
