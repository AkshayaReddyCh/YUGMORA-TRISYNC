// Serverpod's Flutter widgets still use this Material library.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../catalog/browse_location_service.dart';
import '../catalog/catalog.dart';
import '../catalog/demo_catalog.dart';
import '../catalog/jagathi_demo_repository.dart';
import '../jagathi_theme.dart';
import '../widgets/browse_layout.dart';
import '../widgets/story_labels.dart';

class DiscoverScreen extends StatefulWidget {
  const DiscoverScreen({
    super.key,
    required this.loadPlaces,
    this.locationProvider = const CurrentLocationService(),
    this.mode = CatalogMode.live,
    this.mapsEnabled = false,
    this.appState,
  });

  final Future<CatalogPage<CatalogPlace>> Function(DiscoverQuery) loadPlaces;
  final BrowseLocationProvider locationProvider;
  final CatalogMode mode;
  final bool mapsEnabled;
  final JagathiPrototypeState? appState;

  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> {
  final _searchController = TextEditingController();
  String _search = '';
  int _offset = 0;
  int _radius = 10;
  BrowseLocation? _location;
  LocationProblem? _locationProblem;
  DemoCategory? _category;
  bool _locating = false;
  bool _showMap = false;
  int _locationRequest = 0;

  bool get _demo => widget.mode == CatalogMode.demo;
  bool get _supportsMap =>
      widget.mapsEnabled &&
      (kIsWeb ||
          defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS);

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _submitSearch() {
    FocusScope.of(context).unfocus();
    setState(() {
      _search = _searchController.text.trim();
      _offset = 0;
    });
  }

  Future<void> _locate() async {
    final request = ++_locationRequest;
    setState(() {
      _locating = true;
      _locationProblem = null;
    });
    try {
      final location = await widget.locationProvider.locate();
      if (mounted && request == _locationRequest) _selectLocation(location);
    } on LocationProblem catch (problem) {
      if (mounted && request == _locationRequest) {
        setState(() {
          _locationProblem = problem;
          _locating = false;
        });
      }
    }
  }

  void _selectLocation(BrowseLocation? location) {
    _locationRequest++;
    setState(() {
      _location = location;
      _locationProblem = null;
      _locating = false;
      _offset = 0;
    });
  }

  Future<void> _chooseArea() async {
    final location = await showModalBottomSheet<BrowseLocation>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: [
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: JagathiSpace.xl),
              child: BrowseHeading('Choose a browsing area', section: true),
            ),
            for (final area in demoAreas)
              ListTile(
                leading: const Icon(Icons.place_outlined),
                title: Text(area.label),
                onTap: () => Navigator.pop(context, area),
              ),
          ],
        ),
      ),
    );
    if (mounted && location != null) _selectLocation(location);
  }

  String _locationError(LocationProblem problem) => switch (problem) {
    LocationProblem.disabled =>
      'Location services are off. Turn them on or choose an area.',
    LocationProblem.denied =>
      'Location permission was denied. Try again or choose an area.',
    LocationProblem.permanentlyDenied =>
      'Location access is blocked. Change the permission in device or browser settings, or choose an area.',
    LocationProblem.unavailable =>
      'Your current position is unavailable. Try again or choose an area.',
  };

  Widget _locationPanel(BuildContext context, BrowseLocation? location) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(JagathiSpace.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(
                location?.manual == true
                    ? Icons.place_outlined
                    : Icons.my_location,
              ),
              title: Text(
                location == null ? 'Choose a location' : location.label,
              ),
              subtitle: Text(
                location == null
                    ? 'Nearby places use a location you provide.'
                    : location.manual
                    ? 'Selected browsing area'
                    : 'Current device location',
              ),
            ),
            if (location == null || location.manual)
              const Text(
                'Using your location sends your GPS coordinates to BigDataCloud to name your area.',
              ),
            if (_locationProblem case final problem?) ...[
              const SizedBox(height: JagathiSpace.sm),
              Semantics(liveRegion: true, child: Text(_locationError(problem))),
              if (widget.locationProvider.supportsSettings &&
                  (problem == LocationProblem.disabled ||
                      problem == LocationProblem.permanentlyDenied))
                TextButton(
                  onPressed: () async {
                    final opened = await widget.locationProvider.openSettings(
                      problem,
                    );
                    if (!opened && context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Open your device settings to manage location access.',
                          ),
                        ),
                      );
                    }
                  },
                  child: const Text('Open location settings'),
                ),
            ],
            const SizedBox(height: JagathiSpace.sm),
            Wrap(
              spacing: JagathiSpace.sm,
              runSpacing: JagathiSpace.sm,
              children: [
                OutlinedButton.icon(
                  onPressed: _locating ? null : _locate,
                  icon: const Icon(Icons.my_location),
                  label: Text(
                    _locating ? 'Finding location…' : 'Use my location',
                  ),
                ),
                TextButton(
                  onPressed: _chooseArea,
                  child: const Text('Choose area'),
                ),
                if (location != null)
                  TextButton(
                    onPressed: () => _selectLocation(null),
                    child: const Text('Clear location'),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _openVoiceAssistant() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => const _VoiceAssistantSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final search = _search;
    final offset = _offset;
    final location = _location;
    final radius = _radius;
    final category = _category;
    final isDemoFallback = widget.appState?.usingDemoFallback ?? false;
    return BrowseLayout(
      children: [
        const BrowseHeading('Discover'),
        if (_demo || isDemoFallback) ...[
          const SizedBox(height: JagathiSpace.sm),
          const DemoContentLabel(),
        ],
        const SizedBox(height: JagathiSpace.lg),
        _HeroBanner(onOpenVoiceGuide: _openVoiceAssistant),
        const SizedBox(height: JagathiSpace.lg),
        _locationPanel(context, location),
        const SizedBox(height: JagathiSpace.lg),
        TextField(
          controller: _searchController,
          textInputAction: TextInputAction.search,
          onSubmitted: (_) => _submitSearch(),
          decoration: InputDecoration(
            labelText: 'Search places',
            filled: true,
            fillColor: Theme.of(context).colorScheme.surface,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(JagathiRadius.control),
            ),
            suffixIcon: IconButton(
              onPressed: _submitSearch,
              icon: const Icon(Icons.search),
              tooltip: 'Search',
            ),
          ),
        ),
        if (location != null) ...[
          const SizedBox(height: JagathiSpace.lg),
          const BrowseHeading('Nearby radius', section: true),
          const SizedBox(height: JagathiSpace.sm),
          Wrap(
            spacing: JagathiSpace.sm,
            runSpacing: JagathiSpace.xs,
            children: [
              for (final distance in [5, 10, 25, 50])
                ChoiceChip(
                  label: Text('$distance km'),
                  selected: radius == distance,
                  onSelected: (selected) {
                    if (selected) {
                      setState(() {
                        _radius = distance;
                        _offset = 0;
                      });
                    }
                  },
                ),
            ],
          ),
        ],
        if ((_demo && location?.isTelangana == true) || isDemoFallback) ...[
          const SizedBox(height: JagathiSpace.lg),
          const BrowseHeading('Place categories', section: true),
          const SizedBox(height: JagathiSpace.sm),
          Wrap(
            spacing: JagathiSpace.sm,
            runSpacing: JagathiSpace.xs,
            children: [
              for (final item in <DemoCategory?>[null, ...DemoCategory.values])
                ChoiceChip(
                  label: Text(item?.label ?? 'All categories'),
                  selected: category == item,
                  onSelected: (selected) {
                    if (selected) {
                      setState(() {
                        _category = item;
                        _offset = 0;
                      });
                    }
                  },
                ),
            ],
          ),
        ],
        const SizedBox(height: JagathiSpace.xl),
        if (_demo && location == null)
          const BrowseMessage(
            title: 'Choose a starting point',
            description:
                'Use your device location or select a browsing area to find nearby Telangana demo places.',
            icon: Icons.explore_outlined,
          )
        else if (_demo && !location!.isTelangana)
          BrowseMessage(
            title: 'No demo coverage for this location',
            description: location.state == null
                ? 'We couldn’t confirm your state. Try your location again or explicitly choose a Telangana demo area.'
                : 'This demo covers the Medchal area and nearby Telangana sites. You can choose a demo area to preview it.',
            icon: Icons.map_outlined,
          )
        else
          BrowseRequest<CatalogPage<CatalogPlace>>(
            key: ValueKey((search, offset, location, radius, category)),
            load: () => widget.loadPlaces(
              DiscoverQuery(
                offset: offset,
                search: search.isEmpty ? null : search,
                location: location,
                radiusKm: radius,
                category: category,
              ),
            ),
            loadingLabel: 'Loading places',
            errorTitle: 'Couldn’t load places',
            builder: (context, page, retry) {
              final canMap = _supportsMap && location != null;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (page.items.isEmpty)
                    _emptyMessage(
                      offset,
                      search,
                      category,
                      location,
                      radius,
                      retry,
                    )
                  else ...[
                    BrowseHeading(
                      location == null ? 'Places' : 'Nearby places',
                      section: true,
                    ),
                    const SizedBox(height: JagathiSpace.lg),
                    if (canMap) ...[
                      Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: SegmentedButton<bool>(
                          segments: const [
                            ButtonSegment(
                              value: false,
                              label: Text('List'),
                              icon: Icon(Icons.list),
                            ),
                            ButtonSegment(
                              value: true,
                              label: Text('Map'),
                              icon: Icon(Icons.map_outlined),
                            ),
                          ],
                          selected: {_showMap},
                          onSelectionChanged: (selected) =>
                              setState(() => _showMap = selected.single),
                        ),
                      ),
                      const SizedBox(height: JagathiSpace.lg),
                    ],
                    if (canMap && _showMap)
                      _NearbyMap(
                        origin: location.point,
                        radius: radius,
                        places: page.items,
                      )
                    else
                      _PlaceResults(
                        places: page.items,
                        origin: location?.point,
                      ),
                  ],
                  BrowsePagination(
                    total: page.totalCount,
                    offset: page.offset,
                    limit: page.limit,
                    itemCount: page.items.length,
                    onPage: (offset) => setState(() => _offset = offset),
                  ),
                  if (_demo || isDemoFallback) ...[
                    const SizedBox(height: JagathiSpace.xxl),
                    const _FeaturedStoriesSection(),
                  ],
                ],
              );
            },
          ),
      ],
    );
  }

  Widget _emptyMessage(
    int offset,
    String search,
    DemoCategory? category,
    BrowseLocation? location,
    int radius,
    VoidCallback retry,
  ) {
    if (offset > 0) {
      return const BrowseMessage(
        title: 'No places on this page',
        description: 'Go back a page to see the earlier results.',
        icon: Icons.place_outlined,
      );
    }
    if (search.isNotEmpty || category != null) {
      return BrowseMessage(
        title: 'No matching places',
        description: 'Try a different search, category or radius.',
        icon: Icons.search_off,
        action: OutlinedButton(
          onPressed: () {
            _searchController.clear();
            _category = null;
            _submitSearch();
          },
          child: Text(category == null ? 'Clear search' : 'Clear filters'),
        ),
      );
    }
    return BrowseMessage(
      title: location == null
          ? 'No places available yet'
          : 'No places within $radius km',
      description: location == null
          ? 'When places are published in Jagathi, you can explore them and read the stories and sources they hold.'
          : 'Try a wider radius or explicitly choose another browsing area.',
      icon: Icons.explore_outlined,
      action: OutlinedButton(onPressed: retry, child: const Text('Refresh')),
    );
  }
}

