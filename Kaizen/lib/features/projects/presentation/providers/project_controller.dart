import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../../../core/constants/firebase_constants.dart';
import '../../../../core/utils/permission_helper.dart';
import '../../../auth/data/models/user_model.dart';
import '../../data/models/project_model.dart';
import '../../data/models/project_member_model.dart';
import 'project_list_provider.dart';

/// Project actions controller
class ProjectController extends AsyncNotifier<void> {
  @override
  FutureOr<void> build() {}

  /// FR09, FR11: Create a new project
  Future<bool> createProject({
    required String title,
    String description = '',
    String? photoUrl,
    List<String> inviteEmails = const [],
  }) async {
    state = const AsyncLoading();
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) throw Exception('Not authenticated');

      // Get user model for type/role info
      final userDoc = await FirebaseFirestore.instance
          .collection(FirebaseConstants.usersCollection)
          .doc(user.uid)
          .get();

      if (!userDoc.exists) throw Exception('User not found');
      final userModel = UserModel.fromFirestore(userDoc);

      // Role check: only SM and Normal users can create projects
      if (!PermissionHelper.canCreateProject(userModel)) {
        throw Exception('Your role does not allow creating projects');
      }

      // Determine project mode based on user type (FR14)
      final mode = userModel.userType == UserType.scrumTeam
          ? ProjectMode.work
          : ProjectMode.personal;

      final projectId = const Uuid().v4();
      final member = ProjectMemberModel(
        userId: user.uid,
        name: userModel.name,
        surname: userModel.surname,
        photoUrl: userModel.photoUrl,
        role: userModel.scrumRole?.name,
        joinedAt: DateTime.now(),
      );

      final project = ProjectModel(
        id: projectId,
        title: title,
        description: description,
        photoUrl: photoUrl,
        mode: mode,
        creatorId: user.uid,
        members: [member],
        taskIds: [],
        createdAt: DateTime.now(),
      );

      final datasource = ref.read(projectDatasourceProvider);
      await datasource.createProject(project);

      // Add project to user's projectIds
      await FirebaseFirestore.instance
          .collection(FirebaseConstants.usersCollection)
          .doc(user.uid)
          .update({
        FirebaseConstants.fieldProjectIds: FieldValue.arrayUnion([projectId]),
      });

      // Invite team members by email (FR09)
      for (final email in inviteEmails) {
        try {
          final inviteeDocs = await FirebaseFirestore.instance
              .collection(FirebaseConstants.usersCollection)
              .where(FirebaseConstants.fieldEmail, isEqualTo: email)
              .limit(1)
              .get();

          if (inviteeDocs.docs.isEmpty) continue;

          final inviteeDoc = inviteeDocs.docs.first;
          final inviteeModel = UserModel.fromFirestore(inviteeDoc);

          // Skip if already a member (creator)
          if (inviteeModel.id == user.uid) continue;

          // Validate user type matches project mode
          if (mode == ProjectMode.personal &&
              inviteeModel.userType != UserType.normal) { continue; }
          if (mode == ProjectMode.work &&
              inviteeModel.userType != UserType.scrumTeam) { continue; }

          final inviteeMember = ProjectMemberModel(
            userId: inviteeModel.id,
            name: inviteeModel.name,
            surname: inviteeModel.surname,
            photoUrl: inviteeModel.photoUrl,
            role: inviteeModel.scrumRole?.name,
            joinedAt: DateTime.now(),
          );

          await datasource.addMember(projectId, inviteeMember);

          await FirebaseFirestore.instance
              .collection(FirebaseConstants.usersCollection)
              .doc(inviteeModel.id)
              .update({
            FirebaseConstants.fieldProjectIds:
                FieldValue.arrayUnion([projectId]),
          });
        } catch (_) {
          // Skip users that can't be invited (not found, type mismatch, etc.)
        }
      }

