/// Abstract profile repository interface
abstract class ProfileRepository {
  /// Get user profile by Firebase UID
  Future<Map<String, dynamic>?> getUser(String userId);

  /// Update user profile (FR06)
  Future<void> updateUser(String userId, Map<String, dynamic> data);

  /// Delete user account
  Future<void> deleteAccount(String userId);
}
