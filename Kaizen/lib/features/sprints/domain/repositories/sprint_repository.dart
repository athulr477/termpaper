import '../../data/models/sprint_model.dart';

/// Abstract sprint repository interface
abstract class SprintRepository {
  /// Get sprints for a project
  Stream<List<SprintModel>> getProjectSprints(String projectId);

  /// Get active sprint for a project
  Future<SprintModel?> getActiveSprint(String projectId);

  /// Get sprint by ID
  Future<SprintModel?> getSprint(String sprintId);

  /// Create sprint (FR18)
  Future<String> createSprint(SprintModel sprint);

  /// Update sprint
  Future<void> updateSprint(SprintModel sprint);

  /// Start sprint (FR19)
  Future<void> startSprint(String sprintId);

  /// Complete sprint (FR20)
  Future<void> completeSprint(String sprintId);

  /// Delete sprint
  Future<void> deleteSprint(String sprintId);
}
