import 'catalog.dart';

const demoAreas = [
  BrowseLocation(
    point: GeoPoint(17.6297, 78.4814),
    locality: 'Medchal',
    state: 'Telangana',
    isTelangana: true,
    manual: true,
  ),
  BrowseLocation(
    point: GeoPoint(17.5951, 78.5744),
    locality: 'Shamirpet',
    state: 'Telangana',
    isTelangana: true,
    manual: true,
  ),
  BrowseLocation(
    point: GeoPoint(17.5285, 78.6851),
    locality: 'Keesaragutta',
    state: 'Telangana',
    isTelangana: true,
    manual: true,
  ),
  BrowseLocation(
    point: GeoPoint(17.3850, 78.4867),
    city: 'Hyderabad',
    state: 'Telangana',
    isTelangana: true,
    manual: true,
  ),
];

/// A local, read-only catalogue with its own identifiers and no API DTOs.
class DemonstrationCatalog implements DiscoveryCatalog {
  const DemonstrationCatalog();

  @override
  Future<CatalogPage<CatalogPlace>> discover(DiscoverQuery query) async {
    final location = query.location;
    if (location == null || !location.isTelangana) {
      return _page([], query.offset);
    }

    final search = query.search?.trim().toLowerCase() ?? '';
    final nearby = <({CatalogPlace place, double distance})>[];
    for (final site in _sites) {
      final place = site.place;
      if (query.category != null && query.category != place.demoCategory) {
        continue;
      }
      if (search.isNotEmpty &&
          !'${place.name} ${place.address} ${place.category} ${place.description}'
              .toLowerCase()
              .contains(search)) {
        continue;
      }
      final distance = location.point.distanceTo(place.point);
      if (distance <= query.radiusKm) {
        nearby.add((place: place, distance: distance));
      }
    }
    nearby.sort((a, b) => a.distance.compareTo(b.distance));
    return _page(nearby.map((entry) => entry.place).toList(), query.offset);
  }

  @override
  Future<CatalogPlace> place(String id) async => _site(id).place;

  @override
  Future<CatalogPage<CatalogStory>> stories(String placeId, int offset) async =>
      _page(
        _site(placeId).stories.map((detail) => detail.story).toList(),
        offset,
      );

  @override
  Future<CatalogStoryDetail> story(String id) async {
    for (final site in _sites) {
      for (final detail in site.stories) {
        if (detail.story.id == id) return detail;
      }
    }
    throw const CatalogNotFound();
  }

  _DemoSite _site(String id) {
    for (final site in _sites) {
      if (site.place.id == id) return site;
    }
    throw const CatalogNotFound();
  }

  CatalogPage<T> _page<T>(List<T> items, int offset) => CatalogPage(
    items: items.skip(offset).take(catalogPageSize).toList(growable: false),
    totalCount: items.length,
    offset: offset,
    limit: catalogPageSize,
  );
}

class _DemoSite {
  const _DemoSite(this.place, this.stories);

  final CatalogPlace place;
  final List<CatalogStoryDetail> stories;
}

CatalogStoryDetail _example(
  String id,
  String title,
  StoryKind kind,
  String text, [
  List<CatalogSource> sources = const [],
]) => CatalogStoryDetail(
  CatalogStory(
    id: id,
    title: title,
    content: text,
    category: kind,
    language: 'en',
  ),
  sources,
);

const _districtTourism = CatalogSource(
  title: 'Medchal–Malkajgiri destinations',
  type: SourceKind.officialRecord,
  authorOrPublisher: 'Telangana Tourism',
  url: 'https://www.tourism.telangana.gov.in/destinations/medchal-malkajgiri',
);
const _monumentsListing = CatalogSource(
  title: 'The Qutb Shahi Monuments of Hyderabad — Tentative List',
  type: SourceKind.officialRecord,
  authorOrPublisher: 'UNESCO World Heritage Centre',
  url: 'https://whc.unesco.org/en/tentativelists/5573/',
);

