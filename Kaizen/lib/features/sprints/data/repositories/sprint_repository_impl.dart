import '../../domain/repositories/sprint_repository.dart';
import '../datasources/firebase_sprint_datasource.dart';
import '../models/sprint_model.dart';

/// Sprint repository implementation
class SprintRepositoryImpl implements SprintRepository {
  final FirebaseSprintDatasource _datasource;

  SprintRepositoryImpl({FirebaseSprintDatasource? datasource})
      : _datasource = datasource ?? FirebaseSprintDatasource();

  @override
  Stream<List<SprintModel>> getProjectSprints(String projectId) {
    return _datasource.getProjectSprints(projectId);
  }

  @override
  Future<SprintModel?> getActiveSprint(String projectId) {
    return _datasource.getActiveSprint(projectId);
  }

  @override
  Future<SprintModel?> getSprint(String sprintId) {
    return _datasource.getSprint(sprintId);
  }

  @override
  Future<String> createSprint(SprintModel sprint) {
    return _datasource.createSprint(sprint);
  }

  @override
  Future<void> updateSprint(SprintModel sprint) {
    return _datasource.updateSprint(sprint);
  }

  @override
  Future<void> startSprint(String sprintId) {
    return _datasource.startSprint(sprintId);
  }

  @override
  Future<void> completeSprint(String sprintId) {
    return _datasource.completeSprint(sprintId);
  }

  @override
  Future<void> deleteSprint(String sprintId) {
    return _datasource.deleteSprint(sprintId);
  }
}
