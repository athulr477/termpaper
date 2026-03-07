import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/firebase_constants.dart';
import '../../../../core/utils/permission_helper.dart';
import '../../../projects/data/models/project_model.dart';

/// Permissions data for the current user in a given project.
class ProjectPermissions {
  final bool canEditProject;
  final bool canDeleteProject;
  final bool canManageSprint;
  final bool canManageTask;
  final bool canChangeTaskStatus;
  final bool canComment;

  const ProjectPermissions({
    this.canEditProject = false,
    this.canDeleteProject = false,
    this.canManageSprint = false,
    this.canManageTask = false,
    this.canChangeTaskStatus = false,
    this.canComment = false,
  });

  /// All permissions granted (personal projects or fallback).
  const ProjectPermissions.all()
      : canEditProject = true,
        canDeleteProject = true,
        canManageSprint = true,
        canManageTask = true,
        canChangeTaskStatus = true,
        canComment = true;

  /// No permissions (unauthenticated / not a member).
  const ProjectPermissions.none()
      : canEditProject = false,
        canDeleteProject = false,
        canManageSprint = false,
        canManageTask = false,
        canChangeTaskStatus = false,
        canComment = false;
}

/// Provider that computes role-based permissions for the current user
/// in the given project. Used by UI screens to gate buttons/actions.
final projectPermissionsProvider =
    FutureProvider.family<ProjectPermissions, String>(
        (ref, projectId) async {
  final uid = FirebaseAuth.instance.currentUser?.uid;
  if (uid == null) {
    debugPrint('[PermissionProvider] No authenticated user → none');
    return const ProjectPermissions.none();
  }

  try {
    final doc = await FirebaseFirestore.instance
        .collection(FirebaseConstants.projectsCollection)
        .doc(projectId)
        .get();

    if (!doc.exists) {
      debugPrint('[PermissionProvider] Project $projectId not found → none');
      return const ProjectPermissions.none();
    }

    final project = ProjectModel.fromFirestore(doc);

    final permissions = ProjectPermissions(
      canEditProject: PermissionHelper.canEditProject(project, uid),
      canDeleteProject: PermissionHelper.canDeleteProject(project, uid),
      canManageSprint: PermissionHelper.canManageSprint(project, uid),
      canManageTask: PermissionHelper.canManageTask(project, uid),
      canChangeTaskStatus:
          PermissionHelper.canChangeTaskStatus(project, uid),
      canComment: PermissionHelper.canComment(project, uid),
    );

    debugPrint('[PermissionProvider] projectId=$projectId, uid=$uid, '
        'mode=${project.mode.name}, '
        'memberRole=${PermissionHelper.getUserRole(project, uid)}, '
        'perms={edit=${permissions.canEditProject}, '
        'delete=${permissions.canDeleteProject}, '
        'sprint=${permissions.canManageSprint}, '
        'task=${permissions.canManageTask}, '
        'status=${permissions.canChangeTaskStatus}, '
        'comment=${permissions.canComment}}');

    return permissions;
  } catch (e, stack) {
    debugPrint('[PermissionProvider] ERROR for project $projectId: $e');
    debugPrint('[PermissionProvider] Stack: $stack');
    // Re-throw so the UI can show the error and user can retry
    rethrow;
  }
});
