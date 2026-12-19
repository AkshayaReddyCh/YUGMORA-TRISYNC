import 'package:flutter/foundation.dart';
import 'package:yugmora_client/yugmora_client.dart' as client_api;

import 'catalog.dart';
import 'demo_catalog.dart';

enum PrototypeRole {
  explorer('Explorer', 'Discover heritage places, stories & audio'),
  producer('Producer', 'Contribute stories, voice & evidence'),
  moderator('Moderator', 'Review submissions & verify provenance');

  const PrototypeRole(this.label, this.subtitle);
  final String label;
  final String subtitle;
}

enum DemoSubmissionStatus {
  draft('Draft'),
  pending('Pending Review'),
  changesRequested('Changes Requested'),
  approved('Approved'),
  rejected('Rejected');

  const DemoSubmissionStatus(this.label);
  final String label;
}

class SuggestedQuestion {
  const SuggestedQuestion({required this.question, required this.sampleAnswer});

  final String question;
  final String sampleAnswer;
}

class DemoContribution {
  DemoContribution({
    required this.id,
    required this.placeId,
    required this.placeName,
    required this.title,
    required this.narrative,
    required this.category,
    required this.language,
    required this.status,
    required this.evidenceItems,
    required this.updatedAtLabel,
    this.transcriptPreview,
    this.reviewerNote,
    this.credibility = StoryCredibility.pendingReview,
    this.isSample = true,
  });

  final String id;
  final String placeId;
  final String placeName;
  final String title;
  String narrative;
  final StoryKind category;
  final String language;
  DemoSubmissionStatus status;
  final List<String> evidenceItems;
  String updatedAtLabel;
  String? transcriptPreview;
  String? reviewerNote;
  StoryCredibility credibility;
  final bool isSample;
}

class JagathiDemoExtras {
  const JagathiDemoExtras({
    required this.placeId,
    required this.historicalNarrative,
    required this.suggestedQuestions,
    required this.audioDurationLabel,
  });

  final String placeId;
  final String historicalNarrative;
  final List<SuggestedQuestion> suggestedQuestions;
  final String audioDurationLabel;
}

