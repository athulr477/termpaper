import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Holds Google sign-in data for new users who need to complete registration.
///
/// Non-null when a Google-authenticated user has no Firestore document
/// and must finish the full registration flow (FR01 + FR03).
class GoogleRegistrationData {
  final String email;
  final String name;
  final String surname;
  final String? photoUrl;
  final AuthCredential credential;

  GoogleRegistrationData({
    required this.email,
    required this.name,
    required this.surname,
    this.photoUrl,
    required this.credential,
  });
}

/// Provider holding pending Google registration data.
/// Non-null → user must complete registration before accessing the app.
final googleRegistrationDataProvider =
    StateProvider<GoogleRegistrationData?>((ref) => null);
