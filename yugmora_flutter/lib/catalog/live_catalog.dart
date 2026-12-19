import 'package:yugmora_client/yugmora_client.dart' as api;

import 'catalog.dart';
import 'demo_catalog.dart';
import 'jagathi_demo_repository.dart';

class LiveCatalog implements DiscoveryCatalog {
  const LiveCatalog(
    this.client, {
    this.fallbackToDemoWhenEmpty = false,
    this.onFallbackChanged,
    this.isFallbackActive,
  });

  final api.Client client;
  final bool fallbackToDemoWhenEmpty;
  final void Function(bool usingFallback)? onFallbackChanged;
  final bool Function()? isFallbackActive;

  static const _demo = DemonstrationCatalog();

  @override
  Future<CatalogPage<CatalogPlace>> discover(DiscoverQuery query) async {
    final origin = query.location?.point;
    try {
      final page = await client.place.discoverPlaces(
        limit: catalogPageSize,
        offset: query.offset,
        search: query.search,
        latitude: origin?.latitude,
        longitude: origin?.longitude,
        radiusKm: origin == null ? null : query.radiusKm.toDouble(),
      );
      final isInitialUnfilteredLoad =
          (query.search == null || query.search!.trim().isEmpty) &&
          query.offset == 0 &&
          query.category == null;
      if (page.items.isNotEmpty ||
          !fallbackToDemoWhenEmpty ||
          (!isInitialUnfilteredLoad && !(isFallbackActive?.call() ?? false))) {
        onFallbackChanged?.call(false);
        return CatalogPage(
          items: page.items.map(_place).toList(),
          totalCount: page.totalCount,
          offset: page.offset,
          limit: page.limit,
        );
      }
    } catch (_) {
      if (!fallbackToDemoWhenEmpty) rethrow;
    }

    onFallbackChanged?.call(true);
    return _demoFallbackDiscover(query);
  }

  CatalogPage<CatalogPlace> _demoFallbackDiscover(DiscoverQuery query) {
    final search = query.search?.trim().toLowerCase() ?? '';
    final origin = query.location?.point;
    var items = allDemoPlaces().where((place) {
      if (query.category != null && query.category != place.demoCategory) {
        return false;
      }
      if (search.isNotEmpty &&
          !'${place.name} ${place.address} ${place.category} ${place.description}'
              .toLowerCase()
              .contains(search)) {
        return false;
      }
      return true;
    }).toList();

    if (origin != null) {
      items.sort(
        (a, b) =>
            origin.distanceTo(a.point).compareTo(origin.distanceTo(b.point)),
      );
    }
    return CatalogPage(
      items: items.skip(query.offset).take(catalogPageSize).toList(),
      totalCount: items.length,
      offset: query.offset,
      limit: catalogPageSize,
    );
  }

  @override
  Future<CatalogPlace> place(String id) async {
    if (id.startsWith('demo-')) return _demo.place(id);
    return _place(await client.place.getPlaceDetails(_id(id)));
  }

  @override
  Future<CatalogPage<CatalogStory>> stories(String placeId, int offset) async {
    if (placeId.startsWith('demo-')) return _demo.stories(placeId, offset);
    final page = await client.story.getStoriesForPlace(
      _id(placeId),
      limit: catalogPageSize,
      offset: offset,
    );
    return CatalogPage(
      items: page.items.map(_story).toList(),
      totalCount: page.totalCount,
      offset: page.offset,
      limit: page.limit,
    );
  }

  @override
  Future<CatalogStoryDetail> story(String id) async {
    if (id.startsWith('demo-')) return _demo.story(id);
    final detail = await client.story.getStoryDetailWithProvenance(_id(id));
    final names = {
      for (final asset in detail.media)
        if (asset.id != null) asset.id: asset.originalFilename,
    };
    return CatalogStoryDetail(_story(detail.story), [
      for (final source in detail.sources)
        CatalogSource(
          title: source.title,
          type: SourceKind.values.byName(_viewName(source.sourceType)),
          url: source.url,
          authorOrPublisher: source.authorOrPublisher,
          excerpt: source.excerpt,
          licenseNote: source.licenseNote,
          attachmentName: names[source.mediaAssetId],
        ),
    ]);
  }

  int _id(String value) {
    final id = int.tryParse(value);
    if (id == null || id <= 0) throw const CatalogNotFound();
    return id;
  }

  CatalogPlace _place(api.Place place) => CatalogPlace(
    id: (place.id ?? 0) > 0 ? place.id.toString() : null,
    name: place.name,
    description: place.description,
    address: place.address,
    category: place.category,
    point: GeoPoint(place.latitude, place.longitude),
  );

  CatalogStory _story(api.Story story) => CatalogStory(
    id: (story.id ?? 0) > 0 ? story.id.toString() : null,
    title: story.title,
    content: story.content,
    category: StoryKind.values.byName(_viewName(story.category)),
    language: story.language,
    credibility: StoryCredibility.values.byName(
      _viewName(story.credibilityLabel),
    ),
  );

  String _viewName(Enum wireValue) => wireValue.name.replaceAllMapped(
    RegExp(r'_([a-z])'),
    (match) => match[1]!.toUpperCase(),
  );
}