/// Curated, clearly-labelled demonstration extras for the six Indian heritage
/// sites in [DemonstrationCatalog]. Never presented as verified live DB records.
const Map<String, JagathiDemoExtras> demoPlaceExtras = {
  'demo-charminar': JagathiDemoExtras(
    placeId: 'demo-charminar',
    historicalNarrative:
        'Sample narrative: Commissioned in 1591 CE at the crossroads of the '
        'new city of Hyderabad, Charminar anchored the radial avenues of the '
        'Laad Bazaar and Gulzar Houz quarters. Its four limestone-and-granite '
        'minarets rise above double-balconied arches, framing a second-storey '
        'mosque and a bustling living market that has evolved continuously for '
        'more than four centuries.',
    audioDurationLabel: '2 min 15 sec',
    suggestedQuestions: [
      SuggestedQuestion(
        question: 'Why does Charminar have four minarets?',
        sampleAnswer:
            'Sample answer: Architectural accounts commonly associate the four '
            'minarets and cardinal arches with the four directions of the '
            'original planned city grid of Hyderabad.',
      ),
      SuggestedQuestion(
        question: 'What living traditions surround the monument today?',
        sampleAnswer:
            'Sample answer: Surrounding lanes such as Laad Bazaar remain active '
            'centres for lac bangles, pearls, attar perfumers, and evening '
            'Irani tea houses.',
      ),
    ],
  ),
  'demo-golconda': JagathiDemoExtras(
    placeId: 'demo-golconda',
    historicalNarrative:
        'Sample narrative: Perched on a granite hill west of Hyderabad, '
        'Golconda grew from a Kakatiya mud fortification into the fortified '
        'citadel of the Qutb Shahi dynasty in the 16th century. Concentric '
        'ramparts, water-lifting Persian wheels, and terraced royal pavilions '
        'connected the lower town to the Bala Hissar summit.',
    audioDurationLabel: '2 min 40 sec',
    suggestedQuestions: [
      SuggestedQuestion(
        question: 'How does the Bala Hissar acoustic clap work?',
        sampleAnswer:
            'Sample answer: A handclap under the Fateh Darwaza portico dome '
            'reflects upward along the stone corridor and is audible near the '
            'Bala Hissar pavilion high on the hill.',
      ),
      SuggestedQuestion(
        question: 'How did the fort store water at the summit?',
        sampleAnswer:
            'Sample answer: Terracotta conduits and multi-stage Persian-wheel '
            'lifts raised water from lower reservoirs into stone cisterns near '
            'the upper citadel.',
      ),
    ],
  ),
  'demo-qutb-shahi-tombs': JagathiDemoExtras(
    placeId: 'demo-qutb-shahi-tombs',
    historicalNarrative:
        'Sample narrative: Set in the Ibrahim Bagh gardens northwest of '
        'Golconda, the Qutb Shahi Tombs preserve a rare dynastic necropolis '
        'with domed mausolea, mortuary baths, and stepwells. Recent conservation '
        'work has stabilized lime-mortar stucco ornament and restored historic '
        'water channels across the complex.',
    audioDurationLabel: '1 min 55 sec',
    suggestedQuestions: [
      SuggestedQuestion(
        question: 'What architectural style defines these tombs?',
        sampleAnswer:
            'Sample answer: They blend Deccani, Persian, and Bahmani forms, '
            'characterized by bulbous domes, pointed arches, and carved lime '
            'stucco medallions.',
      ),
    ],
  ),
  'demo-bansilalpet': JagathiDemoExtras(
    placeId: 'demo-bansilalpet',
    historicalNarrative:
        'Sample narrative: Built in the early 20th century to supply clean '
        'drinking water to the Bansilalpet neighbourhood in Secunderabad, this '
        'six-level stone stepwell fell into disuse and was buried under '
        'decades of debris before community-backed heritage restoration '
        'uncovered its carved galleries and spring-fed basin.',
    audioDurationLabel: '1 min 45 sec',
    suggestedQuestions: [
      SuggestedQuestion(
        question: 'How was the Bansilalpet stepwell rediscovered?',
        sampleAnswer:
            'Sample answer: Following archival leads and local memory, '
            'conservation teams cleared over two thousand tonnes of silt and '
            'rubble to expose the original stone steps.',
      ),
    ],
  ),
  'demo-keesaragutta': JagathiDemoExtras(
    placeId: 'demo-keesaragutta',
    historicalNarrative:
        'Sample narrative: Rising above the granite outcrops northeast of '
        'Hyderabad, Keesaragutta combines a living Shaivite hilltop shrine '
        'with early medieval Vishnukundin-era brick foundations, hero stones, '
        'and fortifications scattered across the surrounding boulders.',
    audioDurationLabel: '2 min 05 sec',
    suggestedQuestions: [
      SuggestedQuestion(
        question: 'What archaeological remains lie near the hilltop shrine?',
        sampleAnswer:
            'Sample answer: Excavations along the ridge uncovered early '
            'medieval brick structures, fortification walls, and water tanks.',
      ),
    ],
  ),
  'demo-shamirpet': JagathiDemoExtras(
    placeId: 'demo-shamirpet',
    historicalNarrative:
        'Sample narrative: Created as an artificial irrigation tank north of '
        'Hyderabad, Shamirpet Lake anchors a semi-urban watershed of rocky '
        'bunds, migratory bird habitats, and lakeside shrines shared by '
        'nearby farming and weekend communities.',
    audioDurationLabel: '1 min 30 sec',
    suggestedQuestions: [
      SuggestedQuestion(
        question: 'Why are Telangana bund lakes culturally important?',
        sampleAnswer:
            'Sample answer: Historic chain-tank bunds sustained agriculture '
            'while hosting seasonal festivals and local ecological traditions.',
      ),
    ],
  ),
};

class JagathiPrototypeState extends ChangeNotifier {
  JagathiPrototypeState({this.api}) {
    _seedInitialDemoState();
  }

  final client_api.Client? api;

  bool usingDemoFallback = false;
  PrototypeRole activeRole = PrototypeRole.explorer;
  Set<String> authorizedServerRoles = const {};
  String preferredLanguage = 'en';
  String profileBio =
      'Cultural explorer documenting Deccan architecture and oral traditions.';

