import '../../domain/repositories/profile_repository.dart';
import '../datasources/firebase_profile_datasource.dart';

/// Profile repository implementation
class ProfileRepositoryImpl implements ProfileRepository {
  final FirebaseProfileDatasource _datasource;

  ProfileRepositoryImpl({FirebaseProfileDatasource? datasource})
      : _datasource = datasource ?? FirebaseProfileDatasource();

  @override
  Future<Map<String, dynamic>?> getUser(String userId) {
    return _datasource.getUser(userId);
  }

  @override
  Future<void> updateUser(String userId, Map<String, dynamic> data) {
    return _datasource.updateUser(userId, data);
  }

  @override
  Future<void> deleteAccount(String userId) {
    return _datasource.deleteAccount(userId);
  }
}
