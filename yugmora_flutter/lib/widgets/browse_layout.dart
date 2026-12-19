// Serverpod's Flutter widgets still use this Material library.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:yugmora_client/yugmora_client.dart';

import '../catalog/catalog.dart';
import '../jagathi_theme.dart';

class DemoContentLabel extends StatelessWidget {
  const DemoContentLabel({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: theme.colorScheme.primaryContainer,
          borderRadius: BorderRadius.circular(JagathiRadius.control),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: JagathiSpace.md,
            vertical: JagathiSpace.xs,
          ),
          child: Text(
            'DEMO CONTENT',
            style: theme.textTheme.labelLarge?.copyWith(
              color: theme.colorScheme.onPrimaryContainer,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}

class BrowseLayout extends StatelessWidget {
  const BrowseLayout({super.key, required this.children, this.maxWidth = 1040});

  final List<Widget> children;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final gutter = width >= 900
            ? JagathiSpace.xxl
            : width >= 560
            ? JagathiSpace.xl
            : JagathiSpace.lg;
        return SingleChildScrollView(
          padding: EdgeInsets.all(gutter),
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: maxWidth),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: children,
              ),
            ),
          ),
        );
      },
    );
  }
}

class BrowseHeading extends StatelessWidget {
  const BrowseHeading(this.text, {super.key, this.section = false});

  final String text;
  final bool section;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme;
    return Semantics(
      header: true,
      child: Text(
        text,
        style: section ? style.titleLarge : style.headlineLarge,
      ),
    );
  }
}

class BrowseMessage extends StatelessWidget {
  const BrowseMessage({
    super.key,
    required this.title,
    required this.description,
    required this.icon,
    this.action,
  });

  final String title;
  final String description;
  final IconData icon;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(JagathiSpace.xl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: theme.colorScheme.primary, size: 28),
            const SizedBox(height: JagathiSpace.md),
            Semantics(
              liveRegion: true,
              child: Text(title, style: theme.textTheme.titleLarge),
            ),
            const SizedBox(height: JagathiSpace.sm),
            Text(
              description,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            if (action case final button?) ...[
              const SizedBox(height: JagathiSpace.lg),
              button,
            ],
          ],
        ),
      ),
    );
  }
}

class BrowseRequest<T> extends StatefulWidget {
  const BrowseRequest({
    super.key,
    required this.load,
    required this.loadingLabel,
    required this.errorTitle,
    this.notFoundTitle,
    required this.builder,
  });

  final Future<T> Function() load;
  final String loadingLabel;
  final String errorTitle;
  final String? notFoundTitle;
  final Widget Function(BuildContext context, T data, VoidCallback retry)
  builder;

  @override
  State<BrowseRequest<T>> createState() => _BrowseRequestState<T>();
}

class _BrowseRequestState<T> extends State<BrowseRequest<T>> {
  late Future<T> _result = _load();

  Future<T> _load() async {
    return widget.load().timeout(const Duration(seconds: 10));
  }

  void _retry() {
    final result = _load();
    setState(() {
      _result = result;
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<T>(
      future: _result,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return Align(
            alignment: Alignment.centerLeft,
            child: CircularProgressIndicator(
              semanticsLabel: widget.loadingLabel,
            ),
          );
        }
        if (snapshot.hasError) {
          final error = snapshot.error;
          final notFound =
              error is CatalogNotFound ||
              (error is ApiException && error.code == 'NOT_FOUND');
          return BrowseMessage(
            title: notFound
                ? widget.notFoundTitle ?? widget.errorTitle
                : widget.errorTitle,
            description: notFound
                ? 'This item may have been removed or is no longer available.'
                : 'Check your connection and try again.',
            icon: Icons.error_outline,
            action: FilledButton(onPressed: _retry, child: const Text('Retry')),
          );
        }
        return widget.builder(context, snapshot.requireData, _retry);
      },
    );
  }
}

class BrowsePagination extends StatelessWidget {
  const BrowsePagination({
    super.key,
    required this.total,
    required this.offset,
    required this.limit,
    required this.itemCount,
    required this.onPage,
  });

  final int total;
  final int offset;
  final int limit;
  final int itemCount;
  final ValueChanged<int> onPage;

  @override
  Widget build(BuildContext context) {
    final hasPrevious = offset > 0;
    final hasNext = itemCount > 0 && offset + itemCount < total;
    if (!hasPrevious && !hasNext) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(top: JagathiSpace.lg),
      child: Wrap(
        spacing: JagathiSpace.sm,
        runSpacing: JagathiSpace.sm,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          if (itemCount > 0)
            Text('${offset + 1}–${offset + itemCount} of $total'),
          OutlinedButton(
            onPressed: hasPrevious
                ? () => onPage(offset < limit ? 0 : offset - limit)
                : null,
            child: const Text('Previous page'),
          ),
          OutlinedButton(
            onPressed: hasNext ? () => onPage(offset + limit) : null,
            child: const Text('Next page'),
          ),
        ],
      ),
    );
  }
}
