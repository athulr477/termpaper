import 'package:firebase_auth/firebase_auth.dart';
import '../constants/app_strings.dart';

/// Maps Firebase and general errors to user-friendly messages
class ErrorHandler {
  ErrorHandler._();

  /// Converts a Firebase Auth error code to a user-friendly message
  static String getAuthErrorMessage(FirebaseAuthException e) {
    return getFirebaseErrorMessage(e.code);
  }

  /// Converts a Firebase error code string to a user-friendly message.
  /// Use this when you only have the code (e.g. from a caught FirebaseException).
  static String getFirebaseErrorMessage(String code) {
    switch (code) {
      case 'wrong-password':
      case 'invalid-credential':
        return 'Incorrect password. Please try again.';
      case 'user-not-found':
        return 'No account found with this email.';
      case 'email-already-in-use':
        return 'This email is already registered. Try logging in.';
      case 'weak-password':
        return 'Password is too weak. Use at least 8 characters.';
      case 'invalid-email':
        return 'Please enter a valid email address.';
      case 'network-request-failed':
        return 'No internet connection. Please check your network.';
      case 'too-many-requests':
        return 'Too many attempts. Please wait a moment and try again.';
      case 'user-disabled':
        return 'This account has been disabled. Contact support.';
      case 'operation-not-allowed':
        return 'This sign-in method is not enabled.';
      case 'requires-recent-login':
        return 'Please log out and log back in to continue.';
      case 'account-exists-with-different-credential':
        return 'An account already exists with this email using a different sign-in method.';
      default:
        return 'Something went wrong. Please try again.';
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
      return getFirebaseErrorMessage(error.code);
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
