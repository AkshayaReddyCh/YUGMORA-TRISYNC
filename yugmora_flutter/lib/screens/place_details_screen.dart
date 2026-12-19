// Serverpod's Flutter widgets still use this Material library.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../catalog/catalog.dart';
import '../catalog/jagathi_demo_repository.dart';

import '../jagathi_theme.dart';
import '../widgets/browse_layout.dart';
import '../widgets/story_labels.dart';

class PlaceDetailsScreen extends StatefulWidget {
  const PlaceDetailsScreen({
    super.key,
    required this.loadPlace,
    required this.loadStories,
    this.demo = false,
  });

  final Future<CatalogPlace> Function() loadPlace;
  final Future<CatalogPage<CatalogStory>> Function(int offset) loadStories;
  final bool demo;

  @override
  State<PlaceDetailsScreen> createState() => _PlaceDetailsScreenState();
}

class _PlaceDetailsScreenState extends State<PlaceDetailsScreen> {
  int _offset = 0;
  SuggestedQuestion? _selectedQuestion;

  @override
  Widget build(BuildContext context) {
    return BrowseLayout(
      maxWidth: 760,
      children: [
        if (widget.demo) ...[
          const DemoContentLabel(),
          const SizedBox(height: JagathiSpace.md),
        ],
        BrowseRequest<CatalogPlace>(
          load: widget.loadPlace,
          loadingLabel: 'Loading place details',
          errorTitle: 'Couldn’t load this place',
          notFoundTitle: 'Place unavailable',
          builder: (context, place, _) {
            final theme = Theme.of(context);
            final address = place.address.trim();
            final description = place.description.trim();
            final category = place.category.trim().replaceAll('_', ' ');
            final offset = _offset;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                BrowseHeading(place.name),
                if (place.photo case final photo?) ...[
                  const SizedBox(height: JagathiSpace.lg),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(JagathiRadius.card),
                    child: AspectRatio(
                      aspectRatio: 16 / 9,
                      child: Image.asset(
                        photo.asset,
                        fit: BoxFit.cover,
                        semanticLabel: place.name,
                      ),
                    ),
                  ),
                  const SizedBox(height: JagathiSpace.sm),
                  SelectableText(
                    'Photo: ${photo.credit} (resized and displayed cropped)\n${photo.sourceUrl}\n${photo.licenseUrl}',
                  ),
                ],
                if (address.isNotEmpty) ...[
                  const SizedBox(height: JagathiSpace.sm),
                  Text(
                    address,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
                if (category.isNotEmpty) ...[
                  const SizedBox(height: JagathiSpace.sm),
                  Text('Category: $category'),
                ],
                if (description.isNotEmpty) ...[
                  const SizedBox(height: JagathiSpace.lg),
                  SelectableText(description, style: theme.textTheme.bodyLarge),
                ],
                if (demoPlaceExtras[place.id] case final extra?) ...[
                  const SizedBox(height: JagathiSpace.xl),
                  const BrowseHeading('Historical context (sample)', section: true),
                  const SizedBox(height: JagathiSpace.sm),
                  SelectableText(
                    extra.historicalNarrative,
                    style: theme.textTheme.bodyMedium,
                  ),
                  if (extra.suggestedQuestions.isNotEmpty) ...[
                    const SizedBox(height: JagathiSpace.xl),
                    const BrowseHeading('Suggested questions', section: true),
                    const SizedBox(height: JagathiSpace.sm),
                    Wrap(
                      spacing: JagathiSpace.sm,
                      runSpacing: JagathiSpace.sm,
                      children: [
                        for (final q in extra.suggestedQuestions)
                          ActionChip(
                            avatar: const Icon(
                              Icons.question_answer_outlined,
                              size: 16,
                            ),
                            label: Text(q.question),
                            onPressed: () =>
                                setState(() => _selectedQuestion = q),
                          ),
                      ],
                    ),
                    if (_selectedQuestion case final selected?) ...[
                      const SizedBox(height: JagathiSpace.md),
                      Card(
                        color: theme.colorScheme.primaryContainer.withValues(
                          alpha: 0.35,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(JagathiSpace.lg),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                selected.question,
                                style: theme.textTheme.titleMedium,
                              ),
                              const SizedBox(height: JagathiSpace.xs),
                              Text(selected.sampleAnswer),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ],
                ],
                const SizedBox(height: JagathiSpace.xxl),
                const BrowseHeading('Stories', section: true),
                const SizedBox(height: JagathiSpace.md),
                BrowseRequest<CatalogPage<CatalogStory>>(
                  key: ValueKey(offset),
                  load: () => widget.loadStories(offset),
                  loadingLabel: 'Loading stories',
                  errorTitle: 'Couldn’t load stories for this place',
                  notFoundTitle: 'This place is no longer available',
                  builder: (context, page, retry) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        if (page.items.isEmpty)
                          BrowseMessage(
                            title: offset == 0
                                ? 'No stories published yet'
                                : 'No stories on this page',
                            description: offset == 0
                                ? 'Published stories about this place will appear here.'
                                : 'Go back a page to see the earlier stories.',
                            icon: Icons.menu_book_outlined,
                            action: offset == 0
                                ? OutlinedButton(
                                    onPressed: retry,
                                    child: const Text('Refresh stories'),
                                  )
                                : null,
                          ),
                        for (final story in page.items) ...[
                          _StoryCard(story: story),
                          const SizedBox(height: JagathiSpace.md),
                        ],
                        BrowsePagination(
                          total: page.totalCount,
                          offset: page.offset,
                          limit: page.limit,
                          itemCount: page.items.length,
                          onPage: (offset) => setState(() => _offset = offset),
                        ),
                      ],
                    );
                  },
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _StoryCard extends StatelessWidget {
  const _StoryCard({required this.story});

  final CatalogStory story;

  @override
  Widget build(BuildContext context) {
    final id = story.id;
    final theme = Theme.of(context);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: id == null
            ? null
            : () => Navigator.of(context).pushNamed('/stories/$id'),
        child: Padding(
          padding: const EdgeInsets.all(JagathiSpace.lg),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(story.title, style: theme.textTheme.titleMedium),
                    const SizedBox(height: JagathiSpace.sm),
                    StoryLabels(story: story),
                  ],
                ),
              ),
              if (id != null) const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}
