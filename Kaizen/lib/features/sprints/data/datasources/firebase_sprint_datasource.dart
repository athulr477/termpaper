import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../../core/constants/firebase_constants.dart';
import '../models/sprint_model.dart';

/// Firestore operations for sprints
class FirebaseSprintDatasource {
  final FirebaseFirestore _firestore;

  FirebaseSprintDatasource({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  CollectionReference get _sprintsRef =>
      _firestore.collection(FirebaseConstants.sprintsCollection);

  /// Get sprints stream for a project
  /// Uses single-field query to avoid composite index requirement;
  /// sorts client-side by createdAt descending.
  Stream<List<SprintModel>> getProjectSprints(String projectId) {
    return _sprintsRef
        .where(FirebaseConstants.fieldProjectId, isEqualTo: projectId)
        .snapshots()
        .map((snapshot) {
      final sprints = snapshot.docs
          .map((doc) => SprintModel.fromFirestore(doc))
          .toList();
      sprints.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      return sprints;
    });
  }

  /// Get current sprint for a project (planning or active).
  /// Uses single-field query to avoid composite index requirement;
  /// filters status client-side.
  Future<SprintModel?> getActiveSprint(String projectId) async {
    final snapshot = await _sprintsRef
        .where(FirebaseConstants.fieldProjectId, isEqualTo: projectId)
        .get();
    if (snapshot.docs.isEmpty) return null;

    final sprints = snapshot.docs
        .map((doc) => SprintModel.fromFirestore(doc))
        .toList();

    // Prefer active sprint, then planning sprint
    final active = sprints
        .where((s) => s.status == SprintStatus.active)
        .firstOrNull;
    if (active != null) return active;

    final planning = sprints
        .where((s) => s.status == SprintStatus.planning)
        .firstOrNull;
    return planning;
  }

  /// Get sprint by ID
  Future<SprintModel?> getSprint(String sprintId) async {
    final doc = await _sprintsRef.doc(sprintId).get();
    if (!doc.exists) return null;
    return SprintModel.fromFirestore(doc);
  }

  /// Create sprint
  Future<String> createSprint(SprintModel sprint) async {
    await _sprintsRef.doc(sprint.id).set(sprint.toJson());
    return sprint.id;
  }

  /// Update sprint
  Future<void> updateSprint(SprintModel sprint) async {
    await _sprintsRef.doc(sprint.id).update(sprint.toJson());
  }

  /// Start sprint (change status to active)
  Future<void> startSprint(String sprintId) async {
    await _sprintsRef.doc(sprintId).update({
      FirebaseConstants.fieldStatus: 'active',
    });
  }

  /// Complete sprint
  Future<void> completeSprint(String sprintId) async {
    await _sprintsRef.doc(sprintId).update({
      FirebaseConstants.fieldStatus: 'completed',
      'completedAt': FieldValue.serverTimestamp(),
    });
  }

  /// Get all sprints for a project (one-shot, not stream)
  Future<List<SprintModel>> getProjectSprintsList(String projectId) async {
    final snapshot = await _sprintsRef
        .where(FirebaseConstants.fieldProjectId, isEqualTo: projectId)
        .get();
    return snapshot.docs
        .map((doc) => SprintModel.fromFirestore(doc))
        .toList();
  }

  /// Delete sprint
  Future<void> deleteSprint(String sprintId) async {
    await _sprintsRef.doc(sprintId).delete();
  }
}
