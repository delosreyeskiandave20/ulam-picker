import 'package:flutter/material.dart';

import '../state/ulam_state.dart';
import '../widgets/empty_state.dart';
import 'dish_detail_screen.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final picks = UlamScope.of(context).picks;
    return Scaffold(
      appBar: AppBar(title: const Text('History')),
      body: picks.isEmpty
          ? const EmptyState(icon: Icons.history, message: 'No history yet')
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: picks.length,
              itemBuilder: (context, index) {
                final pick = picks[index];
                final category = pick.dish.category;
                return Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: category.color.withValues(alpha: 0.15),
                      child: Icon(category.icon, color: category.color),
                    ),
                    title: Text(pick.dish.name),
                    subtitle: Text(
                        '${category.name} · ${formatPickTime(pick.pickedAt)}'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => openDish(context, pick.dish),
                  ),
                );
              },
            ),
    );
  }
}

const _months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug',
  'Sep', 'Oct', 'Nov', 'Dec'];

/// "Today, 7:05 PM" for today, otherwise "Dec 10, 7:05 PM".
String formatPickTime(DateTime time, {DateTime? now}) {
  now ??= DateTime.now();
  final hour = time.hour % 12 == 0 ? 12 : time.hour % 12;
  final minute = time.minute.toString().padLeft(2, '0');
  final clock = '$hour:$minute ${time.hour < 12 ? 'AM' : 'PM'}';
  final isToday =
      time.year == now.year && time.month == now.month && time.day == now.day;
  return isToday ? 'Today, $clock' : '${_months[time.month - 1]} ${time.day}, $clock';
}
