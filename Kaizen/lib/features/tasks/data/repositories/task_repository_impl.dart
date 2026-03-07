import '../../domain/repositories/task_repository.dart';
import '../datasources/firebase_task_datasource.dart';
import '../models/task_model.dart';
import '../models/comment_model.dart';

/// Task repository implementation
class TaskRepositoryImpl implements TaskRepository {
  final FirebaseTaskDatasource _datasource;

  TaskRepositoryImpl({FirebaseTaskDatasource? datasource})
      : _datasource = datasource ?? FirebaseTaskDatasource();

  @override
  Stream<List<TaskModel>> getProjectTasks(String projectId) {
    return _datasource.getProjectTasks(projectId);
  }

  @override
  Future<TaskModel?> getTask(String taskId) {
    return _datasource.getTask(taskId);
  }

  @override
  Future<String> createTask(TaskModel task) {
    return _datasource.createTask(task);
  }

  @override
  Future<void> updateTask(TaskModel task) {
    return _datasource.updateTask(task);
  }

  @override
  Future<void> deleteTask(String taskId) {
    return _datasource.deleteTask(taskId);
  }

  @override
  Future<void> addToSprint(String taskId, String sprintId) {
    return _datasource.addToSprint(taskId, sprintId);
  }

  @override
  Future<void> removeFromSprint(String taskId) {
    return _datasource.removeFromSprint(taskId);
  }

  @override
  Stream<List<CommentModel>> getComments(String taskId) {
    return _datasource.getComments(taskId);
  }

  @override
  Future<void> addComment(CommentModel comment) {
    return _datasource.addComment(comment);
  }
}
