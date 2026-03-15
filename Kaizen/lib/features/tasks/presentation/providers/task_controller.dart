import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../../../core/constants/firebase_constants.dart';
import '../../../../core/utils/permission_helper.dart';
import '../../data/models/task_model.dart';
import '../../data/models/comment_model.dart';
import 'task_list_provider.dart';

/// Task actions controller
class TaskController extends AsyncNotifier<void> {
  @override
  FutureOr<void> build() {}

  /// FR23: Create a new task (Product Owner or Normal user only)
  Future<bool> createTask({
    required String projectId,
    required String title,
    String description = '',
    TaskPriority priority = TaskPriority.medium,
    int? storyPoints,
    String? assignedToUserId,
  }) async {
    state = const AsyncLoading();
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) throw Exception('Not authenticated');

      // Role check: only PO (work) or any member (personal)
      final project = await PermissionHelper.getProjectOrThrow(projectId);
      if (!PermissionHelper.canManageTask(project, user.uid)) {
        throw Exception('Only the Product Owner can create tasks');
      }

      final taskId = const Uuid().v4();
      final task = TaskModel(
        id: taskId,
        projectId: projectId,
        title: title,
        description: description,
        priority: priority,
        storyPoints: storyPoints,
        assignedToUserId: assignedToUserId,
        status: TaskStatus.toDo,
        inSprint: false,
        createdBy: user.uid,
        createdAt: DateTime.now(),
      );

      final datasource = ref.read(taskDatasourceProvider);
      await datasource.createTask(task);

      // Add task ID to project
      await FirebaseFirestore.instance
          .collection(FirebaseConstants.projectsCollection)
          .doc(projectId)
          .update({
        'taskIds': FieldValue.arrayUnion([taskId]),
      });

