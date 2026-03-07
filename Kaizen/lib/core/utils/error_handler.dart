import 'package:firebase_auth/firebase_auth.dart';
import '../constants/app_strings.dart';

/// Maps Firebase and general errors to user-friendly messages
class ErrorHandler {
  ErrorHandler._();

  /// Converts a Firebase Auth error code to a user-friendly message
  static String getAuthErrorMessage(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return 'No account found with this email address.';
      case 'wrong-password':
        return 'Incorrect password. Please try again.';
      case 'email-already-in-use':
        return 'An account already exists with this email.';
      case 'weak-password':
        return 'Password is too weak. Use at least 6 characters.';
      case 'invalid-email':
        return 'The email address is not valid.';
      case 'user-disabled':
        return 'This account has been disabled.';
      case 'too-many-requests':
        return 'Too many attempts. Please try again later.';
      case 'operation-not-allowed':
        return 'This sign-in method is not enabled.';
      case 'invalid-credential':
        return 'Invalid email or password. Please try again.';
      case 'account-exists-with-different-credential':
        return 'An account already exists with this email using a different sign-in method.';
      case 'network-request-failed':
        return AppStrings.networkError;
      default:
        return e.message ?? AppStrings.authError;
    }
  }

  /// Converts a Firebase Firestore error to a user-friendly message
  static String getFirestoreErrorMessage(FirebaseException e) {
    switch (e.code) {
      case 'permission-denied':
        return AppStrings.permissionDenied;
      case 'not-found':
        return 'The requested data was not found.';
      case 'already-exists':
        return 'This data already exists.';
      case 'unavailable':
        return 'Service temporarily unavailable. Please try again.';
      default:
        return e.message ?? AppStrings.genericError;
    }
  }

  /// Converts any error to a user-friendly message
  static String getErrorMessage(dynamic error) {
    if (error is FirebaseAuthException) {
      return getAuthErrorMessage(error);
    }
    if (error is FirebaseException) {
      return getFirestoreErrorMessage(error);
    }
    if (error is Exception) {
      final message = error.toString();
      if (message.contains('SocketException') ||
          message.contains('NetworkException')) {
        return AppStrings.networkError;
      }
      return message.replaceFirst('Exception: ', '');
    }
    return AppStrings.genericError;
  }
}
