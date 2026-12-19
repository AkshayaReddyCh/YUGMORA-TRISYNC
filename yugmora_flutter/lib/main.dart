// Serverpod's Flutter widgets still use this Material library.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:yugmora_client/yugmora_client.dart';

import 'catalog/browse_location_service.dart';
import 'catalog/catalog.dart';
import 'catalog/demo_catalog.dart';
import 'catalog/jagathi_demo_repository.dart';
import 'catalog/live_catalog.dart';
import 'client.dart';
import 'jagathi_shell.dart';
import 'jagathi_theme.dart';
import 'screens/discover_screen.dart';
import 'screens/explore_screen.dart';
import 'screens/moderator_dashboard_screen.dart';
import 'screens/place_details_screen.dart';
import 'screens/producer_dashboard_screen.dart';
import 'screens/saved_stories_screen.dart';
import 'screens/sign_in_screen.dart';
import 'screens/story_details_screen.dart';
import 'widgets/browse_layout.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final api = await initializeClient();
  const demo =
      String.fromEnvironment('JAGATHI_MODE', defaultValue: 'live') == 'demo';
  runApp(
    JagathiApp(
      api: api,
      sessionReady: demo ? Future.value(false) : api.auth.initialize(),
      mode: demo ? CatalogMode.demo : CatalogMode.live,
      mapsEnabled: const bool.fromEnvironment('JAGATHI_MAPS_ENABLED'),
    ),
  );
}

class JagathiApp extends StatefulWidget {
  const JagathiApp({
    super.key,
    required this.api,
    required this.sessionReady,
    this.mode = CatalogMode.live,
    this.locationProvider = const CurrentLocationService(),
    this.mapsEnabled = false,
  });

  final Client api;
  final Future<bool> sessionReady;
  final CatalogMode mode;
  final BrowseLocationProvider locationProvider;
  final bool mapsEnabled;

  @override
  State<JagathiApp> createState() => _JagathiAppState();
}

class _JagathiAppState extends State<JagathiApp> {
  late final JagathiPrototypeState _appState = JagathiPrototypeState(
    api: widget.api,
  );

  @override
  void dispose() {
    _appState.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final catalog = widget.mode == CatalogMode.demo
        ? const DemonstrationCatalog()
        : LiveCatalog(
            widget.api,
            fallbackToDemoWhenEmpty: true,
            onFallbackChanged: _appState.markDemoFallback,
            isFallbackActive: () => _appState.usingDemoFallback,
          );
    return MaterialApp(
      title: widget.mode == CatalogMode.demo ? 'Jagathi Demo' : 'Jagathi',
      theme: JagathiTheme.build(Brightness.light),
      darkTheme: JagathiTheme.build(Brightness.dark),
      themeMode: ThemeMode.system,
      routes: {
        '/': (context) => JagathiShell(
          destination: JagathiDestination.discover,
          body: ListenableBuilder(
            listenable: _appState,
            builder: (context, _) => DiscoverScreen(
              loadPlaces: catalog.discover,
              mode: widget.mode,
              locationProvider: widget.locationProvider,
              mapsEnabled: widget.mapsEnabled,
              appState: _appState,
            ),
          ),
        ),
        '/explore': (context) => JagathiShell(
          destination: JagathiDestination.explore,
          body: ExploreScreen(
            loadPlaces: catalog.discover,
            appState: _appState,
          ),
        ),
        '/saved': (context) => JagathiShell(
          destination: JagathiDestination.saved,
          body: SavedStoriesScreen(appState: _appState),
        ),
        '/contribute': (context) => JagathiShell(
          destination: JagathiDestination.contribute,
          body: ProducerDashboardScreen(appState: _appState),
        ),
        '/moderate': (context) => JagathiShell(
          destination: JagathiDestination.moderate,
          body: ModeratorDashboardScreen(appState: _appState),
        ),
        '/account': (context) => JagathiShell(
          destination: JagathiDestination.account,
          body: widget.mode == CatalogMode.demo
              ? const BrowseLayout(
                  maxWidth: 480,
                  children: [
                    DemoContentLabel(),
                    SizedBox(height: JagathiSpace.lg),
                    BrowseMessage(
                      title: 'Account is available in live mode',
                      description: 'The local demo works without signing in.',
                      icon: Icons.person_outline,
                    ),
                  ],
                )
              : AccountScreen(
                  api: widget.api,
                  sessionReady: widget.sessionReady,
                  appState: _appState,
                ),
        ),
      },
      onGenerateRoute: (settings) => _detailsRoute(settings, catalog),
    );
  }

  Route<void>? _detailsRoute(RouteSettings settings, DiscoveryCatalog catalog) {
    final parts = Uri.tryParse(settings.name ?? '')?.pathSegments;
    if (parts == null || parts.length != 2) return null;
    final id = parts[1];
    final isDemoId = id.startsWith('demo-');
    if (widget.mode == CatalogMode.live &&
        !isDemoId &&
        (int.tryParse(id) ?? 0) <= 0) {
      return null;
    }
    if (widget.mode == CatalogMode.demo && !isDemoId) return null;

    if (parts[0] == 'places') {
      return MaterialPageRoute<void>(
        settings: settings,
        builder: (_) => JagathiShell(
          destination: JagathiDestination.discover,
          detailTitle: 'Place details',
          body: PlaceDetailsScreen(
            loadPlace: () => catalog.place(id),
            loadStories: (offset) => catalog.stories(id, offset),
            demo: widget.mode == CatalogMode.demo || isDemoId,
          ),
        ),
      );
    }
    if (parts[0] == 'stories') {
      return MaterialPageRoute<void>(
        settings: settings,
        builder: (_) => JagathiShell(
          destination: JagathiDestination.discover,
          detailTitle: 'Story',
          body: StoryDetailsScreen(
            loadStory: () => catalog.story(id),
            demo: widget.mode == CatalogMode.demo || isDemoId,
            appState: _appState,
          ),
        ),
      );
    }
    return null;
  }
}
