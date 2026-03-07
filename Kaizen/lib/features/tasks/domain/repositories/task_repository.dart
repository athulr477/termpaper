import '../../data/models/task_model.dart';
import '../../data/models/comment_model.dart';

/// Abstract task repository interface
abstract class TaskRepository {
  /// Get all tasks for a project
  Stream<List<TaskModel>> getProjectTasks(String projectId);

  /// Get a single task by ID
  Future<TaskModel?> getTask(String taskId);

  /// Create a new task (FR23)
  Future<String> createTask(TaskModel task);

  /// Update task (FR22)
  Future<void> updateTask(TaskModel task);

  /// Delete task (FR24)
  Future<void> deleteTask(String taskId);

  /// Add task to sprint (FR24)
  Future<void> addToSprint(String taskId, String sprintId);

  /// Remove task from sprint (FR24)
  Future<void> removeFromSprint(String taskId);

  /// Get comments for a task (FR25)
  Stream<List<CommentModel>> getComments(String taskId);

  /// Add a comment (FR25)
  Future<void> addComment(CommentModel comment);
}
