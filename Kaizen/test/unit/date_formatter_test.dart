import 'package:flutter_test/flutter_test.dart';
import 'package:kaizen/core/utils/date_formatter.dart';

void main() {
  group('DateFormatter', () {
    group('formatDate', () {
      test('formats date correctly', () {
        final date = DateTime(2026, 1, 15);
        expect(DateFormatter.formatDate(date), 'Jan 15, 2026');
      });

      test('formats different month', () {
        final date = DateTime(2026, 12, 25);
        expect(DateFormatter.formatDate(date), 'Dec 25, 2026');
      });
    });

    group('formatDateTime', () {
      test('formats date and time correctly', () {
        final date = DateTime(2026, 1, 15, 14, 30);
        expect(DateFormatter.formatDateTime(date), 'Jan 15, 2026 14:30');
      });

      test('formats midnight correctly', () {
        final date = DateTime(2026, 6, 1, 0, 0);
        expect(DateFormatter.formatDateTime(date), 'Jun 01, 2026 00:00');
      });
    });

    group('formatShortDate', () {
      test('formats short date correctly', () {
        final date = DateTime(2026, 1, 15);
        expect(DateFormatter.formatShortDate(date), '15/01/2026');
      });
    });

    group('formatTime', () {
      test('formats time correctly', () {
        final date = DateTime(2026, 1, 1, 14, 30);
        expect(DateFormatter.formatTime(date), '14:30');
      });

      test('formats midnight correctly', () {
        final date = DateTime(2026, 1, 1, 0, 0);
        expect(DateFormatter.formatTime(date), '00:00');
      });
    });

    group('formatRemainingTime', () {
      test('returns Expired for negative duration', () {
        expect(
          DateFormatter.formatRemainingTime(const Duration(days: -1)),
          'Expired',
        );
      });

      test('formats days and hours', () {
        expect(
          DateFormatter.formatRemainingTime(const Duration(days: 3, hours: 5)),
          '3 days, 5 hrs',
        );
      });

      test('formats single day', () {
        expect(
          DateFormatter.formatRemainingTime(const Duration(days: 1, hours: 2)),
          '1 day, 2 hrs',
        );
      });

      test('formats hours and minutes when less than a day', () {
        expect(
          DateFormatter.formatRemainingTime(
              const Duration(hours: 5, minutes: 30)),
          '5 hrs, 30 min',
        );
      });

      test('formats single hour', () {
        expect(
          DateFormatter.formatRemainingTime(
              const Duration(hours: 1, minutes: 10)),
          '1 hr, 10 min',
        );
      });

      test('formats minutes only', () {
        expect(
          DateFormatter.formatRemainingTime(const Duration(minutes: 45)),
          '45 min',
        );
      });

      test('formats zero duration', () {
        expect(
          DateFormatter.formatRemainingTime(Duration.zero),
          '0 min',
        );
      });
    });

    group('daysBetween', () {
      test('returns correct number of days', () {
        final start = DateTime(2026, 1, 1);
        final end = DateTime(2026, 1, 15);
        expect(DateFormatter.daysBetween(start, end), 14);
      });

      test('returns 0 for same day', () {
        final date = DateTime(2026, 1, 1);
        expect(DateFormatter.daysBetween(date, date), 0);
      });

      test('returns negative for reversed dates', () {
        final start = DateTime(2026, 1, 15);
        final end = DateTime(2026, 1, 1);
        expect(DateFormatter.daysBetween(start, end), -14);
      });
    });
  });
}
