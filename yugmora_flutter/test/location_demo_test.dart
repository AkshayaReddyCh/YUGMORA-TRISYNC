import 'dart:async';

// Match the Material library used by Jagathi and Serverpod's widgets.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart';
import 'package:yugmora/catalog/browse_location_service.dart';
import 'package:yugmora/catalog/catalog.dart';
import 'package:yugmora/catalog/demo_catalog.dart';
import 'package:yugmora/catalog/live_catalog.dart';
import 'package:yugmora/main.dart';
import 'package:yugmora_client/yugmora_client.dart';

void main() {
  test(
    'Location distinguishes disabled, denied and permanently denied',
    () async {
      final disabled = _Device(enabledValue: false);
      final denied = _Device();
      final blocked = _Device(initial: LocationPermission.deniedForever);
      for (final (device, issue) in [
        (disabled, LocationProblem.disabled),
        (denied, LocationProblem.denied),
        (blocked, LocationProblem.permanentlyDenied),
      ]) {
        final service = CurrentLocationService(
          device: device,
          reverse: _unexpectedLookup,
        );
        await expectLater(service.locate(), throwsA(issue));
        expect(device.positions, 0);
      }
      expect(disabled.requests, 0);
      expect(denied.requests, 1);
      expect(blocked.requests, 0);
    },
  );

  test(
    'Granted device coordinates are passed through for locality, city and state',
    () async {
      final device = _Device(requested: LocationPermission.whileInUse);
      final service = CurrentLocationService(
        device: device,
        reverse: (point) async {
          expect(point, same(demoAreas.first.point));
          return parseLocationAddress(point, {
            'locality': 'Medchal',
            'city': 'Hyderabad',
            'principalSubdivision': 'Telangana',
            'countryCode': 'IN',
          });
        },
      );
      final location = await service.locate();
      expect(location.point, same(demoAreas.first.point));
      expect(location.label, 'Medchal, Hyderabad, Telangana');
      expect(location.isTelangana, isTrue);
      expect(location.manual, isFalse);
      expect(device.requests, 1);
    },
  );

  test(
    'An unavailable fix fails, and an unavailable address lookup keeps the actual point',
    () async {
      final timedOut = _Device(
        initial: LocationPermission.whileInUse,
        timesOut: true,
      );
      await expectLater(
        CurrentLocationService(
          device: timedOut,
          reverse: _unexpectedLookup,
        ).locate(),
        throwsA(LocationProblem.unavailable),
      );
      final device = _Device(initial: LocationPermission.whileInUse);
      final location = await CurrentLocationService(
        device: device,
        reverse: (_) async => throw TimeoutException('Test'),
      ).locate();
      expect(location.point, same(demoAreas.first.point));
      expect(location.state, isNull);
      expect(location.isTelangana, isFalse);
      expect(device.requests, 0);
    },
  );

  test(
    'Demo requires regional coverage and combines distance, radius, search and category',
    () async {
      const demo = DemonstrationCatalog();
      final medchal = demoAreas.first;
      expect((await demo.discover(const DiscoverQuery())).items, isEmpty);
      expect(
        (await demo.discover(
          const DiscoverQuery(location: _outside, radiusKm: 50),
        )).items,
        isEmpty,
      );
      final tight = await demo.discover(
        DiscoverQuery(location: medchal, radiusKm: 5),
      );
      final normal = await demo.discover(DiscoverQuery(location: medchal));
      final wide = await demo.discover(
        DiscoverQuery(location: medchal, radiusKm: 25),
      );
      final widest = await demo.discover(
        DiscoverQuery(location: medchal, radiusKm: 50),
      );
      expect(tight.items.map((p) => p.id), ['demo-kandlakoya']);
      expect(normal.items.map((p) => p.id), [
        'demo-kandlakoya',
        'demo-shamirpet',
      ]);
      expect(wide.items.length, greaterThan(normal.items.length));
      expect(widest.items.length, 7);
      final distances = widest.items
          .map((p) => medchal.point.distanceTo(p.point))
          .toList();
      expect(distances, orderedEquals([...distances]..sort()));
      expect(distances.last, lessThanOrEqualTo(50));
      final filtered = await demo.discover(
        DiscoverQuery(
          location: medchal,
          radiusKm: 25,
          category: DemoCategory.temples,
          search: '  KEESARA ',
        ),
      );
      expect(filtered.items.single.id, 'demo-keesaragutta');
      for (final place in widest.items) {
        final stories = (await demo.stories(place.id!, 0)).items;
        expect(stories, hasLength(2));
        expect(stories.every((story) => story.credibility == null), isTrue);
      }
    },
  );

  test(
    'Live mode retains the generated request and passes all geo arguments together',
    () async {
      final api = _LiveProbe();
      addTearDown(api.close);
      final live = LiveCatalog(api);
      await live.discover(const DiscoverQuery(offset: 20, search: 'fort'));
      expect(api.args, containsPair('offset', 20));
      expect(api.args, containsPair('search', 'fort'));
      expect(api.args, containsPair('latitude', null));
      expect(api.args, containsPair('longitude', null));
      expect(api.args, containsPair('radiusKm', null));
      await live.discover(
        DiscoverQuery(location: demoAreas.first, radiusKm: 25),
      );
      expect(
        api.args,
        containsPair('latitude', demoAreas.first.point.latitude),
      );
      expect(
        api.args,
        containsPair('longitude', demoAreas.first.point.longitude),
      );
      expect(api.args, containsPair('radiusKm', 25.0));
    },
  );

  testWidgets(
    'Permission denial offers manual demo browsing through labeled provenance',
    (tester) async {
      await _demoApp(
        tester,
        _SequenceLocation([LocationProblem.permanentlyDenied]),
      );
      expect(find.text('Choose a starting point'), findsOneWidget);
      await _tap(tester, 'Use my location');
      expect(find.textContaining('Location access is blocked'), findsOneWidget);
      expect(find.text('Open location settings'), findsOneWidget);
      await _tap(tester, 'Choose area');
      await _tap(tester, 'Medchal, Telangana');
      expect(find.text('Selected browsing area'), findsOneWidget);
      expect(find.text('Shamirpet Lake'), findsOneWidget);
      await _tap(tester, 'Shamirpet Lake');
      expect(find.text('DEMO CONTENT'), findsOneWidget);
      await _tap(tester, 'Pedda Cheruvu and the reservoir');
      expect(find.text('DEMO CONTENT'), findsOneWidget);
      expect(find.textContaining('Credibility:'), findsNothing);
      await _tap(tester, 'View provenance (1)');
      expect(find.text('Demo provenance'), findsOneWidget);
      expect(find.text('Medchal–Malkajgiri destinations'), findsOneWidget);
      expect(find.text('DEMO CONTENT'), findsOneWidget);
    },
  );

  testWidgets(
    'New GPS fixes replace the previous area and recalculate nearby results',
    (tester) async {
      final medchal = BrowseLocation(
        point: demoAreas.first.point,
        locality: 'Medchal',
        state: 'Telangana',
        isTelangana: true,
      );
      await _demoApp(tester, _SequenceLocation([_outside, medchal, _outside]));
      await _tap(tester, 'Use my location');
      expect(find.text('No demo coverage for this location'), findsOneWidget);
      expect(find.text('Shamirpet Lake'), findsNothing);
      await _tap(tester, 'Use my location');
      expect(find.text('Current device location'), findsOneWidget);
      expect(find.text('Shamirpet Lake'), findsOneWidget);
      await _tap(tester, '5 km');
      expect(find.text('Shamirpet Lake'), findsNothing);
      expect(find.text('Kandlakoya Oxygen Park'), findsOneWidget);
      await _tap(tester, 'Use my location');
      expect(find.text('No demo coverage for this location'), findsOneWidget);
      expect(find.text('Kandlakoya Oxygen Park'), findsNothing);
    },
  );
}

