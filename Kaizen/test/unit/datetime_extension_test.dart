import 'package:flutter_test/flutter_test.dart';
import 'package:kaizen/core/extensions/datetime_extension.dart';

void main() {
  group('DateTimeExtension', () {
    group('formatted', () {
      test('formats date correctly', () {
        final date = DateTime(2026, 3, 15);
        expect(date.formatted, 'Mar 15, 2026');
      });
    });

    group('formattedWithTime', () {
      test('formats date and time correctly', () {
        final date = DateTime(2026, 3, 15, 14, 30);
        expect(date.formattedWithTime, 'Mar 15, 2026 14:30');
      });
    });

    group('shortFormatted', () {
      test('formats short date correctly', () {
        final date = DateTime(2026, 3, 15);
        expect(date.shortFormatted, '15/03/2026');
      });
    });

    group('isToday', () {
      test('returns true for today', () {
        expect(DateTime.now().isToday, isTrue);
      });

      test('returns false for yesterday', () {
        final yesterday = DateTime.now().subtract(const Duration(days: 1));
        expect(yesterday.isToday, isFalse);
      });

      test('returns false for tomorrow', () {
        final tomorrow = DateTime.now().add(const Duration(days: 1));
        expect(tomorrow.isToday, isFalse);
      });
    });

    group('isPast', () {
      test('returns true for past date', () {
        final past = DateTime(2020, 1, 1);
        expect(past.isPast, isTrue);
      });

      test('returns false for future date', () {
        final future = DateTime(2099, 1, 1);
        expect(future.isPast, isFalse);
      });
    });

    group('isFuture', () {
      test('returns true for future date', () {
        final future = DateTime(2099, 1, 1);
        expect(future.isFuture, isTrue);
      });

      test('returns false for past date', () {
        final past = DateTime(2020, 1, 1);
        expect(past.isFuture, isFalse);
      });
    });

    group('startOfDay', () {
      test('returns midnight of the day', () {
        final date = DateTime(2026, 3, 15, 14, 30, 45);
        final start = date.startOfDay;
        expect(start.hour, 0);
        expect(start.minute, 0);
        expect(start.second, 0);
        expect(start.day, 15);
      });
    });

    group('endOfDay', () {
      test('returns end of the day', () {
        final date = DateTime(2026, 3, 15, 14, 30, 45);
        final end = date.endOfDay;
        expect(end.hour, 23);
        expect(end.minute, 59);
        expect(end.second, 59);
        expect(end.day, 15);
      });
    });

    group('daysFromNow', () {
      test('returns positive for future date', () {
        final future = DateTime.now().add(const Duration(days: 10));
        expect(future.daysFromNow, greaterThanOrEqualTo(9));
      });

      test('returns negative for past date', () {
        final past = DateTime.now().subtract(const Duration(days: 10));
        expect(past.daysFromNow, lessThanOrEqualTo(-9));
      });
    });

    group('relativeTime', () {
      test('returns Just now for recent time', () {
        final recent = DateTime.now().subtract(const Duration(seconds: 5));
        expect(recent.relativeTime, 'Just now');
      });

      test('returns minutes ago', () {
        final minutes = DateTime.now().subtract(const Duration(minutes: 5));
        expect(minutes.relativeTime, '5m ago');
      });

      test('returns hours ago', () {
        final hours = DateTime.now().subtract(const Duration(hours: 3));
        expect(hours.relativeTime, '3h ago');
      });

      test('returns days ago', () {
        final days = DateTime.now().subtract(const Duration(days: 3));
        expect(days.relativeTime, '3d ago');
      });

      test('returns formatted date for old dates', () {
        final old = DateTime.now().subtract(const Duration(days: 10));
        expect(old.relativeTime, isNot(contains('ago')));
      });
    });
  });
}
