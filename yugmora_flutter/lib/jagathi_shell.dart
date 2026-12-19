// Serverpod's Flutter widgets still use this Material library.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'jagathi_theme.dart';

enum JagathiDestination {
  discover('Discover', Icons.explore_outlined, Icons.explore, '/'),
  explore('Explore', Icons.map_outlined, Icons.map, '/explore'),
  saved('Saved', Icons.bookmark_outline, Icons.bookmark, '/saved'),
  contribute('Contribute', Icons.mic_none_outlined, Icons.mic, '/contribute'),
  moderate('Moderate', Icons.verified_user_outlined, Icons.verified_user, '/moderate'),
  account('Account', Icons.person_outline, Icons.person, '/account');

  const JagathiDestination(
    this.label,
    this.icon,
    this.selectedIcon,
    this.route,
  );

  final String label;
  final IconData icon;
  final IconData selectedIcon;
  final String route;
}

class JagathiShell extends StatelessWidget {
  const JagathiShell({
    super.key,
    required this.destination,
    required this.body,
    this.detailTitle,
  });

  final JagathiDestination destination;
  final Widget body;
  final String? detailTitle;

  static const _mobileDestinations = [
    JagathiDestination.discover,
    JagathiDestination.explore,
    JagathiDestination.saved,
    JagathiDestination.contribute,
    JagathiDestination.account,
  ];

  void _navigateTo(BuildContext context, JagathiDestination next) {
    if (next == destination && detailTitle == null) return;
    final navigator = Navigator.of(context);
    if (next == JagathiDestination.discover) {
      if (navigator.canPop()) {
        navigator.popUntil(ModalRoute.withName('/'));
      } else {
        navigator.pushReplacementNamed('/');
      }
      return;
    }
    navigator.pushReplacementNamed(next.route);
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        if (width < JagathiBreakpoints.tablet) {
          final mobileIndex = _mobileDestinations.indexOf(destination);
          return Scaffold(
            appBar: AppBar(
              title: _pageTitle,
              actions: [
                if (detailTitle == null)
                  IconButton(
                    tooltip: 'Moderator queue',
                    icon: const Icon(Icons.verified_user_outlined),
                    onPressed: () =>
                        _navigateTo(context, JagathiDestination.moderate),
                  ),
              ],
            ),
            body: SafeArea(top: false, child: body),
            bottomNavigationBar: NavigationBar(
              selectedIndex: mobileIndex < 0 ? 0 : mobileIndex,
              onDestinationSelected: (index) =>
                  _navigateTo(context, _mobileDestinations[index]),
              destinations: [
                for (final item in _mobileDestinations)
                  NavigationDestination(
                    icon: Icon(item.icon),
                    selectedIcon: Icon(item.selectedIcon),
                    label: item.label,
                  ),
              ],
            ),
          );
        }

        final desktop = width >= JagathiBreakpoints.desktop;
        return Scaffold(
          appBar: detailTitle == null ? null : AppBar(title: _pageTitle),
          body: SafeArea(
            top: detailTitle == null,
            child: Row(
              children: [
                NavigationRail(
                  extended: desktop,
                  minWidth: 76,
                  minExtendedWidth: 224,
                  labelType: desktop
                      ? NavigationRailLabelType.none
                      : NavigationRailLabelType.all,
                  leading: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: JagathiSpace.xl,
                    ),
                    child: desktop
                        ? const _Wordmark()
                        : Icon(
                            Icons.public,
                            color: Theme.of(context).colorScheme.primary,
                            semanticLabel: 'Jagathi',
                          ),
                  ),
                  selectedIndex: destination.index,
                  onDestinationSelected: (index) =>
                      _navigateTo(context, JagathiDestination.values[index]),
                  destinations: [
                    for (final item in JagathiDestination.values)
                      NavigationRailDestination(
                        icon: Icon(item.icon),
                        selectedIcon: Icon(item.selectedIcon),
                        label: Text(item.label),
                      ),
                  ],
                ),
                const VerticalDivider(width: 1),
                Expanded(child: body),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget get _pageTitle {
    final title = detailTitle;
    return title == null ? const _Wordmark() : Text(title);
  }
}

class _Wordmark extends StatelessWidget {
  const _Wordmark();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Text(
      'Jagathi.',
      semanticsLabel: 'Jagathi',
      style: theme.textTheme.headlineMedium?.copyWith(
        color: theme.colorScheme.primary,
      ),
    );
  }
}