      state = const AsyncData(null);
      return true;
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
      return false;
    }
  }

  /// FR22: Update task (Product Owner or Normal user only)
  Future<bool> updateTask({
    required String taskId,
    String? title,
    String? description,
    TaskPriority? priority,
    int? storyPoints,
    String? assignedToUserId,
    TaskStatus? status,
  }) async {
    state = const AsyncLoading();
    try {
      final datasource = ref.read(taskDatasourceProvider);
      final existing = await datasource.getTask(taskId);
      if (existing == null) throw Exception('Task not found');

      // Role check
      final uid = PermissionHelper.getCurrentUidOrThrow();
      final project =
          await PermissionHelper.getProjectOrThrow(existing.projectId);

      // Status-only change: PO or Developer allowed
      final isStatusOnlyChange = status != null &&
          title == null &&
          description == null &&
          priority == null &&
          storyPoints == null &&
          assignedToUserId == null;

      if (isStatusOnlyChange) {
        if (!PermissionHelper.canChangeTaskStatus(project, uid)) {
          throw Exception('You do not have permission to change task status');
        }
      } else {
        // Full edit: only PO or Normal
        if (!PermissionHelper.canManageTask(project, uid)) {
          throw Exception('Only the Product Owner can edit tasks');
        }
      }

      final updated = existing.copyWith(
        title: title ?? existing.title,
        description: description ?? existing.description,
        priority: priority ?? existing.priority,
        storyPoints: storyPoints ?? existing.storyPoints,
        assignedToUserId: assignedToUserId ?? existing.assignedToUserId,
        status: status ?? existing.status,
        updatedAt: DateTime.now(),
      );

      await datasource.updateTask(updated);
      HapticFeedback.lightImpact();
      state = const AsyncData(null);
      return true;
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
      return false;
    }
  }

  /// FR24: Delete task (Product Owner or Normal user only)
  Future<bool> deleteTask(String taskId, String projectId) async {
    state = const AsyncLoading();
    try {
      // Role check
      final uid = PermissionHelper.getCurrentUidOrThrow();
      final project = await PermissionHelper.getProjectOrThrow(projectId);
      if (!PermissionHelper.canManageTask(project, uid)) {
        throw Exception('Only the Product Owner can delete tasks');
      }

      final datasource = ref.read(taskDatasourceProvider);
      await datasource.deleteTask(taskId);

      // Remove task ID from project
      await FirebaseFirestore.instance
          .collection(FirebaseConstants.projectsCollection)
          .doc(projectId)
          .update({
        'taskIds': FieldValue.arrayRemove([taskId]),
      });

      state = const AsyncData(null);
      return true;
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
      return false;
    }
  }

  /// FR24: Add task to sprint (Product Owner or Normal user only)
  Future<bool> addToSprint(String taskId, String sprintId) async {
    state = const AsyncLoading();
    try {
      final datasource = ref.read(taskDatasourceProvider);

      // Look up task to get projectId for role check
      final task = await datasource.getTask(taskId);
      if (task == null) throw Exception('Task not found');

      final uid = PermissionHelper.getCurrentUidOrThrow();
      final project =
          await PermissionHelper.getProjectOrThrow(task.projectId);
      if (!PermissionHelper.canManageTask(project, uid)) {
        throw Exception(
            'Only the Product Owner can add tasks to sprints');
      }

      await datasource.addToSprint(taskId, sprintId);

      // Add task to sprint's taskIds
      await FirebaseFirestore.instance
          .collection(FirebaseConstants.sprintsCollection)
          .doc(sprintId)
          .update({
        'taskIds': FieldValue.arrayUnion([taskId]),
      });

      state = const AsyncData(null);
      return true;
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
      return false;
    }
  }

  /// FR24: Remove task from sprint (Product Owner or Normal user only)
  Future<bool> removeFromSprint(String taskId, String sprintId) async {
    state = const AsyncLoading();
    try {
      final datasource = ref.read(taskDatasourceProvider);

      // Role check
      final task = await datasource.getTask(taskId);
      if (task == null) throw Exception('Task not found');

      final uid = PermissionHelper.getCurrentUidOrThrow();
      final project =
          await PermissionHelper.getProjectOrThrow(task.projectId);
      if (!PermissionHelper.canManageTask(project, uid)) {
        throw Exception(
            'Only the Product Owner can remove tasks from sprints');
      }

      await datasource.removeFromSprint(taskId);

      // Remove task from sprint's taskIds
      await FirebaseFirestore.instance
          .collection(FirebaseConstants.sprintsCollection)
          .doc(sprintId)
          .update({
        'taskIds': FieldValue.arrayRemove([taskId]),
      });

      state = const AsyncData(null);
      return true;
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
      return false;
    }
  }

  /// FR25: Add comment (Product Owner, Developer, or Normal user only)
  /// Scrum Master can view comments but cannot add them.
  Future<bool> addComment({
    required String taskId,
    required String text,
  }) async {
    state = const AsyncLoading();
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) throw Exception('Not authenticated');

      // Look up task to get projectId
      final taskDatasource = ref.read(taskDatasourceProvider);
      final task = await taskDatasource.getTask(taskId);
      if (task != null) {
        final project =
            await PermissionHelper.getProjectOrThrow(task.projectId);
        if (!PermissionHelper.canComment(project, user.uid)) {
          throw Exception('Your role does not allow commenting');
        }
      }

      // Get user name
      final userDoc = await FirebaseFirestore.instance
          .collection(FirebaseConstants.usersCollection)
          .doc(user.uid)
          .get();
      final userData = userDoc.data() ?? {};

      final comment = CommentModel(
        id: const Uuid().v4(),
        taskId: taskId,
        userId: user.uid,
        userName: '${userData['name'] ?? ''} ${userData['surname'] ?? ''}'.trim(),
        userPhotoUrl: userData['photoUrl'] as String?,
        text: text,
        createdAt: DateTime.now(),
      );

      final datasource = ref.read(taskDatasourceProvider);
      await datasource.addComment(comment);

      state = const AsyncData(null);
      return true;
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
      return false;
    }
  }
}

/// Provider for task controller
final taskControllerProvider =
    AsyncNotifierProvider<TaskController, void>(
  () => TaskController(),
);
