import 'package:flutter/material.dart';

import 'empty_state.dart';

/// Standard layout for a tab: a large header that shrinks on scroll,
/// an optional subtitle line, then the page content as slivers.
class TabPage extends StatelessWidget {
  const TabPage({
    super.key,
    required this.title,
    this.subtitle,
    this.actions,
    this.floatingActionButton,
    required this.slivers,
  });

  /// A tab page whose only content is an [EmptyState].
  TabPage.empty({
    Key? key,
    required String title,
    required IconData icon,
    required String message,
    String? hint,
  }) : this(
         key: key,
         title: title,
         slivers: [
           SliverFillRemaining(
             hasScrollBody: false,
             child: EmptyState(icon: icon, message: message, hint: hint),
           ),
         ],
       );

  final String title;
  final String? subtitle;
  final List<Widget>? actions;
  final Widget? floatingActionButton;
  final List<Widget> slivers;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      floatingActionButton: floatingActionButton,
      body: CustomScrollView(
        slivers: [
          SliverAppBar.large(
            title: Text(title),
            actions: [...?actions, const SizedBox(width: 8)],
          ),
          if (subtitle != null)
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
              sliver: SliverToBoxAdapter(
                child: Text(
                  subtitle!,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ),
          ...slivers,
        ],
      ),
    );
  }
}
