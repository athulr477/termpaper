import '../../data/models/project_model.dart';
import '../../data/models/project_member_model.dart';

/// Abstract project repository interface
abstract class ProjectRepository {
  /// Get all projects for current user
  Stream<List<ProjectModel>> getUserProjects(String userId);

  /// Get a single project by ID
  Future<ProjectModel?> getProject(String projectId);

  /// Create a new project (FR09, FR11)
  Future<String> createProject(ProjectModel project);

  /// Update project details (FR07)
  Future<void> updateProject(ProjectModel project);

  /// Delete a project (FR17)
  Future<void> deleteProject(String projectId);

  /// Join a project (FR09, FR12, FR13)
  Future<void> joinProject(String projectId, ProjectMemberModel member);

  /// Leave a project (FR10, FR16)
  Future<void> leaveProject(String projectId, String userId);

  /// Check if project exists
  Future<bool> projectExists(String projectId);
}
