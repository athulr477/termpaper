import 'package:firebase_auth/firebase_auth.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/firebase_auth_datasource.dart';
import '../models/user_model.dart';

/// Concrete implementation of [AuthRepository] using Firebase
class AuthRepositoryImpl implements AuthRepository {
  final FirebaseAuthDatasource _datasource;

  AuthRepositoryImpl({FirebaseAuthDatasource? datasource})
      : _datasource = datasource ?? FirebaseAuthDatasource();

  @override
  Future<UserCredential> signInWithEmail(String email, String password) {
    return _datasource.signInWithEmail(email, password);
  }

  @override
  Future<UserCredential> registerWithEmail(String email, String password) {
    return _datasource.registerWithEmail(email, password);
  }

  @override
  Future<UserCredential?> signInWithGoogle() {
    return _datasource.signInWithGoogle();
  }

  @override
  Future<void> resetPassword(String email) {
    return _datasource.resetPassword(email);
  }

  @override
  Future<void> signOut() {
    return _datasource.signOut();
  }

  @override
  User? get currentUser => _datasource.currentUser;

  @override
  Stream<User?> get authStateChanges => _datasource.authStateChanges;

  @override
  Future<void> createUserDocument(UserModel user) {
    return _datasource.createUserDocument(user);
  }

  @override
  Future<UserModel?> getUserDocument(String userId) {
    return _datasource.getUserDocument(userId);
  }

  @override
  Future<void> updateLastLogin(String userId) {
    return _datasource.updateLastLogin(userId);
  }

  @override
  Future<bool> userDocumentExists(String userId) {
    return _datasource.userDocumentExists(userId);
  }
}
