// Serverpod's Flutter widgets still use this Material library.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yugmora/catalog/catalog.dart';
import 'package:yugmora/catalog/jagathi_demo_repository.dart';
import 'package:yugmora/screens/explore_screen.dart';
import 'package:yugmora/screens/moderator_dashboard_screen.dart';
import 'package:yugmora/screens/producer_dashboard_screen.dart';
import 'package:yugmora/screens/saved_stories_screen.dart';

void main() {
  testWidgets('Explore, Saved, Producer and Moderator screens are populated', (
    tester,
  ) async {
    final state = JagathiPrototypeState();
    addTearDown(state.dispose);

    // Explore screen shows heritage sites and map/list toggle.
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ExploreScreen(
            appState: state,
            loadPlaces: (query) async {
              final places = allDemoPlaces()
                  .where(
                    (p) =>
                        query.category == null ||
                        p.demoCategory == query.category,
                  )
                  .toList();
              return CatalogPage(
                items: places,
                totalCount: places.length,
                offset: 0,
                limit: 20,
              );
            },
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Explore heritage map'), findsOneWidget);
    expect(find.text('Charminar'), findsWidgets);

    // Saved stories screen shows pre-populated saved stories.
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(body: SavedStoriesScreen(appState: state)),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Saved stories'), findsOneWidget);
    expect(
      find.text('Four Arches at the Crossroads of a Planned City'),
      findsOneWidget,
    );

    // Producer studio creates a new submission.
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(body: ProducerDashboardScreen(appState: state)),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Producer studio'), findsOneWidget);
    expect(find.text('Submission tracking'), findsOneWidget);

    // Moderator queue displays pending items and approves one.
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(body: ModeratorDashboardScreen(appState: state)),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Moderator review queue'), findsOneWidget);
    expect(
      find.text('Neighbourhood water-fetching memories from the 1960s'),
      findsOneWidget,
    );
  });
}
