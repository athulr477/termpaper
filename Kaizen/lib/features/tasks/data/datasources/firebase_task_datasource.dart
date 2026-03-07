import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../../core/constants/firebase_constants.dart';
import '../models/task_model.dart';
import '../models/comment_model.dart';

/// Firestore operations for tasks and comments
class FirebaseTaskDatasource {
  final FirebaseFirestore _firestore;

  FirebaseTaskDatasource({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  CollectionReference get _tasksRef =>
      _firestore.collection(FirebaseConstants.tasksCollection);

  /// Get tasks stream for a project
  Stream<List<TaskModel>> getProjectTasks(String projectId) {
    return _tasksRef
        .where(FirebaseConstants.fieldProjectId, isEqualTo: projectId)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => TaskModel.fromFirestore(doc)).toList());
  }

  /// Get backlog tasks (not in sprint).
  /// Uses single-field query to avoid composite index requirement;
  /// filters inSprint client-side.
  Stream<List<TaskModel>> getBacklogTasks(String projectId) {
    return _tasksRef
        .where(FirebaseConstants.fieldProjectId, isEqualTo: projectId)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => TaskModel.fromFirestore(doc))
            .where((task) => !task.inSprint)
            .toList());
  }

  /// Get sprint tasks.
  /// Includes projectId in the query so Firestore security rules can
  /// validate project membership for collection queries.
  Stream<List<TaskModel>> getSprintTasks(String sprintId, String projectId) {
    return _tasksRef
        .where(FirebaseConstants.fieldProjectId, isEqualTo: projectId)
        .where(FirebaseConstants.fieldSprintId, isEqualTo: sprintId)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => TaskModel.fromFirestore(doc)).toList());
  }

  /// Get single task
  Future<TaskModel?> getTask(String taskId) async {
    final doc = await _tasksRef.doc(taskId).get();
    if (!doc.exists) return null;
    return TaskModel.fromFirestore(doc);
  }

  /// Create task
  Future<String> createTask(TaskModel task) async {
    await _tasksRef.doc(task.id).set(task.toJson());
    return task.id;
  }

  /// Update task
  Future<void> updateTask(TaskModel task) async {
    await _tasksRef.doc(task.id).update(task.toJson());
  }

  /// Delete task
  Future<void> deleteTask(String taskId) async {
    // Delete all comments
    final comments = await _tasksRef
        .doc(taskId)
        .collection(FirebaseConstants.commentsSubcollection)
        .get();
    for (final doc in comments.docs) {
      await doc.reference.delete();
    }
    // Delete task
    await _tasksRef.doc(taskId).delete();
  }

  /// Add task to sprint
  Future<void> addToSprint(String taskId, String sprintId) async {
    await _tasksRef.doc(taskId).update({
      FirebaseConstants.fieldInSprint: true,
      FirebaseConstants.fieldSprintId: sprintId,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  /// Remove task from sprint
  Future<void> removeFromSprint(String taskId) async {
    await _tasksRef.doc(taskId).update({
      FirebaseConstants.fieldInSprint: false,
      FirebaseConstants.fieldSprintId: null,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  /// Get comments stream for a task (FR25)
  Stream<List<CommentModel>> getComments(String taskId) {
    return _tasksRef
        .doc(taskId)
        .collection(FirebaseConstants.commentsSubcollection)
        .orderBy(FirebaseConstants.fieldCreatedAt)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => CommentModel.fromFirestore(doc))
            .toList());
  }

  /// Add comment (FR25)
  Future<void> addComment(CommentModel comment) async {
    await _tasksRef
        .doc(comment.taskId)
        .collection(FirebaseConstants.commentsSubcollection)
        .doc(comment.id)
        .set(comment.toJson());
  }
}
