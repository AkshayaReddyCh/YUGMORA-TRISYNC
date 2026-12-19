import 'dart:async';

// Match the Material library used by Jagathi and Serverpod's widgets.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yugmora/catalog/catalog.dart';
import 'package:yugmora/jagathi_shell.dart';
import 'package:yugmora/jagathi_theme.dart';
import 'package:yugmora/screens/discover_screen.dart';

void main() {
  for (final (width, extended) in [
    (390.0, false),
    (800.0, false),
    (1280.0, true),
  ]) {
    testWidgets('Shell adapts and preserves navigation at $width px', (
      tester,
    ) async {
      await tester.binding.setSurfaceSize(Size(width, 760));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await tester.pumpWidget(
        MaterialApp(
          theme: JagathiTheme.build(Brightness.light),
          routes: {
            '/': (_) => const JagathiShell(
              destination: JagathiDestination.discover,
              body: Text('Discover content'),
            ),
            '/account': (_) => const JagathiShell(
              destination: JagathiDestination.account,
              body: Text('Account content'),
            ),
          },
        ),
      );

      if (width < JagathiBreakpoints.tablet) {
        expect(find.byType(NavigationBar), findsOneWidget);
      } else {
        final rail = tester.widget<NavigationRail>(find.byType(NavigationRail));
        expect(rail.extended, extended);
      }

      await tester.tap(find.text('Account'));
      await tester.pumpAndSettle();
      expect(find.text('Account content'), findsOneWidget);

      await tester.tap(find.text('Discover'));
      await tester.pumpAndSettle();
      expect(find.text('Discover content'), findsOneWidget);
    });
  }

  testWidgets('Discover distinguishes loading from a successful empty page', (
    tester,
  ) async {
    final response = Completer<CatalogPage<CatalogPlace>>();
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: DiscoverScreen(loadPlaces: (_) => response.future),
        ),
      ),
    );
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    response.complete(
      const CatalogPage(items: [], totalCount: 0, limit: 20, offset: 0),
    );
    await tester.pumpAndSettle();
    expect(find.text('No places available yet'), findsOneWidget);
    expect(find.text('Couldn’t load places'), findsNothing);
  });

  testWidgets(
    'Discover retries a failed request and shows the returned place',
    (tester) async {
      var attempts = 0;
      const place = CatalogPlace(
        id: '1',
        name: 'Test place from the response',
        address: 'Test address',
        description: 'Widget test fixture',
        point: GeoPoint(0, 0),
        category: 'test',
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: DiscoverScreen(
              loadPlaces: (_) async {
                attempts++;
                if (attempts == 1) throw Exception('Backend unavailable');
                return const CatalogPage(
                  items: [place],
                  totalCount: 1,
                  limit: 20,
                  offset: 0,
                );
              },
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Couldn’t load places'), findsOneWidget);
      expect(find.text(place.name), findsNothing);

      await tester.ensureVisible(find.text('Retry'));
      await tester.tap(find.text('Retry'));
      await tester.pumpAndSettle();
      expect(attempts, 2);
      expect(find.text(place.name), findsOneWidget);
      expect(find.text(place.address), findsOneWidget);
    },
  );
}