  final Set<String> _savedStoryIds = {'demo-charminar-1', 'demo-bansilalpet-1'};
  final List<DemoContribution> _contributions = [];

  List<DemoContribution> get contributions => List.unmodifiable(_contributions);

  List<DemoContribution> get pendingModerationQueue => _contributions
      .where(
        (c) =>
            c.status == DemoSubmissionStatus.pending ||
            c.status == DemoSubmissionStatus.changesRequested,
      )
      .toList(growable: false);

  List<DemoContribution> get moderationHistory => _contributions
      .where(
        (c) =>
            c.status == DemoSubmissionStatus.approved ||
            c.status == DemoSubmissionStatus.rejected,
      )
      .toList(growable: false);

  Set<String> get savedStoryIds => Set.unmodifiable(_savedStoryIds);

  bool isSaved(String storyId) => _savedStoryIds.contains(storyId);

  void markDemoFallback(bool value) {
    if (usingDemoFallback == value) return;
    usingDemoFallback = value;
    notifyListeners();
  }

  void setPreviewRole(PrototypeRole role) {
    activeRole = role;
    notifyListeners();
  }

  void updateLocalProfile({required String language, required String bio}) {
    preferredLanguage = language;
    profileBio = bio;
    notifyListeners();
  }

  Future<bool> toggleSavedStory(String storyId) async {
    final wasSaved = _savedStoryIds.contains(storyId);
    final intId = int.tryParse(storyId);
    if (intId != null && intId > 0 && api != null) {
      try {
        if (wasSaved) {
          await api!.savedStory.unsaveStory(intId);
        } else {
          await api!.savedStory.saveStory(intId);
        }
      } catch (_) {
        // Re-throw so UI reports real server failure (e.g. unauthenticated).
        rethrow;
      }
    }

    if (wasSaved) {
      _savedStoryIds.remove(storyId);
    } else {
      _savedStoryIds.add(storyId);
    }
    notifyListeners();
    return !wasSaved;
  }

  void addDemoContribution({
    required String placeId,
    required String placeName,
    required String title,
    required String narrative,
    required StoryKind category,
    required String language,
    required List<String> evidenceItems,
    required bool submitNow,
    String? transcriptPreview,
  }) {
    final item = DemoContribution(
      id: 'demo-contrib-${DateTime.now().millisecondsSinceEpoch}',
      placeId: placeId,
      placeName: placeName,
      title: title,
      narrative: narrative,
      category: category,
      language: language,
      status: submitNow
          ? DemoSubmissionStatus.pending
          : DemoSubmissionStatus.draft,
      evidenceItems: evidenceItems,
      updatedAtLabel: 'Just now',
      transcriptPreview: transcriptPreview,
      isSample: true,
    );
    _contributions.insert(0, item);
    notifyListeners();
  }

  void moderateDemoContribution(
    String id, {
    required DemoSubmissionStatus status,
    required StoryCredibility credibility,
    String? note,
  }) {
    final index = _contributions.indexWhere((c) => c.id == id);
    if (index == -1) return;
    final item = _contributions[index];
    item.status = status;
    item.credibility = credibility;
    item.reviewerNote = note;
    item.updatedAtLabel = 'Reviewed just now';
    notifyListeners();
  }

