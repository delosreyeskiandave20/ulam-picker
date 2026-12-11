import 'package:flutter/material.dart';

import '../state/ulam_state.dart';
import '../widgets/empty_state.dart';
import '../widgets/tab_page.dart';
import 'dish_detail_screen.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final picks = UlamScope.of(context).picks;
    return TabPage(
      title: 'History',
      subtitle: picks.isEmpty
          ? null
          : '${picks.length} ${picks.length == 1 ? 'pick' : 'picks'}',
      slivers: [
        if (picks.isEmpty)
          const SliverFillRemaining(
            hasScrollBody: false,
            child: EmptyState(
              icon: Icons.history,
              message: 'No history yet',
              hint: 'Ulam you pick will be listed here.',
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
            sliver: SliverList.separated(
              itemCount: picks.length,
              separatorBuilder: (_, _) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final pick = picks[index];
                final category = pick.dish.category;
                return Card(
                  clipBehavior: Clip.antiAlias,
                  child: ListTile(
                    contentPadding: const EdgeInsets.fromLTRB(12, 6, 12, 6),
                    leading: CircleAvatar(
                      radius: 22,
                      backgroundColor: category.color.withValues(alpha: 0.15),
                      child: Icon(category.icon, color: category.color),
                    ),
                    title: Text(
                      pick.dish.name,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(
                      '${category.name} · ${formatPickTime(pick.pickedAt)}',
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => openDish(context, pick.dish),
                  ),
                );
              },
            ),
          ),
      ],
    );
  }
}

const _months = [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'May',
  'Jun',
  'Jul',
  'Aug',
  'Sep',
  'Oct',
  'Nov',
  'Dec',
];

/// "Today, 7:05 PM" for today, otherwise "Dec 10, 7:05 PM".
String formatPickTime(DateTime time, {DateTime? now}) {
  now ??= DateTime.now();
  final hour = time.hour % 12 == 0 ? 12 : time.hour % 12;
  final minute = time.minute.toString().padLeft(2, '0');
  final clock = '$hour:$minute ${time.hour < 12 ? 'AM' : 'PM'}';
  final isToday =
      time.year == now.year && time.month == now.month && time.day == now.day;
  return isToday
      ? 'Today, $clock'
      : '${_months[time.month - 1]} ${time.day}, $clock';
}
