import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../../../core/constants/firebase_constants.dart';
import '../../../../core/utils/permission_helper.dart';
import '../../data/datasources/firebase_sprint_datasource.dart';
import '../../data/models/sprint_model.dart';
import '../../data/repositories/sprint_repository_impl.dart';
import '../../domain/repositories/sprint_repository.dart';

/// Sprint datasource provider
final sprintDatasourceProvider = Provider<FirebaseSprintDatasource>((ref) {
  return FirebaseSprintDatasource();
});

/// Sprint repository provider
final sprintRepositoryProvider = Provider<SprintRepository>((ref) {
  return SprintRepositoryImpl();
});

/// Project sprints stream
final projectSprintsProvider =
    StreamProvider.family<List<SprintModel>, String>((ref, projectId) {
  return FirebaseSprintDatasource().getProjectSprints(projectId);
});

/// Active sprint for a project
final activeSprintProvider =
    FutureProvider.family<SprintModel?, String>((ref, projectId) {
  return FirebaseSprintDatasource().getActiveSprint(projectId);
});

/// Sprint controller
class SprintController extends AsyncNotifier<void> {
  @override
  FutureOr<void> build() {}

  /// FR18: Create sprint (Scrum Master or Normal user only)
  Future<bool> createSprint({
    required String projectId,
    required String title,
    required DateTime startDate,
    required DateTime endDate,
    List<String> taskIds = const [],
  }) async {
    state = const AsyncLoading();
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) throw Exception('Not authenticated');

      // Role check: only SM (work) or any member (personal)
      final project = await PermissionHelper.getProjectOrThrow(projectId);
      if (!PermissionHelper.canManageSprint(project, user.uid)) {
        throw Exception('Only the Scrum Master can create sprints');
      }

      final sprintId = const Uuid().v4();
      final sprint = SprintModel(
        id: sprintId,
        projectId: projectId,
        title: title,
        taskIds: taskIds,
        status: SprintStatus.planning,
        startDate: startDate,
        endDate: endDate,
        createdAt: DateTime.now(),
        createdBy: user.uid,
      );

      final datasource = ref.read(sprintDatasourceProvider);
      await datasource.createSprint(sprint);

      // If tasks were added, mark them as in-sprint
      for (final taskId in taskIds) {
        await FirebaseFirestore.instance
            .collection(FirebaseConstants.tasksCollection)
            .doc(taskId)
            .update({
          FirebaseConstants.fieldInSprint: true,
          FirebaseConstants.fieldSprintId: sprintId,
        });
      }

      // Invalidate sprint providers so UI refreshes
      ref.invalidate(activeSprintProvider(projectId));
      ref.invalidate(projectSprintsProvider(projectId));