class _PlaceResults extends StatelessWidget {
  const _PlaceResults({required this.places, this.origin});

  final List<CatalogPlace> places;
  final GeoPoint? origin;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final columns = width >= 900 ? 3 : (width >= 560 ? 2 : 1);
        const gap = JagathiSpace.lg;
        final cardWidth = (width - gap * (columns - 1)) / columns;
        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: [
            for (final place in places)
              SizedBox(
                width: cardWidth,
                child: _PlaceCard(place: place, origin: origin),
              ),
          ],
        );
      },
    );
  }
}

class _PlaceCard extends StatelessWidget {
  const _PlaceCard({required this.place, this.origin});

  final CatalogPlace place;
  final GeoPoint? origin;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final id = place.id;
    final address = place.address.trim();
    final distance = origin?.distanceTo(place.point);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: id == null
            ? null
            : () => Navigator.of(context).pushNamed('/places/$id'),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (place.photo case final photo?)
              AspectRatio(
                aspectRatio: 16 / 9,
                child: Image.asset(
                  photo.asset,
                  fit: BoxFit.cover,
                  excludeFromSemantics: true,
                ),
              ),
            Padding(
              padding: const EdgeInsets.all(JagathiSpace.lg),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (place.photo == null) ...[
                    Icon(
                      Icons.place_outlined,
                      color: theme.colorScheme.primary,
                    ),
                    const SizedBox(width: JagathiSpace.md),
                  ],
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(place.name, style: theme.textTheme.titleMedium),
                        if (address.isNotEmpty) ...[
                          const SizedBox(height: JagathiSpace.xs),
                          Text(
                            address,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                        if (distance != null) ...[
                          const SizedBox(height: JagathiSpace.xs),
                          Text('${distance.toStringAsFixed(1)} km away'),
                        ],
                        if (place.photo case final photo?) ...[
                          const SizedBox(height: JagathiSpace.xs),
                          Text(photo.credit, style: theme.textTheme.labelSmall),
                        ],
                      ],
                    ),
                  ),
                  if (id != null) const Icon(Icons.chevron_right),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NearbyMap extends StatelessWidget {
  const _NearbyMap({
    required this.origin,
    required this.radius,
    required this.places,
  });

  final GeoPoint origin;
  final int radius;
  final List<CatalogPlace> places;

  @override
  Widget build(BuildContext context) {
    final centre = LatLng(origin.latitude, origin.longitude);
    final primary = Theme.of(context).colorScheme.primary;
    return SizedBox(
      height: 420,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(JagathiRadius.card),
        child: GoogleMap(
          initialCameraPosition: CameraPosition(
            target: centre,
            zoom: switch (radius) {
              5 => 13,
              10 => 12,
              25 => 11,
              _ => 10,
            },
          ),
          mapToolbarEnabled: false,
          circles: {
            Circle(
              circleId: const CircleId('nearby-radius'),
              center: centre,
              radius: radius * 1000,
              strokeWidth: 2,
              strokeColor: primary,
              fillColor: primary.withValues(alpha: .12),
            ),
          },
          markers: {
            for (final place in places)
              if (place.id case final id?)
                Marker(
                  markerId: MarkerId(id),
                  position: LatLng(place.point.latitude, place.point.longitude),
                  infoWindow: InfoWindow(
                    title: place.name,
                    snippet:
                        '${origin.distanceTo(place.point).toStringAsFixed(1)} km away',
                    onTap: () => Navigator.of(context).pushNamed('/places/$id'),
                  ),
                ),
          },
        ),
      ),
    );
  }
}