final _sites = [
  _DemoSite(
    const CatalogPlace(
      id: 'demo-kandlakoya',
      name: 'Kandlakoya Oxygen Park',
      address: 'Kandlakoya, Medchal, Telangana',
      description:
          'An urban forest park in the Kandlakoya forest block near Medchal.',
      category: 'Local heritage',
      demoCategory: DemoCategory.localHeritage,
      point: GeoPoint(17.60467, 78.49205),
    ),
    [
      _example(
        'demo-kandlakoya-forest',
        'A forest beside the highway',
        StoryKind.livingCulture,
        'The Telangana forest evaluation describes the site as an urban lung space developed in the Kandlakoya forest block. The forest trails show a different side of a neighbourhood usually seen from the highway.',
        const [
          CatalogSource(
            title: 'Telangana CAMPA evaluation report',
            type: SourceKind.officialRecord,
            authorOrPublisher: 'Telangana CAMPA',
            url:
                'https://tgcampa.telangana.gov.in/IORA%20REPORTS/THIRD%20PARTY%20CAMPA%20EVALUATION%202018-19%20REPORT.pdf#page=69',
          ),
        ],
      ),
      _example(
        'demo-kandlakoya-memory',
        'A different way home',
        StoryKind.personalMemory,
        'Fictional memory prompt: imagine a resident replacing a familiar roadside shortcut with a walk under trees. Which sound would mark the moment they left the highway behind? This is a writing example, not a collected testimony.',
      ),
    ],
  ),
  _DemoSite(
    const CatalogPlace(
      id: 'demo-shamirpet',
      name: 'Shamirpet Lake',
      address: 'Shamirpet, Medchal–Malkajgiri, Telangana',
      description:
          'An artificial lake also known as Pedda Cheruvu, near Jawahar Deer Park.',
      category: 'Local heritage',
      demoCategory: DemoCategory.localHeritage,
      point: GeoPoint(17.610, 78.563),
      photo: PlacePhoto(
        'assets/demo/shamirpet.jpg',
        'J.M.Garg · CC BY 3.0',
        'https://commons.wikimedia.org/wiki/File:Shamirpet_Lake_near_Hyderabad_W_IMG_7626.jpg',
        'https://creativecommons.org/licenses/by/3.0/',
      ),
    ),
    [
      _example(
        'demo-shamirpet-water',
        'Pedda Cheruvu and the reservoir',
        StoryKind.history,
        'Telangana Tourism identifies Pedda Cheruvu as another name for Shamirpet Lake and describes it as artificial. The reservoir offers a way to read the landscape through the relationship between water, settlement and open space.',
        const [_districtTourism],
      ),
      _example(
        'demo-shamirpet-memory',
        'The shoreline after rain',
        StoryKind.personalMemory,
        'Fictional memory prompt: imagine two neighbours remembering the same shoreline on different monsoon evenings. What details would each choose to preserve? No real resident supplied this example.',
      ),
    ],
  ),
  _DemoSite(
    const CatalogPlace(
      id: 'demo-keesaragutta',
      name: 'Keesaragutta Temple',
      address: 'Keesara, Medchal–Malkajgiri, Telangana',
      description: 'The hilltop Sri Ramalingeswara Swamy Temple at Keesara.',
      category: 'Temple',
      demoCategory: DemoCategory.temples,
      point: GeoPoint(17.5285, 78.6851),
      photo: PlacePhoto(
        'assets/demo/keesaragutta.jpg',
        'J.M.Garg · CC BY 3.0',
        'https://commons.wikimedia.org/wiki/File:Temple_at_Keesaragutta,_AP_W_IMG_9127.jpg',
        'https://creativecommons.org/licenses/by/3.0/',
      ),
    ),
    [
      _example(
        'demo-keesara-tradition',
        'The hill and its temple tradition',
        StoryKind.livingCulture,
        'The hill at Keesara is home to Sri Ramalingeswara Swamy Temple. The pilgrimage setting is a reminder that a heritage site can still be a place of active worship. Follow local rules about photography and access.',
        const [_districtTourism],
      ),
      _example(
        'demo-keesara-legend',
        'A story told about the lingams',
        StoryKind.localLegend,
        'A tradition retold by Telangana Tourism connects the hill with Rama and Hanuman bringing lingams from Varanasi. The account belongs to religious tradition and is presented as folklore here.',
        const [_districtTourism],
      ),
    ],
  ),
  _DemoSite(
    const CatalogPlace(
      id: 'demo-bansilalpet',
      name: 'Bansilalpet Stepwell',
      address: 'Bansilalpet, Secunderabad, Telangana',
      description:
          'A restored neighbourhood stepwell with stepped access down into its basin.',
      category: 'Local heritage',
      demoCategory: DemoCategory.localHeritage,
      point: GeoPoint(17.43061, 78.49302),
      photo: PlacePhoto(
        'assets/demo/bansilalpet.jpg',
        'Kasyap · CC0 1.0',
        'https://commons.wikimedia.org/wiki/File:Stepwell_in_Bansilalpet.jpg',
        'https://creativecommons.org/publicdomain/zero/1.0/',
      ),
    ),
    [
      _example(
        'demo-stepwell-restoration',
        'Making a water structure visible again',
        StoryKind.history,
        'The restoration of this Secunderabad stepwell brought a neighbourhood water structure back into view. Its descending stairs give a visitor a way to see how a stepwell makes changing water levels accessible.',
        const [
          CatalogSource(
            title: 'Restoration of Bansilalpet well commences',
            type: SourceKind.newsArticle,
            authorOrPublisher: 'Telangana Today',
            url:
                'https://telanganatoday.com/hyderabad-restoration-of-bansilalpet-well-commences',
          ),
        ],
      ),
      _example(
        'demo-stepwell-memory',
        'What the steps could remember',
        StoryKind.communityStory,
        'Fictional workshop prompt: ask neighbours what they remember about public water in their street. Compare the memories before drawing any conclusions. This entry illustrates a community-story format and contains no interview.',
      ),
    ],
  ),
  _DemoSite(
    const CatalogPlace(
      id: 'demo-golconda',
      name: 'Golconda Fort',
      address: 'Golconda, Hyderabad, Telangana',
      description:
          'A hill fortress associated with the Qutb Shahi rulers of Golconda.',
      category: 'Fort',
      demoCategory: DemoCategory.forts,
      point: GeoPoint(17.383, 78.401),
      photo: PlacePhoto(
        'assets/demo/golconda.jpg',
        'Apar Singh Bataan · CC BY-SA 3.0',
        'https://commons.wikimedia.org/wiki/File:Golconda_Fort,_Hyderabad.jpg',
        'https://creativecommons.org/licenses/by-sa/3.0/',
      ),
    ),
    [
      _example(
        'demo-golconda-fortress',
        'A capital built into a hill',
        StoryKind.history,
        'UNESCO’s tentative-list description places residences, court buildings and water structures within Golconda’s fortifications. The enclosure held many of the functions of a capital city.',
        const [_monumentsListing],
      ),
      _example(
        'demo-golconda-memory',
        'A walk from gate to rampart',
        StoryKind.personalMemory,
        'Fictional memory prompt: record how a climb changes the view of a city. The exercise models the kind of short visitor recollection Jagathi could hold; it is not an account from an actual visitor.',
      ),
    ],
  ),
  _DemoSite(
    const CatalogPlace(
      id: 'demo-tombs',
      name: 'Qutb Shahi Tombs',
      address: 'Ibrahim Bagh, Hyderabad, Telangana',
      description:
          'A funerary complex associated with the Qutb Shahi dynasty near Golconda.',
      category: 'Monument',
      demoCategory: DemoCategory.monuments,
      point: GeoPoint(17.3949, 78.397),
      photo: PlacePhoto(
        'assets/demo/tombs.jpg',
        'Donvikro · CC BY-SA 4.0',
        'https://commons.wikimedia.org/wiki/File:Qutb_Shahi_Tombs_Hyderabad.jpg',
        'https://creativecommons.org/licenses/by-sa/4.0/',
      ),
    ),
    [
      _example(
        'demo-tombs-dynasty',
        'The dynasty’s burial garden',
        StoryKind.history,
        'The Qutb Shahi Tombs form part of India’s tentative World Heritage submission alongside Golconda and Charminar. The tombs offer another view of the dynasty through its burial architecture.',
        const [_monumentsListing],
      ),
      _example(
        'demo-tombs-observation',
        'Reading the garden paths',
        StoryKind.livingCulture,
        'Illustrative observation exercise: note the shift from open paths to shaded edges while walking through a garden monument. A visitor observation can describe the place today without making a claim about its original use.',
      ),
    ],
  ),
  _DemoSite(
    const CatalogPlace(
      id: 'demo-charminar',
      name: 'Charminar',
      address: 'Old City, Hyderabad, Telangana',
      description:
          'Hyderabad’s four-minaret monument at the centre of the Old City.',
      category: 'Monument',
      demoCategory: DemoCategory.monuments,
      point: GeoPoint(17.36163, 78.47467),
      photo: PlacePhoto(
        'assets/demo/charminar.jpg',
        'Gopikrishna Narla · CC BY-SA 3.0',
        'https://commons.wikimedia.org/wiki/File:Charminar-Pride_of_Hyderabad.jpg',
        'https://creativecommons.org/licenses/by-sa/3.0/',
      ),
    ),
    [
      _example(
        'demo-charminar-crossroads',
        'A monument at a crossroads',
        StoryKind.history,
        'Charminar is one of the three Qutb Shahi sites named in India’s tentative World Heritage submission. The four minarets give it a distinctive outline amid the surrounding Old City streets.',
        const [_monumentsListing],
      ),
      _example(
        'demo-charminar-market',
        'Looking out toward the bazaar',
        StoryKind.livingCulture,
        'Illustrative field note: stand back from the monument and consider how shopfronts, walking routes and gathering places shape the experience of the crossroads. This is a prompt for observation rather than a record of a particular event.',
      ),
    ],
  ),
];
