import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/firebase_profile_datasource.dart';
import '../../data/repositories/profile_repository_impl.dart';
import '../../../auth/data/models/user_model.dart';
import '../../../../core/constants/firebase_constants.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

/// Profile datasource provider
final profileDatasourceProvider = Provider<FirebaseProfileDatasource>((ref) {
  return FirebaseProfileDatasource();
});

/// Profile repository provider
final profileRepositoryProvider = Provider<ProfileRepositoryImpl>((ref) {
  return ProfileRepositoryImpl();
});

/// Current user profile stream
final userProfileProvider = StreamProvider<UserModel?>((ref) {
  final userId = FirebaseAuth.instance.currentUser?.uid;
  if (userId == null) return Stream.value(null);

  return FirebaseFirestore.instance
      .collection(FirebaseConstants.usersCollection)
      .doc(userId)
      .snapshots()
      .map((doc) {
    if (!doc.exists) return null;
    return UserModel.fromFirestore(doc);
  });
});

/// Profile actions controller
class ProfileController extends AsyncNotifier<void> {
  @override
  FutureOr<void> build() {}

  /// Set loading state manually (e.g. for multi-step operations)
  void setLoading(bool loading) {
    state = loading ? const AsyncLoading() : const AsyncData(null);
  }

  /// FR06: Update profile
  Future<bool> updateProfile({
    required String name,
    required String surname,
    String? photoUrl,
  }) async {
    state = const AsyncLoading();
    try {
      final userId = FirebaseAuth.instance.currentUser?.uid;
      if (userId == null) throw Exception('Not authenticated');

      final datasource = ref.read(profileDatasourceProvider);
      final updates = <String, dynamic>{
        FirebaseConstants.fieldName: name,
        FirebaseConstants.fieldSurname: surname,
      };
      if (photoUrl != null) {
        updates['photoUrl'] = photoUrl;
      }
      await datasource.updateUser(userId, updates);

      state = const AsyncData(null);
      return true;
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
      return false;
    }
  }
}

/// Provider for profile controller
final profileControllerProvider =
    AsyncNotifierProvider<ProfileController, void>(
  () => ProfileController(),
);