class _HeroBanner extends StatelessWidget {
  const _HeroBanner({required this.onOpenVoiceGuide});

  final VoidCallback onOpenVoiceGuide;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(JagathiRadius.card),
        gradient: LinearGradient(
          colors: [
            colors.primary,
            colors.primary.withValues(alpha: 0.88),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      padding: const EdgeInsets.all(JagathiSpace.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: JagathiSpace.md,
              vertical: JagathiSpace.xs,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFFD6A85A).withValues(alpha: 0.22),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: const Color(0xFFD6A85A).withValues(alpha: 0.65),
              ),
            ),
            child: const Text(
              'HIDDEN IN PLAIN SIGHT',
              style: TextStyle(
                color: Color(0xFFF8E6C4),
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.1,
              ),
            ),
          ),
          const SizedBox(height: JagathiSpace.md),
          Text(
            'Uncover the living memory of every street, fort, and stepwell.',
            style: theme.textTheme.headlineMedium?.copyWith(
              color: colors.onPrimary,
            ),
          ),
          const SizedBox(height: JagathiSpace.sm),
          Text(
            'Documented history, community-corroborated stories, and oral '
            'traditions kept distinct with transparent provenance.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onPrimary.withValues(alpha: 0.90),
            ),
          ),
          const SizedBox(height: JagathiSpace.lg),
          Wrap(
            spacing: JagathiSpace.md,
            runSpacing: JagathiSpace.sm,
            children: [
              FilledButton.tonalIcon(
                onPressed: onOpenVoiceGuide,
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFFF8F5EF),
                  foregroundColor: const Color(0xFF623729),
                ),
                icon: const Icon(Icons.graphic_eq),
                label: const Text('Ask Voice Guide'),
              ),
              OutlinedButton.icon(
                onPressed: () =>
                    Navigator.of(context).pushReplacementNamed('/explore'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: colors.onPrimary,
                  side: BorderSide(
                    color: colors.onPrimary.withValues(alpha: 0.55),
                  ),
                ),
                icon: const Icon(Icons.map_outlined),
                label: const Text('Open Map & Explore'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _VoiceAssistantSheet extends StatefulWidget {
  const _VoiceAssistantSheet();

  @override
  State<_VoiceAssistantSheet> createState() => _VoiceAssistantSheetState();
}

class _VoiceAssistantSheetState extends State<_VoiceAssistantSheet> {
  final _controller = TextEditingController();
  SuggestedQuestion? _selected;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  List<SuggestedQuestion> get _questions => [
    for (final extra in demoPlaceExtras.values) ...extra.suggestedQuestions,
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          JagathiSpace.xl,
          JagathiSpace.sm,
          JagathiSpace.xl,
          JagathiSpace.xl + MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Icon(Icons.graphic_eq, color: theme.colorScheme.primary),
                  const SizedBox(width: JagathiSpace.sm),
                  const Expanded(
                    child: BrowseHeading(
                      'Jagathi Voice & Heritage Guide',
                      section: true,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: JagathiSpace.xs),
              Text(
                'Sample preview mode — select a suggested heritage question '
                'below. Live Gnani Evon & Prisma voice queries activate on '
                'authenticated backend places.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: JagathiSpace.lg),
              Wrap(
                spacing: JagathiSpace.sm,
                runSpacing: JagathiSpace.sm,
                children: [
                  for (final q in _questions)
                    ActionChip(
                      avatar: const Icon(Icons.question_answer_outlined, size: 16),
                      label: Text(q.question),
                      onPressed: () => setState(() => _selected = q),
                    ),
                ],
              ),
              if (_selected case final selected?) ...[
                const SizedBox(height: JagathiSpace.lg),
                Card(
                  color: theme.colorScheme.primaryContainer.withValues(alpha: 0.45),
                  child: Padding(
                    padding: const EdgeInsets.all(JagathiSpace.lg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          selected.question,
                          style: theme.textTheme.titleMedium,
                        ),
                        const SizedBox(height: JagathiSpace.sm),
                        Text(selected.sampleAnswer),
                      ],
                    ),
                  ),
                ),
              ],
              const SizedBox(height: JagathiSpace.lg),
              TextField(
                controller: _controller,
                decoration: InputDecoration(
                  labelText: 'Ask about a place or tradition',
                  hintText: 'e.g. Tell me about Golconda acoustics',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(JagathiRadius.control),
                  ),
                  suffixIcon: IconButton(
                    tooltip: 'Submit question',
                    icon: const Icon(Icons.send),
                    onPressed: () {
                      final text = _controller.text.trim().toLowerCase();
                      if (text.isEmpty) return;
                      final match = _questions.firstWhere(
                        (q) => q.question.toLowerCase().contains(
                          text.split(' ').first,
                        ),
                        orElse: () => SuggestedQuestion(
                          question: _controller.text.trim(),
                          sampleAnswer:
                              'Sample preview: Live custom questions use '
                              'Gnani Evon (`client.ai.explainPlace`) when '
                              'connected to a published backend place.',
                        ),
                      );
                      setState(() => _selected = match);
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FeaturedStoriesSection extends StatelessWidget {
  const _FeaturedStoriesSection();

  @override
  Widget build(BuildContext context) {
    final stories = allDemoFeaturedStories();
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const BrowseHeading('Featured stories', section: true),
        const SizedBox(height: JagathiSpace.xs),
        Text(
          'Sample cultural narratives across history, community memory, and living traditions.',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: JagathiSpace.md),
        for (final story in stories) ...[
          Card(
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () => Navigator.of(context).pushNamed('/stories/${story.id}'),
              child: Padding(
                padding: const EdgeInsets.all(JagathiSpace.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(story.title, style: theme.textTheme.titleMedium),
                    const SizedBox(height: JagathiSpace.xs),
                    Text(
                      story.content,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: JagathiSpace.md),
                    StoryLabels(story: story),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: JagathiSpace.md),
        ],
      ],
    );
  }
}
