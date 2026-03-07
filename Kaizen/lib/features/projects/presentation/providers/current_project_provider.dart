import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/project_model.dart';

/// Provider for the currently selected/viewed project
final currentProjectProvider = StateProvider<ProjectModel?>((ref) => null);