  void _seedInitialDemoState() {
    _contributions.addAll([
      DemoContribution(
        id: 'demo-contrib-101',
        placeId: 'demo-bansilalpet',
        placeName: 'Bansilalpet Stepwell',
        title: 'Neighbourhood water-fetching memories from the 1960s',
        narrative:
            'Sample contribution: Elders recall morning queues along the upper '
            'stone landings before municipal tap lines reached every lane in '
            'Bansilalpet.',
        category: StoryKind.personalMemory,
        language: 'te',
        status: DemoSubmissionStatus.pending,
        evidenceItems: [
          'Audio interview excerpt (2m 10s WAV)',
          'Family photograph (1968)',
        ],
        transcriptPreview:
            'Sample transcript: "Every morning before sunrise, women from '
            'three lanes gathered at the east steps with brass pots."',
        updatedAtLabel: 'Submitted 2h ago',
      ),
      DemoContribution(
        id: 'demo-contrib-102',
        placeId: 'demo-golconda',
        placeName: 'Golconda Fort',
        title: 'Terracotta water-conduit survey near Rani Mahal',
        narrative:
            'Sample contribution: Field notes documenting exposed glazed clay '
            'pipes embedded in the masonry wall linking the cisterns above '
            'Rani Mahal.',
        category: StoryKind.history,
        language: 'en',
        status: DemoSubmissionStatus.changesRequested,
        evidenceItems: ['Archival survey citation', '3 site photos'],
        reviewerNote:
            'Please add page reference or archive catalog identifier for the '
            'survey report.',
        updatedAtLabel: 'Changes requested yesterday',
      ),
      DemoContribution(
        id: 'demo-contrib-103',
        placeId: 'demo-charminar',
        placeName: 'Charminar',
        title: 'Evening lac-bangle craft guilds of Laad Bazaar',
        narrative:
            'Sample contribution: Third-generation bangle makers describe how '
            'heated lac coils are shaped and inlaid with glass stones after '
            'dusk.',
        category: StoryKind.livingCulture,
        language: 'hi',
        status: DemoSubmissionStatus.approved,
        credibility: StoryCredibility.communityCorroborated,
        evidenceItems: ['Workshop audio recording', '2 craft photographs'],
        reviewerNote: 'Approved with community corroborated label.',
        updatedAtLabel: 'Approved 3 days ago',
      ),
    ]);
  }
}

/// Returns all six featured demonstration sites without requiring a GPS fix.
List<CatalogPlace> allDemoPlaces() => const [
  CatalogPlace(
    id: 'demo-charminar',
    name: 'Charminar',
    description:
        '1591 monument and mosque anchoring the historic market lanes of old Hyderabad.',
    address: 'Charminar Road, Ghansi Bazaar, Hyderabad, Telangana',
    category: 'Monument',
    demoCategory: DemoCategory.monuments,
    point: GeoPoint(17.3616, 78.4747),
    photo: PlacePhoto(
      'assets/demo/charminar.jpg',
      'Sample heritage archive image',
      'https://commons.wikimedia.org/wiki/File:Charminar_Hyderabad_1.jpg',
      'https://creativecommons.org/licenses/by-sa/4.0/',
    ),
  ),
  CatalogPlace(
    id: 'demo-golconda',
    name: 'Golconda Fort',
    description:
        'Granite citadel and fortified royal capital of the Qutb Shahi sultanate.',
    address: 'Khair Complex, Ibrahim Bagh, Hyderabad, Telangana',
    category: 'Fort',
    demoCategory: DemoCategory.forts,
    point: GeoPoint(17.3833, 78.4011),
    photo: PlacePhoto(
      'assets/demo/golconda.jpg',
      'Sample heritage archive image',
      'https://commons.wikimedia.org/wiki/File:Golconda_Fort_001.jpg',
      'https://creativecommons.org/licenses/by-sa/4.0/',
    ),
  ),
  CatalogPlace(
    id: 'demo-qutb-shahi-tombs',
    name: 'Qutb Shahi Tombs',
    description:
        'Domed mausolea, mortuary baths, and stepwells in the Ibrahim Bagh necropolis.',
    address: 'Ibrahim Bagh, near Golconda Fort, Hyderabad, Telangana',
    category: 'Monument',
    demoCategory: DemoCategory.monuments,
    point: GeoPoint(17.3949, 78.3964),
    photo: PlacePhoto(
      'assets/demo/tombs.jpg',
      'Sample heritage archive image',
      'https://commons.wikimedia.org/wiki/File:Qutb_Shahi_Tombs_Hyderabad.jpg',
      'https://creativecommons.org/licenses/by-sa/4.0/',
    ),
  ),
  CatalogPlace(
    id: 'demo-bansilalpet',
    name: 'Bansilalpet Stepwell',
    description:
        'Restored six-level stone stepwell and community water landmark in Secunderabad.',
    address: 'Bansilalpet, Secunderabad, Hyderabad, Telangana',
    category: 'Stepwell',
    demoCategory: DemoCategory.localHeritage,
    point: GeoPoint(17.4281, 78.4932),
    photo: PlacePhoto(
      'assets/demo/bansilalpet.jpg',
      'Sample heritage archive image',
      'https://commons.wikimedia.org/wiki/File:Bansilalpet_Stepwell_01.jpg',
      'https://creativecommons.org/licenses/by-sa/4.0/',
    ),
  ),
  CatalogPlace(
    id: 'demo-keesaragutta',
    name: 'Keesaragutta Temple',
    description:
        'Hilltop Shaivite shrine surrounded by early medieval brick foundations and boulders.',
    address: 'Keesaragutta Hill, Medchal-Malkajgiri, Telangana',
    category: 'Temple',
    demoCategory: DemoCategory.temples,
    point: GeoPoint(17.5285, 78.6851),
    photo: PlacePhoto(
      'assets/demo/keesaragutta.jpg',
      'Sample heritage archive image',
      'https://commons.wikimedia.org/wiki/File:Keesaragutta_Temple.jpg',
      'https://creativecommons.org/licenses/by-sa/4.0/',
    ),
  ),
  CatalogPlace(
    id: 'demo-shamirpet',
    name: 'Shamirpet Lake & Bund',
    description:
        'Historic irrigation tank, rocky bund, and community shoreline north of Hyderabad.',
    address: 'Shamirpet, Medchal-Malkajgiri, Telangana',
    category: 'Local heritage',
    demoCategory: DemoCategory.localHeritage,
    point: GeoPoint(17.5951, 78.5744),
    photo: PlacePhoto(
      'assets/demo/shamirpet.jpg',
      'Sample heritage archive image',
      'https://commons.wikimedia.org/wiki/File:Shamirpet_Lake.jpg',
      'https://creativecommons.org/licenses/by-sa/4.0/',
    ),
  ),
];

