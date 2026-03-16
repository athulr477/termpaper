import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import '../constants/firebase_constants.dart';
import '../../features/auth/data/models/user_model.dart';
import '../../features/projects/data/models/project_model.dart';

/// Centralized role-based permission checks for Scrum roles.
///
/// Role specification:
/// - Scrum Master: project CRUD, sprint CRUD, view tasks/comments (no task edits)
/// - Product Owner: task CRUD, sprint backlog mgmt, comment (no project/sprint control)
/// - Developer: view tasks, comment only (no project/sprint/task management)
/// - Normal User: full control in personal-mode projects
class PermissionHelper {
  PermissionHelper._();

  // ─── Role lookup ─────────────────────────────────────────────

  /// Get the current user's role within a project (as stored in members list).
  static String? getUserRole(ProjectModel project, String userId) {
    final member = project.members.where((m) => m.userId == userId).firstOrNull;
    return member?.role;
  }

  /// Whether this is a personal-mode project (all members are equal).
  static bool isPersonalProject(ProjectModel project) {
    return project.mode == ProjectMode.personal;
  }

  // ── Helper for role checking ─────────────────────────────────
  static bool _hasRole(String? role, ScrumRole targetRole) {
    if (role == null) return false;
    
    // Normalize string: lower case, remove spaces and underscores to handle variations 
    // such as "Product Owner", "product_owner", "productOwner".
    final normalized = role.toLowerCase().replaceAll(' ', '').replaceAll('_', '');
    
    switch (targetRole) {
      case ScrumRole.scrumMaster:
        return normalized == 'scrummaster';
      case ScrumRole.productOwner:
        return normalized == 'productowner';
      case ScrumRole.developer:
        return normalized == 'developer';
    }
  }

  // ── Project permissions ─────────────────────────────────────

  /// Can the user create a project?
  /// - Scrum Master → creates work-mode projects ✓
  /// - Normal user → creates personal-mode projects ✓
  /// - Product Owner / Developer → cannot create projects ✗
  static bool canCreateProject(UserModel user) {
    final result = () {
      if (user.userType == UserType.normal) return true;
      if (user.scrumRole == ScrumRole.scrumMaster) return true;
      return false;
    }();
    debugPrint('[PermissionHelper] canCreateProject: '
        'userType=${user.userType.name}, '
        'scrumRole=${user.scrumRole?.name} → $result');
    return result;
  }

  /// Can the user delete this project?
  /// - Work mode: Scrum Master or creator only
  /// - Personal mode: creator or sole member only
  static bool canDeleteProject(ProjectModel project, String userId) {
    if (project.mode == ProjectMode.personal) {
      return project.creatorId == userId || project.members.length <= 1;
    }
    final role = getUserRole(project, userId);
    return _hasRole(role, ScrumRole.scrumMaster) || project.creatorId == userId;
  }

  /// Can the user edit project details (title, description, photo)?
  /// - Work mode: Scrum Master only
  /// - Personal mode: any member
  static bool canEditProject(ProjectModel project, String userId) {
    if (project.mode == ProjectMode.personal) return true;
    final role = getUserRole(project, userId);
    final result = _hasRole(role, ScrumRole.scrumMaster);
    debugPrint('[PermissionHelper] canEditProject: '
        'mode=${project.mode.name}, role=$role → $result');
    return result;
  }

  // ── Sprint permissions ──────────────────────────────────────

  /// Can the user create / start / complete / edit a sprint?
  /// - Work mode: Scrum Master
  /// - Personal mode: any member
  static bool canManageSprint(ProjectModel project, String userId) {
    if (project.mode == ProjectMode.personal) return true;
    final role = getUserRole(project, userId);
    final result = _hasRole(role, ScrumRole.scrumMaster);
    debugPrint('[PermissionHelper] canManageSprint: '
        'mode=${project.mode.name}, role=$role → $result');
    return result;
  }

  // ── Task permissions ────────────────────────────────────────

  /// Can the user create / edit / delete tasks and manage sprint backlog?
  /// - Work mode: Product Owner
  /// - Personal mode: any member
  static bool canManageTask(ProjectModel project, String userId) {
    if (project.mode == ProjectMode.personal) return true;
    final role = getUserRole(project, userId);
    final result = _hasRole(role, ScrumRole.productOwner);
    debugPrint('[PermissionHelper] canManageTask: '
        'mode=${project.mode.name}, role=$role → $result');
    return result;
  }

  /// Can the user change a task's status?
  /// - Work mode: Product Owner or Developer
  /// - Personal mode: any member
  static bool canChangeTaskStatus(ProjectModel project, String userId) {
    if (project.mode == ProjectMode.personal) return true;
    final role = getUserRole(project, userId);
    final result = _hasRole(role, ScrumRole.productOwner) ||
        _hasRole(role, ScrumRole.developer);
    debugPrint('[PermissionHelper] canChangeTaskStatus: '
        'mode=${project.mode.name}, role=$role → $result');
    return result;
  }

  /// Can the user add comments on tasks?
  /// - Work mode: Scrum Master, Product Owner, and Developer
  /// - Personal mode: any member
  static bool canComment(ProjectModel project, String userId) {
    if (project.mode == ProjectMode.personal) return true;
    final role = getUserRole(project, userId);
    final result = _hasRole(role, ScrumRole.scrumMaster) ||
        _hasRole(role, ScrumRole.productOwner) ||
        _hasRole(role, ScrumRole.developer);
    debugPrint('[PermissionHelper] canComment: '
        'mode=${project.mode.name}, role=$role → $result');
    return result;
  }

  // ─── Helper: fetch project from Firestore ────────────────────

  /// Utility to load a project inside controllers that only have projectId.
  static Future<ProjectModel> getProjectOrThrow(String projectId) async {
    final doc = await FirebaseFirestore.instance
        .collection(FirebaseConstants.projectsCollection)
        .doc(projectId)
        .get();
    if (!doc.exists) throw Exception('Project not found');
    return ProjectModel.fromFirestore(doc);
  }

  /// Get the current authenticated user's UID or throw.
  static String getCurrentUidOrThrow() {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) throw Exception('Not authenticated');
    return uid;
  }
}
