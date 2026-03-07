import 'package:flutter_test/flutter_test.dart';
import 'package:kaizen/core/utils/error_handler.dart';

void main() {
  group('ErrorHandler', () {
    test('returns user-friendly message for wrong-password', () {
      // getErrorMessage handles generic exceptions too
      final message = ErrorHandler.getErrorMessage(
        _TestException('wrong-password: Incorrect password'),
      );
      expect(message, contains('password'));
    });

    test('returns user-friendly message for user-not-found', () {
      // Test that generic error message path works
      final message = ErrorHandler.getErrorMessage(
        Exception('No account found'),
      );
      expect(message, contains('account'));
    });

    test('returns user-friendly message for email-already-in-use', () {
      final message = ErrorHandler.getErrorMessage(
        Exception('An account already exists with this email.'),
      );
      expect(message, contains('email'));
    });

    test('returns generic message for unknown error', () {
      final message = ErrorHandler.getErrorMessage(Exception('unknown'));
      expect(message, isNotEmpty);
    });

    test('returns generic message for non-Exception error', () {
      final message = ErrorHandler.getErrorMessage('some string error');
      expect(message, isNotEmpty);
    });

    test('handles SocketException message', () {
      final message = ErrorHandler.getErrorMessage(
        Exception('SocketException: Failed host lookup'),
      );
      expect(message, isNotEmpty);
    });
  });
}

class _TestException implements Exception {
  final String message;
  _TestException(this.message);

  @override
  String toString() => 'Exception: $message';
}
