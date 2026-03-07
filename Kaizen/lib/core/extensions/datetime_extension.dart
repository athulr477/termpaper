import 'package:intl/intl.dart';

/// DateTime utility extensions
extension DateTimeExtension on DateTime {
  /// Format as "Jan 01, 2026"
  String get formatted => DateFormat('MMM dd, yyyy').format(this);

  /// Format as "Jan 01, 2026 14:30"
  String get formattedWithTime => DateFormat('MMM dd, yyyy HH:mm').format(this);

  /// Format as "01/01/2026"
  String get shortFormatted => DateFormat('dd/MM/yyyy').format(this);

  /// Check if the date is today
  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }

  /// Check if the date is in the past
  bool get isPast => isBefore(DateTime.now());

  /// Check if the date is in the future
  bool get isFuture => isAfter(DateTime.now());

  /// Get the start of the day (00:00:00)
  DateTime get startOfDay => DateTime(year, month, day);

  /// Get the end of the day (23:59:59)
  DateTime get endOfDay => DateTime(year, month, day, 23, 59, 59);

  /// Get days remaining until this date
  int get daysFromNow => difference(DateTime.now()).inDays;

  /// Get a human-readable relative time
  String get relativeTime {
    final diff = DateTime.now().difference(this);
    if (diff.inSeconds < 60) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays < 7) return '${diff.inDays}d ago';
    return formatted;
  }
}
