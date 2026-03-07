import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/task_model.dart';

/// Task filter state
class TaskFilterState {
  final TaskStatus? statusFilter;
  final TaskPriority? priorityFilter;
  final bool assignedToMe;
  final bool needsAttention;
  final bool unestimated;

  const TaskFilterState({
    this.statusFilter,
    this.priorityFilter,
    this.assignedToMe = false,
    this.needsAttention = false,
    this.unestimated = false,
  });

  TaskFilterState copyWith({
    TaskStatus? statusFilter,
    TaskPriority? priorityFilter,
    bool? assignedToMe,
    bool? needsAttention,
    bool? unestimated,
    bool clearStatus = false,
    bool clearPriority = false,
  }) {
    return TaskFilterState(
      statusFilter: clearStatus ? null : (statusFilter ?? this.statusFilter),
      priorityFilter:
          clearPriority ? null : (priorityFilter ?? this.priorityFilter),
      assignedToMe: assignedToMe ?? this.assignedToMe,
      needsAttention: needsAttention ?? this.needsAttention,
      unestimated: unestimated ?? this.unestimated,
    );
  }

  bool get hasFilters =>
      statusFilter != null ||
      priorityFilter != null ||
      assignedToMe ||
      needsAttention ||
      unestimated;
}


/// Task filter provider
final taskFilterProvider = StateProvider<TaskFilterState>((ref) {
  return const TaskFilterState();
});
