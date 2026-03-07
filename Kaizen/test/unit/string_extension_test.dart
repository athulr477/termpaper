import 'package:flutter_test/flutter_test.dart';
import 'package:kaizen/core/extensions/string_extension.dart';

void main() {
  group('StringExtension', () {
    group('capitalize', () {
      test('capitalizes first letter', () {
        expect('hello'.capitalize, 'Hello');
      });

      test('returns empty string for empty input', () {
        expect(''.capitalize, '');
      });

      test('handles single character', () {
        expect('a'.capitalize, 'A');
      });

      test('handles already capitalized', () {
        expect('Hello'.capitalize, 'Hello');
      });
    });

    group('capitalizeWords', () {
      test('capitalizes each word', () {
        expect('hello world'.capitalizeWords, 'Hello World');
      });

      test('handles single word', () {
        expect('hello'.capitalizeWords, 'Hello');
      });
    });

    group('initials', () {
      test('returns initials for two words', () {
        expect('John Doe'.initials, 'JD');
      });

      test('returns single initial for one word', () {
        expect('John'.initials, 'J');
      });

      test('returns empty string for empty input', () {
        expect(''.initials, '');
      });

      test('returns uppercase initials', () {
        expect('john doe'.initials, 'JD');
      });
    });

    group('isValidEmail', () {
      test('returns true for valid email', () {
        expect('test@example.com'.isValidEmail, true);
      });

      test('returns false for invalid email', () {
        expect('invalid'.isValidEmail, false);
        expect('test@'.isValidEmail, false);
      });
    });

    group('truncate', () {
      test('truncates long string', () {
        expect('Hello World'.truncate(5), 'Hello...');
      });

      test('does not truncate short string', () {
        expect('Hi'.truncate(5), 'Hi');
      });
    });
  });
}