      state = const AsyncData(null);
      return true;
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
      return false;
    }
  }

  /// FR07: Update project details
  Future<bool> updateProject({
    required String projectId,
    required String title,
    String? description,
    String? photoUrl,
  }) async {
    state = const AsyncLoading();
    try {
      final datasource = ref.read(projectDatasourceProvider);
      final existing = await datasource.getProject(projectId);
      if (existing == null) throw Exception('Project not found');

      // Role check: only SM (work) or any member (personal) can edit
      final uid = PermissionHelper.getCurrentUidOrThrow();
      if (!PermissionHelper.canEditProject(existing, uid)) {
        throw Exception('Only the Scrum Master can edit project details');
      }

      final updated = existing.copyWith(
        title: title,
        description: description ?? existing.description,
        photoUrl: photoUrl ?? existing.photoUrl,
        updatedAt: DateTime.now(),
      );

      await datasource.updateProject(updated);
      state = const AsyncData(null);
      return true;
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
      return false;
    }
  }

  /// FR17: Delete project (Scrum Master or creator only)
  Future<bool> deleteProject(String projectId) async {
    state = const AsyncLoading();
    try {
      final datasource = ref.read(projectDatasourceProvider);
      final project = await datasource.getProject(projectId);
      if (project == null) throw Exception('Project not found');

      // Role check: only SM/creator (work) or creator/sole-member (personal)
      final uid = PermissionHelper.getCurrentUidOrThrow();
      if (!PermissionHelper.canDeleteProject(project, uid)) {
        throw Exception('You do not have permission to delete this project');
      }

      // Remove project from all members' projectIds
      for (final member in project.members) {
        await FirebaseFirestore.instance
            .collection(FirebaseConstants.usersCollection)
            .doc(member.userId)
            .update({
          FirebaseConstants.fieldProjectIds:
              FieldValue.arrayRemove([projectId]),
        });
      }

      // Delete all project tasks
      final tasksSnapshot = await FirebaseFirestore.instance
          .collection(FirebaseConstants.tasksCollection)
          .where(FirebaseConstants.fieldProjectId, isEqualTo: projectId)
          .get();
      for (final doc in tasksSnapshot.docs) {
        await doc.reference.delete();
      }

      // Delete all project sprints
      final sprintsSnapshot = await FirebaseFirestore.instance
          .collection(FirebaseConstants.sprintsCollection)
          .where(FirebaseConstants.fieldProjectId, isEqualTo: projectId)
          .get();
      for (final doc in sprintsSnapshot.docs) {
        await doc.reference.delete();
      }

      // Delete the project
      await datasource.deleteProject(projectId);

      state = const AsyncData(null);
      return true;
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
      return false;
    }
  }

  /// FR09, FR12, FR13: Join a project
  Future<bool> joinProject(String projectId) async {
    state = const AsyncLoading();
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) throw Exception('Not authenticated');

      final datasource = ref.read(projectDatasourceProvider);
      final project = await datasource.getProject(projectId);
      if (project == null) throw Exception('Project not found');

      // Check if user is already a member
      if (project.members.any((m) => m.userId == user.uid)) {
        throw Exception('Already a member of this project');
      }

      // Get user model
      final userDoc = await FirebaseFirestore.instance
          .collection(FirebaseConstants.usersCollection)
          .doc(user.uid)
          .get();
      final userModel = UserModel.fromFirestore(userDoc);

      // FR09/FR12: Validate user type can join this project mode
      if (project.mode == ProjectMode.personal) {
        // Only Normal users can join personal-mode projects
        if (userModel.userType != UserType.normal) {
          throw Exception(
            'Only Normal users can join personal projects',
          );
        }
      } else {
        // Work-mode: only Scrum Team users can join
        if (userModel.userType != UserType.scrumTeam) {
          throw Exception(
            'Only Scrum Team users can join work projects',
          );
        }
      }

      // FR15: Validate role constraints for work projects
      if (project.mode == ProjectMode.work) {
        final role = userModel.scrumRole;
        if (role == ScrumRole.scrumMaster) {
          // Only 1 Scrum Master allowed
          final hasSM = project.members
              .any((m) => m.role == ScrumRole.scrumMaster.name);
          if (hasSM) throw Exception('Project already has a Scrum Master');
        }
        if (role == ScrumRole.productOwner) {
          // Only 0-1 Product Owner
          final hasPO = project.members
              .any((m) => m.role == ScrumRole.productOwner.name);
          if (hasPO) throw Exception('Project already has a Product Owner');
        }
      }

      final member = ProjectMemberModel(
        userId: user.uid,
        name: userModel.name,
        surname: userModel.surname,
        photoUrl: userModel.photoUrl,
        role: userModel.scrumRole?.name,
        joinedAt: DateTime.now(),
      );

      await datasource.addMember(projectId, member);

      // Add project to user's projectIds
      await FirebaseFirestore.instance
          .collection(FirebaseConstants.usersCollection)
          .doc(user.uid)
          .update({
        FirebaseConstants.fieldProjectIds: FieldValue.arrayUnion([projectId]),
      });

      state = const AsyncData(null);
      return true;
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
      return false;
    }
  }

  /// FR10, FR16: Leave a project
  Future<bool> leaveProject(String projectId) async {
    state = const AsyncLoading();
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) throw Exception('Not authenticated');

      final datasource = ref.read(projectDatasourceProvider);

      // FR15: Prevent SM from leaving a work project (exactly 1 SM required)
      final project = await datasource.getProject(projectId);
      if (project != null && project.mode == ProjectMode.work) {
        final member =
            project.members.where((m) => m.userId == user.uid).firstOrNull;
        if (member?.role == ScrumRole.scrumMaster.name) {
          throw Exception(
            'Scrum Master cannot leave a work project. Delete the project instead.',
          );
        }
      }

      // Remove user from project members
      await datasource.removeMember(projectId, user.uid);

      // Remove project from user's projectIds
      await FirebaseFirestore.instance
          .collection(FirebaseConstants.usersCollection)
          .doc(user.uid)
          .update({
        FirebaseConstants.fieldProjectIds:
            FieldValue.arrayRemove([projectId]),
      });

      // FR10: Auto-delete project when empty
      final memberCount = await datasource.getMemberCount(projectId);
      if (memberCount == 0) {
        await deleteProject(projectId);
      }

      state = const AsyncData(null);
      return true;
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
      return false;
    }
  }
}

/// Provider for project controller
final projectControllerProvider =
    AsyncNotifierProvider<ProjectController, void>(
  () => ProjectController(),
);
