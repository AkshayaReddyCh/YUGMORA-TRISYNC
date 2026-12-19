// Serverpod's Flutter widgets still use this Material library.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../catalog/catalog.dart';
import '../catalog/jagathi_demo_repository.dart';
import '../jagathi_theme.dart';
import '../widgets/browse_layout.dart';

enum _ExploreView { split, map, list }

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({
    super.key,
    required this.loadPlaces,
    this.appState,
  });

  final Future<CatalogPage<CatalogPlace>> Function(DiscoverQuery) loadPlaces;
  final JagathiPrototypeState? appState;

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  _ExploreView _view = _ExploreView.split;
  DemoCategory? _category;
  String? _selectedPlaceId;

  @override
  Widget build(BuildContext context) {
    final isDemo = widget.appState?.usingDemoFallback ?? true;
    return BrowseLayout(
      children: [
        const BrowseHeading('Explore heritage map'),
        if (isDemo) ...[
          const SizedBox(height: JagathiSpace.sm),
          const DemoContentLabel(),
        ],
        const SizedBox(height: JagathiSpace.lg),
        Wrap(
          spacing: JagathiSpace.md,
          runSpacing: JagathiSpace.sm,
          crossAxisAlignment: WrapCrossAlignment.center,
          alignment: WrapAlignment.spaceBetween,
          children: [
            SegmentedButton<_ExploreView>(
              segments: const [
                ButtonSegment(
                  value: _ExploreView.split,
                  icon: Icon(Icons.view_agenda_outlined),
                  label: Text('Map & List'),
                ),
                ButtonSegment(
                  value: _ExploreView.map,
                  icon: Icon(Icons.map_outlined),
                  label: Text('Map'),
                ),
                ButtonSegment(
                  value: _ExploreView.list,
                  icon: Icon(Icons.list),
                  label: Text('List'),
                ),
              ],
              selected: {_view},
              onSelectionChanged: (v) => setState(() => _view = v.single),
            ),
            Wrap(
              spacing: JagathiSpace.sm,
              children: [
                for (final cat in <DemoCategory?>[null, ...DemoCategory.values])
                  ChoiceChip(
                    label: Text(cat?.label ?? 'All'),
                    selected: _category == cat,
                    onSelected: (selected) {
                      if (selected) setState(() => _category = cat);
                    },
                  ),
              ],
            ),
          ],
        ),
        const SizedBox(height: JagathiSpace.xl),
        BrowseRequest<CatalogPage<CatalogPlace>>(
          key: ValueKey(_category),
          load: () => widget.loadPlaces(DiscoverQuery(category: _category)),
          loadingLabel: 'Loading heritage map',
          errorTitle: 'Couldn’t load heritage places',
          builder: (context, page, retry) {
            final places = page.items;
            if (places.isEmpty) {
              return BrowseMessage(
                title: 'No matching places on the map',
                description: 'Try selecting All categories or refreshing.',
                icon: Icons.map_outlined,
                action: OutlinedButton(
                  onPressed: () {
                    setState(() => _category = null);
                    retry();
                  },
                  child: const Text('Show all places'),
                ),
              );
            }

            final selected = places.firstWhere(
              (p) => p.id == _selectedPlaceId,
              orElse: () => places.first,
            );

            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (_view != _ExploreView.list) ...[
                  _InteractiveHeritageCanvas(
                    places: places,
                    selected: selected,
                    onSelect: (place) =>
                        setState(() => _selectedPlaceId = place.id),
                  ),
                  const SizedBox(height: JagathiSpace.lg),
                  _SelectedPlaceBanner(place: selected),
                  const SizedBox(height: JagathiSpace.xl),
                ],
                if (_view != _ExploreView.map) ...[
                  const BrowseHeading('Sites in this view', section: true),
                  const SizedBox(height: JagathiSpace.md),
                  for (final place in places) ...[
                    _ExplorePlaceRow(
                      place: place,
                      selected: place.id == selected.id,
                      onTap: () =>
                          Navigator.of(context).pushNamed('/places/${place.id}'),
                    ),
                    const SizedBox(height: JagathiSpace.md),
                  ],
                ],
              ],
            );
          },
        ),
      ],
    );
  }
}

class _InteractiveHeritageCanvas extends StatelessWidget {
  const _InteractiveHeritageCanvas({
    required this.places,
    required this.selected,
    required this.onSelect,
  });

