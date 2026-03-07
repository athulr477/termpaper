import 'package:firebase_auth/firebase_auth.dart';
import '../../data/models/user_model.dart';

/// Abstract repository interface for authentication operations
abstract class AuthRepository {
  /// Sign in with email and password (FR02)
  Future<UserCredential> signInWithEmail(String email, String password);

  /// Register with email and password (FR01)
  Future<UserCredential> registerWithEmail(String email, String password);

  /// Sign in with Google (FR03)
  Future<UserCredential?> signInWithGoogle();

  /// Reset password (FR04)
  Future<void> resetPassword(String email);

  /// Sign out
  Future<void> signOut();

  /// Get current Firebase user
  User? get currentUser;

  /// Stream of auth state changes
  Stream<User?> get authStateChanges;

  /// Create user document in Firestore
  Future<void> createUserDocument(UserModel user);

  /// Get user document from Firestore
  Future<UserModel?> getUserDocument(String userId);

  /// Update last login timestamp
  Future<void> updateLastLogin(String userId);

  /// Check if user document exists
  Future<bool> userDocumentExists(String userId);
}
