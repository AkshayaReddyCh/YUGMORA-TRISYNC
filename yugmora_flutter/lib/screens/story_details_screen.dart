// Serverpod's Flutter widgets still use this Material library.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../catalog/catalog.dart';
import '../catalog/jagathi_demo_repository.dart';

import '../jagathi_shell.dart';
import '../jagathi_theme.dart';
import '../widgets/browse_layout.dart';
import '../widgets/story_labels.dart';

class StoryDetailsScreen extends StatefulWidget {
  const StoryDetailsScreen({
    super.key,
    required this.loadStory,
    this.demo = false,
    this.appState,
  });

  final Future<CatalogStoryDetail> Function() loadStory;
  final bool demo;
  final JagathiPrototypeState? appState;

  @override
  State<StoryDetailsScreen> createState() => _StoryDetailsScreenState();
}

class _StoryDetailsScreenState extends State<StoryDetailsScreen> {
  bool _playingPreview = false;
  String? _aiNote;
  String _selectedLanguage = 'en';

  Future<void> _toggleSave(CatalogStory story) async {
    final id = story.id;
    final state = widget.appState;
    if (id == null || state == null) return;
    try {
      final saved = await state.toggleSavedStory(id);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              saved ? 'Saved to your reading list.' : 'Removed from saved.',
            ),
          ),
        );
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Sign in on the Account tab to save live stories.'),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = widget.appState;
    return BrowseLayout(
      maxWidth: 680,
      children: [
        if (widget.demo) ...[
          const DemoContentLabel(),
          const SizedBox(height: JagathiSpace.md),
        ],
        BrowseRequest<CatalogStoryDetail>(
          load: widget.loadStory,
          loadingLabel: 'Loading story',
          errorTitle: 'Couldn’t load this story',
          notFoundTitle: 'Story unavailable',
          builder: (context, detail, _) {
            final theme = Theme.of(context);
            final story = detail.story;
            final language = storyLanguageLabel(story.language);
            final sourceCount = detail.sources.length;
            final demoPlace = story.id != null && story.id!.startsWith('demo-')
                ? allDemoPlaces().cast<CatalogPlace?>().firstWhere(
                    (p) => p?.id == placeIdForDemoStory(story.id!),
                    orElse: () => null,
                  )
                : null;
            final isSaved =
                story.id != null && (state?.isSaved(story.id!) ?? false);

            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (demoPlace?.photo case final photo?) ...[
                  ClipRRect(
                    borderRadius: BorderRadius.circular(JagathiRadius.card),
                    child: AspectRatio(
                      aspectRatio: 16 / 9,
                      child: Image.asset(
                        photo.asset,
                        fit: BoxFit.cover,
                        semanticLabel: demoPlace!.name,
                      ),
                    ),
                  ),
                  const SizedBox(height: JagathiSpace.lg),
                ],
                BrowseHeading(story.title),
                const SizedBox(height: JagathiSpace.md),
                StoryLabels(story: story),
                if (language.isNotEmpty) ...[
                  const SizedBox(height: JagathiSpace.sm),
                  Text('Original language: $language'),
                ],
                const SizedBox(height: JagathiSpace.lg),
                Wrap(
                  spacing: JagathiSpace.md,
                  runSpacing: JagathiSpace.sm,
                  children: [
                    OutlinedButton.icon(
                      onPressed: () => Navigator.of(context).push<void>(
                        MaterialPageRoute<void>(
                          builder: (_) => JagathiShell(
                            destination: JagathiDestination.discover,
                            detailTitle: 'Provenance',
                            body: _StoryProvenanceScreen(
                              detail: detail,
                              demo: widget.demo,
                            ),
                          ),
                        ),
                      ),
                      icon: const Icon(Icons.source_outlined),
                      label: Text('View provenance ($sourceCount)'),
                    ),
                    if (state != null && story.id != null)
                      FilledButton.tonalIcon(
                        onPressed: () => _toggleSave(story),
                        icon: Icon(
                          isSaved ? Icons.bookmark : Icons.bookmark_border,
                        ),
                        label: Text(isSaved ? 'Saved' : 'Save story'),
                      ),
                  ],
                ),
                const SizedBox(height: JagathiSpace.lg),
                _AudioNarrationCard(
                  playing: _playingPreview,
                  isDemoStory: story.id?.startsWith('demo-') ?? true,
                  onToggle: () =>
                      setState(() => _playingPreview = !_playingPreview),
                ),
                const SizedBox(height: JagathiSpace.lg),
                _AiToolsCard(
                  selectedLanguage: _selectedLanguage,
                  aiNote: _aiNote,
                  onLanguageChanged: (lang) =>
                      setState(() => _selectedLanguage = lang),
                  onSummarize: () {
                    setState(() {
                      _aiNote = story.id?.startsWith('demo-') ?? true
                          ? 'Sample summary preview: ${story.content}'
                          : 'Live AI summary requires an authenticated session via Gnani Evon.';
                    });
                  },
                  onTranslate: () {
                    setState(() {
                      _aiNote = story.id?.startsWith('demo-') ?? true
                          ? 'Sample translation preview ($_selectedLanguage): Live '
                                'multilingual translation uses Gnani Evon on '
                                'published backend stories.'
                          : 'Live translation to $_selectedLanguage uses Gnani Evon.';
                    });
                  },
                ),
                const SizedBox(height: JagathiSpace.xl),
                if (story.content.trim().isNotEmpty)
                  SelectableText(
                    story.content,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      fontSize: 18,
                      height: 30 / 18,
                    ),
                  )
                else
                  const Text('No story text is available.'),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _AudioNarrationCard extends StatelessWidget {
  const _AudioNarrationCard({
    required this.playing,
    required this.isDemoStory,
    required this.onToggle,
  });

  final bool playing;
  final bool isDemoStory;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(JagathiSpace.lg),
        child: Row(
          children: [
            FilledButton.tonal(
              onPressed: onToggle,
              style: FilledButton.styleFrom(
                shape: const CircleBorder(),
                minimumSize: const Size(48, 48),
              ),
              child: Icon(playing ? Icons.pause : Icons.play_arrow),
            ),
            const SizedBox(width: JagathiSpace.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    playing
                        ? 'Narration preview active'
                        : 'Listen to story narration',
                    style: theme.textTheme.titleMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    isDemoStory
                        ? 'Audio preview control (Gnani Timbre TTS streams on live approved stories).'
                        : 'Powered by Gnani Timbre TTS.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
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

class _AiToolsCard extends StatelessWidget {
  const _AiToolsCard({
    required this.selectedLanguage,
    required this.aiNote,
    required this.onLanguageChanged,
    required this.onSummarize,
    required this.onTranslate,
  });

  final String selectedLanguage;
  final String? aiNote;
  final ValueChanged<String> onLanguageChanged;
  final VoidCallback onSummarize;
  final VoidCallback onTranslate;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const langs = {
      'en': 'English',
      'te': 'Telugu',
      'hi': 'Hindi',
      'mr': 'Marathi',
      'kn': 'Kannada',
    };
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(JagathiSpace.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Language & AI study tools', style: theme.textTheme.titleMedium),
            const SizedBox(height: JagathiSpace.sm),
            Wrap(
              spacing: JagathiSpace.sm,
              runSpacing: JagathiSpace.sm,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                OutlinedButton.icon(
                  onPressed: onSummarize,
                  icon: const Icon(Icons.auto_awesome_outlined),
                  label: const Text('Summarize'),
                ),
                DropdownButton<String>(
                  value: selectedLanguage,
                  items: [
                    for (final entry in langs.entries)
                      DropdownMenuItem(
                        value: entry.key,
                        child: Text(entry.value),
                      ),
                  ],
                  onChanged: (value) {
                    if (value != null) onLanguageChanged(value);
                  },
                ),
                FilledButton.tonalIcon(
                  onPressed: onTranslate,
                  icon: const Icon(Icons.translate),
                  label: const Text('Translate'),
                ),
              ],
            ),
            if (aiNote != null) ...[
              const SizedBox(height: JagathiSpace.md),
              Text(
                aiNote!,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _StoryProvenanceScreen extends StatelessWidget {
  const _StoryProvenanceScreen({required this.detail, required this.demo});

  final CatalogStoryDetail detail;
  final bool demo;

  @override
  Widget build(BuildContext context) {
    return BrowseLayout(
      maxWidth: 680,
      children: [
        if (demo) ...[
          const DemoContentLabel(),
          const SizedBox(height: JagathiSpace.md),
        ],
        BrowseHeading(detail.story.title),
        const SizedBox(height: JagathiSpace.md),
        StoryLabels(story: detail.story),
        const SizedBox(height: JagathiSpace.xl),
        BrowseHeading(demo ? 'Demo provenance' : 'Sources', section: true),
        const SizedBox(height: JagathiSpace.md),
        if (demo && detail.sources.isNotEmpty) ...[
          const Text(
            'Background references for this demonstration. They are not verification of illustrative stories.',
          ),
          const SizedBox(height: JagathiSpace.md),
        ],
        if (detail.sources.isEmpty)
          const BrowseMessage(
            title: 'No sources attached',
            description: 'Jagathi has no source records for this story.',
            icon: Icons.source_outlined,
          ),
        for (final source in detail.sources) ...[
          _SourceCard(source: source),
          const SizedBox(height: JagathiSpace.md),
        ],
      ],
    );
  }
}

class _SourceCard extends StatelessWidget {
  const _SourceCard({required this.source});

  final CatalogSource source;

  String get _sourceType => switch (source.type) {
    SourceKind.book => 'Book',
    SourceKind.archive => 'Archive',
    SourceKind.wikimedia => 'Wikimedia',
    SourceKind.newsArticle => 'News article',
    SourceKind.officialRecord => 'Official record',
    SourceKind.oralInterview => 'Oral interview',
    SourceKind.web => 'Web source',
    SourceKind.other => 'Other source',
  };

  Future<void> _copyLink(BuildContext context, String url) async {
    var message = 'Source link copied.';
    try {
      await Clipboard.setData(ClipboardData(text: url));
    } on PlatformException {
      message = 'Couldn’t copy the link. You can select it directly.';
    }
    if (context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final author = source.authorOrPublisher?.trim() ?? '';
    final excerpt = source.excerpt?.trim() ?? '';
    final license = source.licenseNote?.trim() ?? '';
    final url = source.url?.trim() ?? '';
    final attachment = source.attachmentName;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(JagathiSpace.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SelectableText(source.title, style: theme.textTheme.titleMedium),
            const SizedBox(height: JagathiSpace.xs),
            Text(
              _sourceType,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            if (author.isNotEmpty) ...[
              const SizedBox(height: JagathiSpace.xs),
              SelectableText('Author or publisher: $author'),
            ],
            if (excerpt.isNotEmpty) ...[
              const SizedBox(height: JagathiSpace.md),
              SelectableText(excerpt, style: theme.textTheme.bodyLarge),
            ],
            if (license.isNotEmpty) ...[
              const SizedBox(height: JagathiSpace.md),
              SelectableText('License: $license'),
            ],
            if (attachment != null && attachment.trim().isNotEmpty) ...[
              const SizedBox(height: JagathiSpace.sm),
              SelectableText('Attachment: $attachment'),
            ],
            if (url.isNotEmpty) ...[
              const SizedBox(height: JagathiSpace.md),
              SelectableText(
                url,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.secondary,
                ),
              ),
              TextButton.icon(
                onPressed: () => _copyLink(context, url),
                icon: const Icon(Icons.copy_outlined),
                label: const Text('Copy source link'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
