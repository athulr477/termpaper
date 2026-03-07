import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../data/models/task_model.dart';
import '../providers/task_filter_provider.dart';

/// Filter chips row for task filtering
class TaskFilterChips extends StatelessWidget {
  final TaskFilterState currentFilter;
  final ValueChanged<TaskFilterState> onFilterChanged;

  const TaskFilterChips({
    super.key,
    required this.currentFilter,
    required this.onFilterChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          // Status filters
          FilterChip(
            label: const Text(AppStrings.toDo),
            selected: currentFilter.statusFilter == TaskStatus.toDo,
            onSelected: (selected) {
              onFilterChanged(currentFilter.copyWith(
                statusFilter: selected ? TaskStatus.toDo : null,
                clearStatus: !selected,
              ));
            },
          ),
          const SizedBox(width: 8),
          FilterChip(
            label: const Text(AppStrings.inProgress),
            selected: currentFilter.statusFilter == TaskStatus.inProgress,
            onSelected: (selected) {
              onFilterChanged(currentFilter.copyWith(
                statusFilter: selected ? TaskStatus.inProgress : null,
                clearStatus: !selected,
              ));
            },
          ),
          const SizedBox(width: 8),
          FilterChip(
            label: const Text(AppStrings.done),
            selected: currentFilter.statusFilter == TaskStatus.done,
            onSelected: (selected) {
              onFilterChanged(currentFilter.copyWith(
                statusFilter: selected ? TaskStatus.done : null,
                clearStatus: !selected,
              ));
            },
          ),
          const SizedBox(width: 16),
          // Priority filters
          FilterChip(
            label: const Text(AppStrings.high),
            selected: currentFilter.priorityFilter == TaskPriority.high,
            onSelected: (selected) {
              onFilterChanged(currentFilter.copyWith(
                priorityFilter: selected ? TaskPriority.high : null,
                clearPriority: !selected,
              ));
            },
          ),
          const SizedBox(width: 8),
          FilterChip(
            label: const Text(AppStrings.medium),
            selected: currentFilter.priorityFilter == TaskPriority.medium,
            onSelected: (selected) {
              onFilterChanged(currentFilter.copyWith(
                priorityFilter: selected ? TaskPriority.medium : null,
                clearPriority: !selected,
              ));
            },
          ),
          const SizedBox(width: 8),
          FilterChip(
            label: const Text(AppStrings.low),
            selected: currentFilter.priorityFilter == TaskPriority.low,
            onSelected: (selected) {
              onFilterChanged(currentFilter.copyWith(
                priorityFilter: selected ? TaskPriority.low : null,
                clearPriority: !selected,
              ));
            },
          ),
          const SizedBox(width: 16),
          // Assigned to me
          FilterChip(
            label: const Text('Assigned to Me'),
            selected: currentFilter.assignedToMe,
            onSelected: (selected) {
              onFilterChanged(
                  currentFilter.copyWith(assignedToMe: selected));
            },
          ),
          const SizedBox(width: 8),
          // Needs Attention
          FilterChip(
            label: const Text('⚠️ Needs Attention'),
            selected: currentFilter.needsAttention,
            selectedColor: AppColors.error.withValues(alpha: 0.2),
            onSelected: (selected) {
              onFilterChanged(
                  currentFilter.copyWith(needsAttention: selected));
            },
          ),
          const SizedBox(width: 8),
          // Unestimated
          FilterChip(
            label: const Text('🤷 Unestimated'),
            selected: currentFilter.unestimated,
            onSelected: (selected) {
              onFilterChanged(
                  currentFilter.copyWith(unestimated: selected));
            },
          ),
        ],
      ),
    );
  }
}
