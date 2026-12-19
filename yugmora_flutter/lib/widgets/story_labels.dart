// Serverpod's Flutter widgets still use this Material library.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import '../catalog/catalog.dart';

import '../jagathi_theme.dart';

String _categoryLabel(StoryKind category) => switch (category) {
  StoryKind.history => 'History',
  StoryKind.personalMemory => 'Personal memory',
  StoryKind.communityStory => 'Community story',
  StoryKind.localLegend => 'Local legend',
  StoryKind.livingCulture => 'Living culture',
};

String _credibilityLabel(StoryCredibility credibility) => switch (credibility) {
  StoryCredibility.documentedHistory => 'Documented history',
  StoryCredibility.communityCorroborated => 'Community corroborated',
  StoryCredibility.personalMemory => 'Personal memory',
  StoryCredibility.localLegend => 'Local legend',
  StoryCredibility.pendingReview => 'Pending review',
  StoryCredibility.disputed => 'Disputed',
};

String storyLanguageLabel(String language) =>
    switch (language.trim().toLowerCase()) {
      'en' => 'English',
      'te' => 'Telugu',
      'hi' => 'Hindi',
      'mr' => 'Marathi',
      'kn' => 'Kannada',
      _ => language.trim(),
    };

class StoryLabels extends StatelessWidget {
  const StoryLabels({super.key, required this.story});

  final CatalogStory story;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dark = theme.brightness == Brightness.dark;
    final credibility = story.credibility;
    if (credibility == null) {
      return Text('Category: ${_categoryLabel(story.category)}');
    }
    final label = _credibilityLabel(credibility);
    final (
      lightInk,
      lightFill,
      darkInk,
      darkFill,
    ) = switch (credibility) {
      StoryCredibility.documentedHistory => (
        0xFF255245,
        0xFFE1EEE8,
        0xFFB4DBCB,
        0xFF233B33,
      ),
      StoryCredibility.communityCorroborated => (
        0xFF354E77,
        0xFFE5EAF4,
        0xFFC4D7F5,
        0xFF28354C,
      ),
      StoryCredibility.personalMemory => (
        0xFF703A57,
        0xFFF4E3EC,
        0xFFF1C2DB,
        0xFF442C3C,
      ),
      StoryCredibility.localLegend => (
        0xFF5B3C78,
        0xFFEDE5F5,
        0xFFDEC6F5,
        0xFF3A2D4B,
      ),
      StoryCredibility.pendingReview => (
        0xFF654700,
        0xFFFBEDCB,
        0xFFF6D588,
        0xFF47381C,
      ),
      StoryCredibility.disputed => (
        0xFF842D2A,
        0xFFFBE8E6,
        0xFFFFC1B9,
        0xFF492927,
      ),
    };
    return Wrap(
      spacing: JagathiSpace.md,
      runSpacing: JagathiSpace.sm,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text('Category: ${_categoryLabel(story.category)}'),
        DecoratedBox(
          decoration: BoxDecoration(
            color: Color(dark ? darkFill : lightFill),
            borderRadius: BorderRadius.circular(JagathiRadius.control),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: JagathiSpace.md,
              vertical: JagathiSpace.xs,
            ),
            child: Text(
              'Credibility: $label',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: Color(dark ? darkInk : lightInk),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
