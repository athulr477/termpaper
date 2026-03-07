import '../../domain/repositories/project_repository.dart';
import '../datasources/firebase_project_datasource.dart';
import '../models/project_model.dart';
import '../models/project_member_model.dart';

/// Project repository implementation
class ProjectRepositoryImpl implements ProjectRepository {
  final FirebaseProjectDatasource _datasource;

  ProjectRepositoryImpl({FirebaseProjectDatasource? datasource})
      : _datasource = datasource ?? FirebaseProjectDatasource();

  @override
  Stream<List<ProjectModel>> getUserProjects(String userId) {
    return _datasource.getUserProjects(userId);
  }

  @override
  Future<ProjectModel?> getProject(String projectId) {
    return _datasource.getProject(projectId);
  }

  @override
  Future<String> createProject(ProjectModel project) {
    return _datasource.createProject(project);
  }

  @override
  Future<void> updateProject(ProjectModel project) {
    return _datasource.updateProject(project);
  }

  @override
  Future<void> deleteProject(String projectId) {
    return _datasource.deleteProject(projectId);
  }

  @override
  Future<void> joinProject(String projectId, ProjectMemberModel member) {
    return _datasource.addMember(projectId, member);
  }

  @override
  Future<void> leaveProject(String projectId, String userId) {
    return _datasource.removeMember(projectId, userId);
  }

  @override
  Future<bool> projectExists(String projectId) {
    return _datasource.projectExists(projectId);
  }
}
