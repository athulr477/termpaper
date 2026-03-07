import 'package:intl/intl.dart';

/// Date formatting utilities
class DateFormatter {
  DateFormatter._();

  static final DateFormat _dateFormat = DateFormat('MMM dd, yyyy');
  static final DateFormat _dateTimeFormat = DateFormat('MMM dd, yyyy HH:mm');
  static final DateFormat _shortDateFormat = DateFormat('dd/MM/yyyy');
  static final DateFormat _timeFormat = DateFormat('HH:mm');

  /// Formats a DateTime to "Jan 01, 2026"
  static String formatDate(DateTime date) => _dateFormat.format(date);

  /// Formats a DateTime to "Jan 01, 2026 14:30"
  static String formatDateTime(DateTime date) => _dateTimeFormat.format(date);

  /// Formats a DateTime to "01/01/2026"
  static String formatShortDate(DateTime date) => _shortDateFormat.format(date);

  /// Formats a DateTime to "14:30"
  static String formatTime(DateTime date) => _timeFormat.format(date);

  /// Returns remaining time as "X days, Y hours"
  static String formatRemainingTime(Duration duration) {
    if (duration.isNegative) return 'Expired';

    final days = duration.inDays;
    final hours = duration.inHours.remainder(24);
    final minutes = duration.inMinutes.remainder(60);

    if (days > 0) {
      return '$days day${days > 1 ? 's' : ''}, $hours hr${hours > 1 ? 's' : ''}';
    }
    if (hours > 0) {
      return '$hours hr${hours > 1 ? 's' : ''}, $minutes min';
    }
    return '$minutes min';
  }

  /// Returns the number of days between two dates
  static int daysBetween(DateTime start, DateTime end) {
    return end.difference(start).inDays;
  }
}
