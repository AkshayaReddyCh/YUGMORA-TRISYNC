import 'dart:math' as math;

const catalogPageSize = 20;

enum CatalogMode { live, demo }

enum StoryKind {
  history,
  personalMemory,
  communityStory,
  localLegend,
  livingCulture,
}

enum StoryCredibility {
  documentedHistory,
  communityCorroborated,
  personalMemory,
  localLegend,
  pendingReview,
  disputed,
}

enum SourceKind {
  book,
  archive,
  wikimedia,
  newsArticle,
  officialRecord,
  oralInterview,
  web,
  other,
}

enum DemoCategory {
  temples('Temples'),
  forts('Forts'),
  monuments('Monuments'),
  localHeritage('Local heritage');

  const DemoCategory(this.label);
  final String label;
}

class GeoPoint {
  const GeoPoint(this.latitude, this.longitude);

  final double latitude;
  final double longitude;

  double distanceTo(GeoPoint other) {
    const radians = math.pi / 180;
    final dLat = (other.latitude - latitude) * radians;
    final dLon = (other.longitude - longitude) * radians;
    final latArc = math.sin(dLat / 2);
    final lonArc = math.sin(dLon / 2);
    final arc =
        latArc * latArc +
        math.cos(latitude * radians) *
            math.cos(other.latitude * radians) *
            lonArc *
            lonArc;
    return 12742 * math.asin(math.sqrt(arc.clamp(0, 1)));
  }
}

class BrowseLocation {
  const BrowseLocation({
    required this.point,
    this.locality,
    this.city,
    this.state,
    this.isTelangana = false,
    this.manual = false,
  });

  final GeoPoint point;
  final String? locality;
  final String? city;
  final String? state;
  final bool isTelangana;
  final bool manual;

  String get label {
    final parts = {
      locality,
      city,
      state,
    }.whereType<String>().where((part) => part.isNotEmpty);
    if (parts.isNotEmpty) return parts.join(', ');
    return '${point.latitude.toStringAsFixed(3)}°, ${point.longitude.toStringAsFixed(3)}°';
  }
}

class PlacePhoto {
  const PlacePhoto(this.asset, this.credit, this.sourceUrl, this.licenseUrl);

  final String asset;
  final String credit;
  final String sourceUrl;
  final String licenseUrl;
}

class CatalogPlace {
  const CatalogPlace({
    required this.id,
    required this.name,
    required this.description,
    required this.address,
    required this.category,
    required this.point,
    this.demoCategory,
    this.photo,
  });

  final String? id;
  final String name;
  final String description;
  final String address;
  final String category;
  final GeoPoint point;
  final DemoCategory? demoCategory;
  final PlacePhoto? photo;
}

class CatalogStory {
  const CatalogStory({
    required this.id,
    required this.title,
    required this.content,
    required this.category,
    required this.language,
    this.credibility,
  });

  final String? id;
  final String title;
  final String content;
  final StoryKind category;
  final String language;
  final StoryCredibility? credibility;
}

class CatalogSource {
  const CatalogSource({
    required this.title,
    required this.type,
    this.url,
    this.authorOrPublisher,
    this.excerpt,
    this.licenseNote,
    this.attachmentName,
  });

  final String title;
  final SourceKind type;
  final String? url;
  final String? authorOrPublisher;
  final String? excerpt;
  final String? licenseNote;
  final String? attachmentName;
}

class CatalogStoryDetail {
  const CatalogStoryDetail(this.story, this.sources);

  final CatalogStory story;
  final List<CatalogSource> sources;
}

class CatalogPage<T> {
  const CatalogPage({
    required this.items,
    required this.totalCount,
    required this.offset,
    required this.limit,
  });

  final List<T> items;
  final int totalCount;
  final int offset;
  final int limit;
}

class DiscoverQuery {
  const DiscoverQuery({
    this.offset = 0,
    this.search,
    this.location,
    this.radiusKm = 10,
    this.category,
  });

  final int offset;
  final String? search;
  final BrowseLocation? location;
  final int radiusKm;
  final DemoCategory? category;
}

class CatalogNotFound implements Exception {
  const CatalogNotFound();
}

abstract interface class DiscoveryCatalog {
  Future<CatalogPage<CatalogPlace>> discover(DiscoverQuery query);
  Future<CatalogPlace> place(String id);
  Future<CatalogPage<CatalogStory>> stories(String placeId, int offset);
  Future<CatalogStoryDetail> story(String id);
}
