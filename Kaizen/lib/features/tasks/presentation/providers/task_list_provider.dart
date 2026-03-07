import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/firebase_task_datasource.dart';
import '../../data/models/task_model.dart';
import '../../data/models/comment_model.dart';
import '../../data/repositories/task_repository_impl.dart';
import '../../domain/repositories/task_repository.dart';

/// Task datasource provider
final taskDatasourceProvider = Provider<FirebaseTaskDatasource>((ref) {
  return FirebaseTaskDatasource();
});

/// Task repository provider
final taskRepositoryProvider = Provider<TaskRepository>((ref) {
  return TaskRepositoryImpl();
});

/// Project tasks stream
final projectTasksProvider =
    StreamProvider.family<List<TaskModel>, String>((ref, projectId) {
  return FirebaseTaskDatasource().getProjectTasks(projectId);
});

/// Backlog tasks (not in sprint) stream
final backlogTasksProvider =
    StreamProvider.family<List<TaskModel>, String>((ref, projectId) {
  return FirebaseTaskDatasource().getBacklogTasks(projectId);
});

/// Sprint tasks stream – keyed by (sprintId, projectId) so the Firestore
/// query includes projectId, which the security rules require.
final sprintTasksProvider = StreamProvider.family<List<TaskModel>,
    ({String sprintId, String projectId})>((ref, params) {
  return FirebaseTaskDatasource()
      .getSprintTasks(params.sprintId, params.projectId);
});

/// Comments stream for a task
final commentsProvider =
    StreamProvider.family<List<CommentModel>, String>((ref, taskId) {
  return FirebaseTaskDatasource().getComments(taskId);
});
