import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../../core/constants/firebase_constants.dart';
import '../models/project_model.dart';
import '../models/project_member_model.dart';

/// Firestore operations for projects
class FirebaseProjectDatasource {
  final FirebaseFirestore _firestore;

  FirebaseProjectDatasource({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  CollectionReference get _projectsRef =>
      _firestore.collection(FirebaseConstants.projectsCollection);

  /// Get projects stream for a user (by memberIds array)
  Stream<List<ProjectModel>> getUserProjects(String userId) {
    return _projectsRef
        .where('memberIds', arrayContains: userId)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => ProjectModel.fromFirestore(doc))
          .toList();
    });
  }

  /// Get project by ID
  Future<ProjectModel?> getProject(String projectId) async {
    final doc = await _projectsRef.doc(projectId).get();
    if (!doc.exists) return null;
    return ProjectModel.fromFirestore(doc);
  }

  /// Create a new project
  Future<String> createProject(ProjectModel project) async {
    final docRef = _projectsRef.doc(project.id);
    final data = project.toJson();
    // Add flat memberIds array for Firestore security rules
    data['memberIds'] = project.members.map((m) => m.userId).toList();
    await docRef.set(data);
    return project.id;
  }

  /// Update project
  Future<void> updateProject(ProjectModel project) async {
    await _projectsRef.doc(project.id).update(project.toJson());
  }

  /// Delete project
  Future<void> deleteProject(String projectId) async {
    await _projectsRef.doc(projectId).delete();
  }

  /// Add member to project
  Future<void> addMember(
      String projectId, ProjectMemberModel member) async {
    await _projectsRef.doc(projectId).update({
      FirebaseConstants.fieldMembers: FieldValue.arrayUnion([member.toJson()]),
      'memberIds': FieldValue.arrayUnion([member.userId]),
    });
  }

  /// Remove member from project
  Future<void> removeMember(String projectId, String userId) async {
    final doc = await _projectsRef.doc(projectId).get();
    if (!doc.exists) return;

    final project = ProjectModel.fromFirestore(doc);
    final updatedMembers =
        project.members.where((m) => m.userId != userId).toList();

    await _projectsRef.doc(projectId).update({
      FirebaseConstants.fieldMembers:
          updatedMembers.map((m) => m.toJson()).toList(),
      'memberIds': FieldValue.arrayRemove([userId]),
    });
  }

  /// Check if project exists
  Future<bool> projectExists(String projectId) async {
    final doc = await _projectsRef.doc(projectId).get();
    return doc.exists;
  }

  /// Get member count
  Future<int> getMemberCount(String projectId) async {
    final doc = await _projectsRef.doc(projectId).get();
    if (!doc.exists) return 0;
    final project = ProjectModel.fromFirestore(doc);
    return project.members.length;
  }
}
