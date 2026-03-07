import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../../core/constants/firebase_constants.dart';

/// Firestore operations for profile (no Storage — using Firestore-only)
class FirebaseProfileDatasource {
  final FirebaseFirestore _firestore;

  FirebaseProfileDatasource({
    FirebaseFirestore? firestore,
  }) : _firestore = firestore ?? FirebaseFirestore.instance;

  /// Get user data
  Future<Map<String, dynamic>?> getUser(String userId) async {
    final doc = await _firestore
        .collection(FirebaseConstants.usersCollection)
        .doc(userId)
        .get();
    if (!doc.exists) return null;
    return doc.data();
  }

  /// Update user data (FR06)
  Future<void> updateUser(String userId, Map<String, dynamic> data) async {
    await _firestore
        .collection(FirebaseConstants.usersCollection)
        .doc(userId)
        .update(data);
  }

  /// Delete user account
  Future<void> deleteAccount(String userId) async {
    await _firestore
        .collection(FirebaseConstants.usersCollection)
        .doc(userId)
        .delete();
  }
}