const _outside = BrowseLocation(
  point: GeoPoint(19.076, 72.8777),
  locality: 'Mumbai',
  state: 'Maharashtra',
);

Future<BrowseLocation> _unexpectedLookup(GeoPoint _) async =>
    throw StateError('Address lookup must not run');

class _Device implements DevicePosition {
  _Device({
    this.enabledValue = true,
    this.initial = LocationPermission.denied,
    this.requested = LocationPermission.denied,
    this.timesOut = false,
  });
  final bool enabledValue;
  final LocationPermission initial;
  final LocationPermission requested;
  final bool timesOut;
  int requests = 0;
  int positions = 0;

  @override
  Future<bool> enabled() async => enabledValue;
  @override
  Future<LocationPermission> permission() async => initial;
  @override
  Future<LocationPermission> requestPermission() async {
    requests++;
    return requested;
  }

  @override
  Future<GeoPoint> currentPoint() async {
    positions++;
    if (timesOut) throw TimeoutException('Test');
    return demoAreas.first.point;
  }
}

class _SequenceLocation implements BrowseLocationProvider {
  _SequenceLocation(this.results);
  final List<Object> results;
  int index = 0;
  @override
  bool get supportsSettings => true;
  @override
  Future<bool> openSettings(LocationProblem problem) async => true;
  @override
  Future<BrowseLocation> locate() async {
    final result = results[index++];
    if (result is LocationProblem) throw result;
    return result as BrowseLocation;
  }
}

class _LiveProbe extends Client {
  _LiveProbe({this.reject = false}) : super('http://fixture.invalid/');
  final bool reject;
  late Map<String, dynamic> args;
  @override
  Future<T> callServerEndpoint<T>(
    String endpoint,
    String method,
    Map<String, dynamic> args, {
    bool authenticated = true,
  }) async {
    if (reject) throw StateError('Demo must not call the live API');
    expect('$endpoint.$method', 'place.discoverPlaces');
    this.args = args;
    return PlacePage(
          items: [],
          totalCount: 0,
          limit: 20,
          offset: args['offset'] as int,
        )
        as T;
  }
}

Future<void> _demoApp(
  WidgetTester tester,
  BrowseLocationProvider location,
) async {
  await tester.binding.setSurfaceSize(const Size(390, 840));
  addTearDown(() => tester.binding.setSurfaceSize(null));
  final api = _LiveProbe(reject: true);
  addTearDown(api.close);
  await tester.pumpWidget(
    JagathiApp(
      api: api,
      sessionReady: Future.value(false),
      mode: CatalogMode.demo,
      locationProvider: location,
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> _tap(WidgetTester tester, String label) async {
  final target = find.text(label);
  await tester.ensureVisible(target);
  await tester.tap(target);
  await tester.pumpAndSettle();
}
