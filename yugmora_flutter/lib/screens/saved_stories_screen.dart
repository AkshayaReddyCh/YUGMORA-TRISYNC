// Serverpod's Flutter widgets still use this Material library.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../catalog/jagathi_demo_repository.dart';
import '../jagathi_theme.dart';
import '../widgets/browse_layout.dart';
import '../widgets/story_labels.dart';

class SavedStoriesScreen extends StatelessWidget {
  const SavedStoriesScreen({super.key, required this.appState});

  final JagathiPrototypeState appState;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        final savedIds = appState.savedStoryIds;
        final savedStories = allDemoFeaturedStories()
            .where((story) => story.id != null && savedIds.contains(story.id))
            .toList(growable: false);
        final theme = Theme.of(context);

        return BrowseLayout(
          children: [
            const BrowseHeading('Saved stories'),
            const SizedBox(height: JagathiSpace.sm),
            const DemoContentLabel(),
            const SizedBox(height: JagathiSpace.lg),
            if (savedStories.isEmpty)
              BrowseMessage(
                title: 'No saved stories yet',
                description:
                    'Bookmark stories from Discover or Place details to build your cultural reading list.',
                icon: Icons.bookmark_border,
                action: FilledButton.tonal(
                  onPressed: () =>
                      Navigator.of(context).pushReplacementNamed('/'),
                  child: const Text('Browse Discover'),
                ),
              )
            else
              for (final story in savedStories) ...[
                Card(
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () =>
                        Navigator.of(context).pushNamed('/stories/${story.id}'),
                    child: Padding(
                      padding: const EdgeInsets.all(JagathiSpace.lg),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Text(
                                  story.title,
                                  style: theme.textTheme.titleMedium,
                                ),
                              ),
                              IconButton(
                                tooltip: 'Remove from saved',
                                icon: const Icon(Icons.bookmark_remove_outlined),
                                onPressed: () =>
                                    appState.toggleSavedStory(story.id!),
                              ),
                            ],
                          ),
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
      },
    );
  }
}
