// Serverpod's Flutter widgets still use this Material library.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../catalog/catalog.dart';
import '../catalog/jagathi_demo_repository.dart';
import '../jagathi_theme.dart';
import '../widgets/browse_layout.dart';

class ProducerDashboardScreen extends StatefulWidget {
  const ProducerDashboardScreen({super.key, required this.appState});

  final JagathiPrototypeState appState;

  @override
  State<ProducerDashboardScreen> createState() =>
      _ProducerDashboardScreenState();
}

class _ProducerDashboardScreenState extends State<ProducerDashboardScreen> {
  final _titleController = TextEditingController();
  final _narrativeController = TextEditingController();
  String _selectedPlaceId = 'demo-charminar';
  StoryKind _selectedCategory = StoryKind.personalMemory;
  String _selectedLanguage = 'en';
  bool _attachPhoto = true;
  bool _attachAudio = false;
  bool _attachDocument = false;
  String? _transcriptNote;

  @override
  void dispose() {
    _titleController.dispose();
    _narrativeController.dispose();
    super.dispose();
  }

  void _simulateVoiceCaptureNote() {
    setState(() {
      _attachAudio = true;
      _transcriptNote =
          'Sample preview: Live voice recording & Gnani Prisma STT '
          '(client.speech.transcribeContributionAudio) activate when signed '
          'in with an uploaded audio asset.';
    });
  }

