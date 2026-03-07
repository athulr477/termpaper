import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/firebase_project_datasource.dart';
import '../../data/models/project_model.dart';
import '../../data/repositories/project_repository_impl.dart';
import '../../domain/repositories/project_repository.dart';

/// Project repository provider
final projectRepositoryProvider = Provider<ProjectRepository>((ref) {
  return ProjectRepositoryImpl();
});

/// Project datasource provider
final projectDatasourceProvider = Provider<FirebaseProjectDatasource>((ref) {
  return FirebaseProjectDatasource();
});

/// User's projects stream (FR05)
final projectListProvider = StreamProvider<List<ProjectModel>>((ref) {
  final userId = FirebaseAuth.instance.currentUser?.uid;
  if (userId == null) return Stream.value([]);
  return FirebaseProjectDatasource().getUserProjects(userId);
});

/// Selected project provider
final currentProjectProvider =
    StateProvider<ProjectModel?>((ref) => null);

/// Single project by ID
final projectByIdProvider =
    FutureProvider.family<ProjectModel?, String>((ref, projectId) async {
  final datasource = ref.read(projectDatasourceProvider);
  return datasource.getProject(projectId);
});
