const _months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug',
  'Sep', 'Oct', 'Nov', 'Dec'];

/// "7:05 PM".
String formatClock(DateTime time) {
  final hour = time.hour % 12 == 0 ? 12 : time.hour % 12;
  final minute = time.minute.toString().padLeft(2, '0');
  return '$hour:$minute ${time.hour < 12 ? 'AM' : 'PM'}';
}

/// "Today, 7:05 PM" for today, otherwise "Dec 10, 7:05 PM".
String formatDayAndTime(DateTime time, {DateTime? now}) {
  now ??= DateTime.now();
  final isToday =
      time.year == now.year && time.month == now.month && time.day == now.day;
  final day = isToday ? 'Today' : '${_months[time.month - 1]} ${time.day}';
  return '$day, ${formatClock(time)}';
}