      state = const AsyncData(null);
      return true;
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
      return false;
    }
  }

  /// FR19: Start sprint (Scrum Master or Normal user only)
  Future<bool> startSprint(String sprintId, String projectId) async {
    state = const AsyncLoading();
    try {
      final datasource = ref.read(sprintDatasourceProvider);

      // Role check
      final uid = PermissionHelper.getCurrentUidOrThrow();
      final project = await PermissionHelper.getProjectOrThrow(projectId);
      if (!PermissionHelper.canManageSprint(project, uid)) {
        throw Exception('Only the Scrum Master can start sprints');
      }

      // Ensure no other *active* sprint (exclude planning sprints and this sprint)
      final sprints = await datasource.getProjectSprintsList(projectId);
      final otherActive = sprints
          .where((s) => s.status == SprintStatus.active && s.id != sprintId)
          .firstOrNull;
      if (otherActive != null) {
        throw Exception('Another sprint is already active');
      }

      await datasource.startSprint(sprintId);

      // Update project's currentSprintId
      await FirebaseFirestore.instance
          .collection(FirebaseConstants.projectsCollection)
          .doc(projectId)
          .update({'currentSprintId': sprintId});

      // Invalidate sprint providers so UI refreshes
      ref.invalidate(activeSprintProvider(projectId));
      ref.invalidate(projectSprintsProvider(projectId));

      state = const AsyncData(null);
      return true;
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
      return false;
    }
  }

  /// FR20: Complete sprint (Scrum Master or Normal user only)
  Future<bool> completeSprint(String sprintId, String projectId) async {
    state = const AsyncLoading();
    try {
      // Role check
      final uid = PermissionHelper.getCurrentUidOrThrow();
      final project = await PermissionHelper.getProjectOrThrow(projectId);
      if (!PermissionHelper.canManageSprint(project, uid)) {
        throw Exception('Only the Scrum Master can complete sprints');
      }

      final datasource = ref.read(sprintDatasourceProvider);
      await datasource.completeSprint(sprintId);

      // Move incomplete tasks back to backlog
      final tasks = await FirebaseFirestore.instance
          .collection(FirebaseConstants.tasksCollection)
          .where(FirebaseConstants.fieldSprintId, isEqualTo: sprintId)
          .where(FirebaseConstants.fieldStatus, isNotEqualTo: 'done')
          .get();

      for (final doc in tasks.docs) {
        await doc.reference.update({
          FirebaseConstants.fieldInSprint: false,
          FirebaseConstants.fieldSprintId: null,
        });
      }

      // Clear currentSprintId from project
      await FirebaseFirestore.instance
          .collection(FirebaseConstants.projectsCollection)
          .doc(projectId)
          .update({'currentSprintId': null});

      // Invalidate sprint providers so UI refreshes
      ref.invalidate(activeSprintProvider(projectId));
      ref.invalidate(projectSprintsProvider(projectId));

      HapticFeedback.mediumImpact();
      state = const AsyncData(null);
      return true;
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
      return false;
    }
  }

  /// FR18/19/20: Edit sprint details (title, start date, end date)
  Future<bool> editSprint({
    required String sprintId,
    required String projectId,
    String? title,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    state = const AsyncLoading();
    try {
      final uid = PermissionHelper.getCurrentUidOrThrow();
      final project = await PermissionHelper.getProjectOrThrow(projectId);
      if (!PermissionHelper.canManageSprint(project, uid)) {
        throw Exception('Only the Scrum Master can edit sprints');
      }

      final datasource = ref.read(sprintDatasourceProvider);
      final existing = await datasource.getSprint(sprintId);
      if (existing == null) throw Exception('Sprint not found');

      final updated = existing.copyWith(
        title: title ?? existing.title,
        startDate: startDate ?? existing.startDate,
        endDate: endDate ?? existing.endDate,
      );

      await datasource.updateSprint(updated);

      ref.invalidate(activeSprintProvider(projectId));
      ref.invalidate(projectSprintsProvider(projectId));

      state = const AsyncData(null);
      return true;
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
      return false;
    }
  }

  /// Add task to sprint (Product Owner or Normal user only)
  Future<bool> addTaskToSprint(
      String taskId, String sprintId) async {
    state = const AsyncLoading();
    try {
      final datasource = ref.read(sprintDatasourceProvider);
      final sprint = await datasource.getSprint(sprintId);
      if (sprint == null) throw Exception('Sprint not found');

      // Role check: only PO (work) or any member (personal)
      final uid = PermissionHelper.getCurrentUidOrThrow();
      final project =
          await PermissionHelper.getProjectOrThrow(sprint.projectId);
      if (!PermissionHelper.canManageTask(project, uid)) {
        throw Exception(
            'Only the Product Owner can add tasks to sprints');
      }

      // Update sprint with new taskId
      await datasource.updateSprint(sprint.copyWith(
        taskIds: [...sprint.taskIds, taskId],
      ));

      // Mark task as in-sprint
      await FirebaseFirestore.instance
          .collection(FirebaseConstants.tasksCollection)
          .doc(taskId)
          .update({
        FirebaseConstants.fieldInSprint: true,
        FirebaseConstants.fieldSprintId: sprintId,
      });

      state = const AsyncData(null);
      return true;
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
      return false;
    }
  }

  /// Remove task from sprint (Product Owner or Normal user only)
  Future<bool> removeTaskFromSprint(
      String taskId, String sprintId) async {
    state = const AsyncLoading();
    try {
      // Role check
      final uid = PermissionHelper.getCurrentUidOrThrow();
      final sprintDoc = await FirebaseFirestore.instance
          .collection(FirebaseConstants.sprintsCollection)
          .doc(sprintId)
          .get();
      if (sprintDoc.exists) {
        final projectId = sprintDoc.data()?['projectId'] as String?;
        if (projectId != null) {
          final project =
              await PermissionHelper.getProjectOrThrow(projectId);
          if (!PermissionHelper.canManageTask(project, uid)) {
            throw Exception(
                'Only the Product Owner can remove tasks from sprints');
          }
        }
      }

      // Update sprint taskIds
      await FirebaseFirestore.instance
          .collection(FirebaseConstants.sprintsCollection)
          .doc(sprintId)
          .update({
        'taskIds': FieldValue.arrayRemove([taskId]),
      });

      // Unmark task
      await FirebaseFirestore.instance
          .collection(FirebaseConstants.tasksCollection)
          .doc(taskId)
          .update({
        FirebaseConstants.fieldInSprint: false,
        FirebaseConstants.fieldSprintId: null,
      });

      state = const AsyncData(null);
      return true;
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
      return false;
    }
  }
}

/// Provider for sprint controller
final sprintControllerProvider =
    AsyncNotifierProvider<SprintController, void>(
  () => SprintController(),
);
