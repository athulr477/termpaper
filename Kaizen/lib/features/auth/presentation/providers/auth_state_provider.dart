import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/firebase_constants.dart';
import '../../data/models/user_model.dart';
import '../../data/datasources/firebase_auth_datasource.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../domain/repositories/auth_repository.dart';

/// Provider for auth repository
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepositoryImpl();
});

/// Provider for the Firebase Auth datasource
final authDatasourceProvider = Provider<FirebaseAuthDatasource>((ref) {
  return FirebaseAuthDatasource();
});

/// Stream provider watching auth state changes
final authStateProvider = StreamProvider<User?>((ref) {
  return FirebaseAuth.instance.authStateChanges();
});

/// Provider for current user model from Firestore
final currentUserProvider = FutureProvider<UserModel?>((ref) async {
  final authState = ref.watch(authStateProvider);
  final user = authState.value;
  if (user == null) {
    debugPrint('[currentUserProvider] No auth user → returning null');
    return null;
  }

  debugPrint('[currentUserProvider] Fetching Firestore doc for uid=${user.uid}');

  final doc = await FirebaseFirestore.instance
      .collection(FirebaseConstants.usersCollection)
      .doc(user.uid)
      .get();

  if (!doc.exists || doc.data() == null) {
    debugPrint('[currentUserProvider] Firestore doc NOT FOUND for uid=${user.uid}');
    return null;
  }

  final userModel = UserModel.fromFirestore(doc);
  debugPrint('[currentUserProvider] User loaded: uid=${userModel.id}, '
      'userType=${userModel.userType.name}, '
      'scrumRole=${userModel.scrumRole?.name}, '
      'email=${userModel.email}');
  return userModel;
});