  final List<CatalogPlace> places;
  final CatalogPlace selected;
  final ValueChanged<CatalogPlace> onSelect;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    const minLat = 17.32;
    const maxLat = 17.64;
    const minLon = 78.36;
    const maxLon = 78.72;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Container(
        height: 300,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              colors.primaryContainer.withValues(alpha: 0.45),
              colors.surfaceContainerHighest.withValues(alpha: 0.8),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Stack(
              children: [
                CustomPaint(
                  size: Size(constraints.maxWidth, constraints.maxHeight),
                  painter: _MapGridPainter(
                    lineColor: colors.outlineVariant.withValues(alpha: 0.6),
                  ),
                ),
                Positioned(
                  left: JagathiSpace.lg,
                  top: JagathiSpace.md,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: JagathiSpace.md,
                      vertical: JagathiSpace.xs,
                    ),
                    decoration: BoxDecoration(
                      color: colors.surface.withValues(alpha: 0.92),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: colors.outlineVariant),
                    ),
                    child: Text(
                      'Hyderabad & Medchal Heritage Corridor',
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: colors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                for (final place in places)
                  _buildPin(
                    context,
                    place,
                    constraints.maxWidth,
                    constraints.maxHeight,
                    minLat,
                    maxLat,
                    minLon,
                    maxLon,
                  ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildPin(
    BuildContext context,
    CatalogPlace place,
    double width,
    double height,
    double minLat,
    double maxLat,
    double minLon,
    double maxLon,
  ) {
    final nx = ((place.point.longitude - minLon) / (maxLon - minLon)).clamp(
      0.08,
      0.88,
    );
    final ny = (1 - (place.point.latitude - minLat) / (maxLat - minLat)).clamp(
      0.16,
      0.84,
    );
    final isSelected = place.id == selected.id;
    final colors = Theme.of(context).colorScheme;

    return Positioned(
      left: nx * width - 20,
      top: ny * height - 20,
      child: Tooltip(
        message: place.name,
        child: InkWell(
          onTap: () => onSelect(place),
          borderRadius: BorderRadius.circular(24),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: isSelected ? colors.primary : colors.surface,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isSelected ? const Color(0xFFD6A85A) : colors.primary,
                width: isSelected ? 2 : 1.2,
              ),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x22000000),
                  blurRadius: 6,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.place,
                  size: 16,
                  color: isSelected ? colors.onPrimary : colors.primary,
                ),
                const SizedBox(width: 4),
                Text(
                  place.name.split(' ').first,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: isSelected ? colors.onPrimary : colors.onSurface,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MapGridPainter extends CustomPainter {
  const _MapGridPainter({required this.lineColor});
  final Color lineColor;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = lineColor
      ..strokeWidth = 1;
    for (var x = 40.0; x < size.width; x += 56) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (var y = 40.0; y < size.height; y += 56) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant _MapGridPainter oldDelegate) =>
      oldDelegate.lineColor != lineColor;
}

class _SelectedPlaceBanner extends StatelessWidget {
  const _SelectedPlaceBanner({required this.place});
  final CatalogPlace place;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(JagathiSpace.lg),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (place.photo case final photo?) ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(JagathiRadius.control),
                child: Image.asset(
                  photo.asset,
                  width: 96,
                  height: 76,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: JagathiSpace.lg),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(place.name, style: theme.textTheme.titleMedium),
                  const SizedBox(height: JagathiSpace.xs),
                  Text(
                    place.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: JagathiSpace.md),
                  FilledButton.tonalIcon(
                    onPressed: () =>
                        Navigator.of(context).pushNamed('/places/${place.id}'),
                    icon: const Icon(Icons.arrow_forward),
                    label: const Text('Explore place & stories'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ExplorePlaceRow extends StatelessWidget {
  const _ExplorePlaceRow({
    required this.place,
    required this.selected,
    required this.onTap,
  });

  final CatalogPlace place;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      color: selected
          ? theme.colorScheme.primaryContainer.withValues(alpha: 0.25)
          : null,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(JagathiSpace.md),
          child: Row(
            children: [
              if (place.photo case final photo?) ...[
                ClipRRect(
                  borderRadius: BorderRadius.circular(JagathiRadius.control),
                  child: Image.asset(
                    photo.asset,
                    width: 72,
                    height: 72,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: JagathiSpace.md),
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(place.name, style: theme.textTheme.titleMedium),
                    const SizedBox(height: 2),
                    Text(
                      place.address,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}