/// Featured demo stories across the heritage sites for immediate discovery & saved lists.
List<CatalogStory> allDemoFeaturedStories() => const [
  CatalogStory(
    id: 'demo-charminar-1',
    title: 'Four Arches at the Crossroads of a Planned City',
    content:
        'Sample story: Built in 1591 CE, Charminar anchored the radial avenues '
        'of Hyderabad, linking Laad Bazaar and Gulzar Houz around a central '
        'stone plaza.',
    category: StoryKind.history,
    language: 'en',
    credibility: StoryCredibility.documentedHistory,
  ),
  CatalogStory(
    id: 'demo-golconda-1',
    title: 'The Acoustic Portico of Fateh Darwaza',
    content:
        'Sample story: Visitors still test the dome beneath Fateh Darwaza '
        'where a single clap carries up the granite slope toward Bala Hissar.',
    category: StoryKind.livingCulture,
    language: 'te',
    credibility: StoryCredibility.communityCorroborated,
  ),
  CatalogStory(
    id: 'demo-bansilalpet-1',
    title: 'Uncovering Six Levels of Carved Stone',
    content:
        'Sample story: Residents and conservation teams cleared decades of '
        'debris to reveal the submerged stone galleries and spring chamber.',
    category: StoryKind.communityStory,
    language: 'en',
    credibility: StoryCredibility.communityCorroborated,
  ),
  CatalogStory(
    id: 'demo-keesaragutta-1',
    title: 'Legend of the Hundred Lingams on the Ridge',
    content:
        'Sample story: Oral tradition links the boulder-strewn ridge to '
        'pilgrimages and ancient hilltop shrines.',
    category: StoryKind.localLegend,
    language: 'te',
    credibility: StoryCredibility.localLegend,
  ),
];

String placeIdForDemoStory(String storyId) {
  if (storyId.startsWith('demo-charminar')) return 'demo-charminar';
  if (storyId.startsWith('demo-golconda')) return 'demo-golconda';
  if (storyId.startsWith('demo-qutb')) return 'demo-qutb-shahi-tombs';
  if (storyId.startsWith('demo-bansilalpet')) return 'demo-bansilalpet';
  if (storyId.startsWith('demo-keesaragutta')) return 'demo-keesaragutta';
  if (storyId.startsWith('demo-shamirpet')) return 'demo-shamirpet';
  return 'demo-charminar';
}