  void _saveContribution({required bool submitNow}) {
    final title = _titleController.text.trim();
    final narrative = _narrativeController.text.trim();
    if (title.isEmpty || narrative.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Enter both a title and narrative before saving.'),
        ),
      );
      return;
    }

    final place = allDemoPlaces().firstWhere((p) => p.id == _selectedPlaceId);
    final evidence = <String>[
      if (_attachPhoto) 'Sample photograph attachment',
      if (_attachAudio) 'Sample voice recording (WAV)',
      if (_attachDocument) 'Sample archival PDF reference',
    ];

    widget.appState.addDemoContribution(
      placeId: place.id!,
      placeName: place.name,
      title: title,
      narrative: narrative,
      category: _selectedCategory,
      language: _selectedLanguage,
      evidenceItems: evidence,
      submitNow: submitNow,
      transcriptPreview: _transcriptNote,
    );

    _titleController.clear();
    _narrativeController.clear();
    setState(() => _transcriptNote = null);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          submitNow
              ? 'Sample contribution submitted to the Moderator queue.'
              : 'Sample contribution saved as Draft.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final places = allDemoPlaces();

    return ListenableBuilder(
      listenable: widget.appState,
      builder: (context, _) {
        final items = widget.appState.contributions;
        final approvedCount = items
            .where((c) => c.status == DemoSubmissionStatus.approved)
            .length;
        final pendingCount = items
            .where((c) => c.status == DemoSubmissionStatus.pending)
            .length;

        return BrowseLayout(
          children: [
            const BrowseHeading('Producer studio'),
            const SizedBox(height: JagathiSpace.sm),
            const DemoContentLabel(),
            const SizedBox(height: JagathiSpace.lg),
            Wrap(
              spacing: JagathiSpace.md,
              runSpacing: JagathiSpace.md,
              children: [
                _StatChip(label: 'Total submissions', value: '${items.length}'),
                _StatChip(label: 'Pending review', value: '$pendingCount'),
                _StatChip(label: 'Approved', value: '$approvedCount'),
              ],
            ),
            const SizedBox(height: JagathiSpace.xl),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(JagathiSpace.xl),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const BrowseHeading(
                      'New cultural contribution',
                      section: true,
                    ),
                    const SizedBox(height: JagathiSpace.xs),
                    Text(
                      'Preserve oral history, community memory, or archival '
                      'research without overwriting existing records.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: JagathiSpace.lg),
                    DropdownButtonFormField<String>(
                      initialValue: _selectedPlaceId,
                      isExpanded: true,
                      decoration: const InputDecoration(
                        labelText: 'Heritage place',
                        border: OutlineInputBorder(),
                      ),
                      items: [
                        for (final p in places)
                          DropdownMenuItem(value: p.id, child: Text(p.name)),
                      ],
                      onChanged: (v) {
                        if (v != null) setState(() => _selectedPlaceId = v);
                      },
                    ),
                    const SizedBox(height: JagathiSpace.md),
                    TextField(
                      controller: _titleController,
                      decoration: const InputDecoration(
                        labelText: 'Story title',
                        hintText:
                            'e.g. Morning market calls at Gulzar Houz fountain',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: JagathiSpace.md),
                    Wrap(
                      spacing: JagathiSpace.md,
                      runSpacing: JagathiSpace.md,
                      children: [
                        SizedBox(
                          width: 240,
                          child: DropdownButtonFormField<StoryKind>(
                            initialValue: _selectedCategory,
                            isExpanded: true,
                            decoration: const InputDecoration(
                              labelText: 'Category',
                              border: OutlineInputBorder(),
                            ),
                            items: [
                              for (final kind in StoryKind.values)
                                DropdownMenuItem(
                                  value: kind,
                                  child: Text(kind.name),
                                ),
                            ],
                            onChanged: (v) {
                              if (v != null) {
                                setState(() => _selectedCategory = v);
                              }
                            },
                          ),
                        ),
                        SizedBox(
                          width: 200,
                          child: DropdownButtonFormField<String>(
                            initialValue: _selectedLanguage,
                            isExpanded: true,
                            decoration: const InputDecoration(
                              labelText: 'Language',
                              border: OutlineInputBorder(),
                            ),
                            items: const [
                              DropdownMenuItem(
                                value: 'en',
                                child: Text('English (en)'),
                              ),
                              DropdownMenuItem(
                                value: 'te',
                                child: Text('Telugu (te)'),
                              ),
                              DropdownMenuItem(
                                value: 'hi',
                                child: Text('Hindi (hi)'),
                              ),
                              DropdownMenuItem(
                                value: 'mr',
                                child: Text('Marathi (mr)'),
                              ),
                              DropdownMenuItem(
                                value: 'kn',
                                child: Text('Kannada (kn)'),
                              ),
                            ],
                            onChanged: (v) {
                              if (v != null) {
                                setState(() => _selectedLanguage = v);
                              }
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: JagathiSpace.md),
                    TextField(
                      controller: _narrativeController,
                      minLines: 3,
                      maxLines: 5,
                      decoration: const InputDecoration(
                        labelText: 'Narrative / oral memory',
                        hintText:
                            'Share what happened here and how you know it...',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: JagathiSpace.md),
                    Text(
                      'Supporting evidence',
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(height: JagathiSpace.xs),
                    Wrap(
                      spacing: JagathiSpace.sm,
                      runSpacing: JagathiSpace.xs,
                      children: [
                        FilterChip(
                          avatar: const Icon(Icons.photo_outlined, size: 18),
                          label: const Text('Photo'),
                          selected: _attachPhoto,
                          onSelected: (v) => setState(() => _attachPhoto = v),
                        ),
                        FilterChip(
                          avatar: const Icon(Icons.mic_outlined, size: 18),
                          label: const Text('Voice audio'),
                          selected: _attachAudio,
                          onSelected: (v) => setState(() => _attachAudio = v),
                        ),
                        FilterChip(
                          avatar: const Icon(
                            Icons.picture_as_pdf_outlined,
                            size: 18,
                          ),
                          label: const Text('Document / PDF'),
                          selected: _attachDocument,
                          onSelected: (v) =>
                              setState(() => _attachDocument = v),
                        ),
                        ActionChip(
                          avatar: const Icon(Icons.graphic_eq, size: 18),
                          label: const Text('Voice-to-Text (Prisma STT)'),
                          onPressed: _simulateVoiceCaptureNote,
                        ),
                      ],
                    ),
                    if (_transcriptNote != null) ...[
                      const SizedBox(height: JagathiSpace.sm),
                      Text(
                        _transcriptNote!,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                    const SizedBox(height: JagathiSpace.lg),
                    Wrap(
                      spacing: JagathiSpace.md,
                      runSpacing: JagathiSpace.sm,
                      children: [
                        OutlinedButton(
                          onPressed: () => _saveContribution(submitNow: false),
                          child: const Text('Save draft'),
                        ),
                        FilledButton.icon(
                          onPressed: () => _saveContribution(submitNow: true),
                          icon: const Icon(Icons.send_outlined),
                          label: const Text('Submit for moderation'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: JagathiSpace.xxl),
            const BrowseHeading('Submission tracking', section: true),
            const SizedBox(height: JagathiSpace.md),
            for (final item in items) ...[
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(JagathiSpace.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: JagathiSpace.sm,
                        runSpacing: JagathiSpace.xs,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Chip(label: Text(item.status.label)),
                          Chip(label: Text(item.placeName)),
                          Text(
                            item.updatedAtLabel,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: JagathiSpace.sm),
                      Text(item.title, style: theme.textTheme.titleMedium),
                      const SizedBox(height: JagathiSpace.xs),
                      Text(item.narrative),
                      if (item.evidenceItems.isNotEmpty) ...[
                        const SizedBox(height: JagathiSpace.sm),
                        Text(
                          'Evidence: ${item.evidenceItems.join(' • ')}',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                      if (item.reviewerNote != null) ...[
                        const SizedBox(height: JagathiSpace.sm),
                        Text(
                          'Reviewer note: ${item.reviewerNote}',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.primary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: JagathiSpace.md),
            ],
          ],
        );
      },
    );
  }
}

class _StatChip extends StatelessWidget {
  const _StatChip({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: JagathiSpace.lg,
          vertical: JagathiSpace.md,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(value, style: theme.textTheme.headlineMedium),
            Text(
              label,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
