// Serverpod's Flutter widgets still use this Material library.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../catalog/catalog.dart';
import '../catalog/jagathi_demo_repository.dart';
import '../jagathi_theme.dart';
import '../widgets/browse_layout.dart';

class ModeratorDashboardScreen extends StatefulWidget {
  const ModeratorDashboardScreen({super.key, required this.appState});

  final JagathiPrototypeState appState;

  @override
  State<ModeratorDashboardScreen> createState() =>
      _ModeratorDashboardScreenState();
}

class _ModeratorDashboardScreenState extends State<ModeratorDashboardScreen> {
  final _reasonController = TextEditingController();
  StoryCredibility _credibility = StoryCredibility.communityCorroborated;

  @override
  void dispose() {
    _reasonController.dispose();
    super.dispose();
  }

  void _handleDecision(
    DemoContribution item,
    DemoSubmissionStatus targetStatus,
  ) {
    final reason = _reasonController.text.trim();
    if ((targetStatus == DemoSubmissionStatus.rejected ||
            targetStatus == DemoSubmissionStatus.changesRequested) &&
        reason.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'A reason or explanation is required to reject or request changes.',
          ),
        ),
      );
      return;
    }

    widget.appState.moderateDemoContribution(
      item.id,
      status: targetStatus,
      credibility: _credibility,
      note: reason.isEmpty ? 'Approved in sample moderation preview.' : reason,
    );
    _reasonController.clear();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Updated "${item.title}" to ${targetStatus.label}.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListenableBuilder(
      listenable: widget.appState,
      builder: (context, _) {
        final queue = widget.appState.pendingModerationQueue;
        final history = widget.appState.moderationHistory;

        return BrowseLayout(
          children: [
            const BrowseHeading('Moderator review queue'),
            const SizedBox(height: JagathiSpace.sm),
            const DemoContentLabel(),
            const SizedBox(height: JagathiSpace.md),
            Card(
              color: theme.colorScheme.primaryContainer.withValues(alpha: 0.35),
              child: Padding(
                padding: const EdgeInsets.all(JagathiSpace.lg),
                child: Text(
                  'Moderation status stays separate from credibility '
                  'classification. Approving a community submission does not '
                  'automatically mark it as Documented history.',
                  style: theme.textTheme.bodyMedium,
                ),
              ),
            ),
            const SizedBox(height: JagathiSpace.xl),
            const BrowseHeading('Pending & changes requested', section: true),
            const SizedBox(height: JagathiSpace.md),
            if (queue.isEmpty)
              const BrowseMessage(
                title: 'Queue is clear',
                description:
                    'All sample submissions have been reviewed. Submit a new '
                    'contribution from Producer studio to test the workflow.',
                icon: Icons.verified_user_outlined,
              )
            else ...[
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(JagathiSpace.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'Review controls',
                        style: theme.textTheme.titleMedium,
                      ),
                      const SizedBox(height: JagathiSpace.sm),
                      DropdownButtonFormField<StoryCredibility>(
                        initialValue: _credibility,
                        decoration: const InputDecoration(
                          labelText: 'Credibility classification on approval',
                          border: OutlineInputBorder(),
                        ),
                        items: const [
                          DropdownMenuItem(
                            value: StoryCredibility.documentedHistory,
                            child: Text('Documented history'),
                          ),
                          DropdownMenuItem(
                            value: StoryCredibility.communityCorroborated,
                            child: Text('Community corroborated'),
                          ),
                          DropdownMenuItem(
                            value: StoryCredibility.personalMemory,
                            child: Text('Personal memory'),
                          ),
                          DropdownMenuItem(
                            value: StoryCredibility.localLegend,
                            child: Text('Local legend'),
                          ),
                          DropdownMenuItem(
                            value: StoryCredibility.disputed,
                            child: Text('Disputed'),
                          ),
                        ],
                        onChanged: (v) {
                          if (v != null) setState(() => _credibility = v);
                        },
                      ),
                      const SizedBox(height: JagathiSpace.md),
                      TextField(
                        controller: _reasonController,
                        decoration: const InputDecoration(
                          labelText:
                              'Reviewer explanation (required for Reject / Request changes)',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: JagathiSpace.lg),
              for (final item in queue) ...[
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(JagathiSpace.lg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Wrap(
                          spacing: JagathiSpace.sm,
                          children: [
                            Chip(label: Text(item.status.label)),
                            Chip(label: Text(item.placeName)),
                            Chip(label: Text('Language: ${item.language}')),
                          ],
                        ),
                        const SizedBox(height: JagathiSpace.sm),
                        Text(item.title, style: theme.textTheme.titleMedium),
                        const SizedBox(height: JagathiSpace.xs),
                        Text(item.narrative),
                        if (item.transcriptPreview != null) ...[
                          const SizedBox(height: JagathiSpace.sm),
                          Text(
                            item.transcriptPreview!,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                        if (item.evidenceItems.isNotEmpty) ...[
                          const SizedBox(height: JagathiSpace.sm),
                          Text(
                            'Evidence: ${item.evidenceItems.join(' • ')}',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                        const SizedBox(height: JagathiSpace.lg),
                        Wrap(
                          spacing: JagathiSpace.sm,
                          runSpacing: JagathiSpace.sm,
                          children: [
                            FilledButton.icon(
                              onPressed: () => _handleDecision(
                                item,
                                DemoSubmissionStatus.approved,
                              ),
                              icon: const Icon(Icons.check),
                              label: const Text('Approve'),
                            ),
                            OutlinedButton.icon(
                              onPressed: () => _handleDecision(
                                item,
                                DemoSubmissionStatus.changesRequested,
                              ),
                              icon: const Icon(Icons.edit_note),
                              label: const Text('Request changes'),
                            ),
                            TextButton.icon(
                              onPressed: () => _handleDecision(
                                item,
                                DemoSubmissionStatus.rejected,
                              ),
                              icon: const Icon(Icons.close),
                              label: const Text('Reject'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: JagathiSpace.md),
              ],
            ],
            if (history.isNotEmpty) ...[
              const SizedBox(height: JagathiSpace.xl),
              const BrowseHeading('Recent moderation history', section: true),
              const SizedBox(height: JagathiSpace.md),
              for (final item in history) ...[
                Card(
                  child: ListTile(
                    title: Text(item.title),
                    subtitle: Text(
                      '${item.status.label} • ${item.credibility.name}'
                      '${item.reviewerNote != null ? '\n${item.reviewerNote}' : ''}',
                    ),
                    trailing: Text(item.updatedAtLabel),
                  ),
                ),
                const SizedBox(height: JagathiSpace.sm),
              ],
            ],
          ],
        );
      },
    );
  }
}
