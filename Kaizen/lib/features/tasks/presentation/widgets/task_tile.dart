import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../data/models/task_model.dart';
import 'priority_indicator.dart';

/// Task card widget for list display
class TaskTile extends StatelessWidget {
  final TaskModel task;
  final VoidCallback onTap;
  final VoidCallback? onDelete;
  final ValueChanged<TaskPriority>? onPriorityChanged;
  final ValueChanged<TaskStatus>? onStatusChanged;
  final String? assigneeName;

  const TaskTile({
    super.key,
    required this.task,
    required this.onTap,
    this.onDelete,
    this.onPriorityChanged,
    this.onStatusChanged,
    this.assigneeName,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              // Status indicator
              _StatusDot(status: task.status),
              const SizedBox(width: 12),
              // Task info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      task.title,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            fontWeight: FontWeight.w500,
                            decoration: task.status == TaskStatus.done
                                ? TextDecoration.lineThrough
                                : null,
                          ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        PriorityIndicator(priority: task.priority),
                        if (task.storyPoints != null) ...[
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: AppColors.primaryBlue.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              '${task.storyPoints} SP',
                              style: const TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w500,
                                color: AppColors.primaryBlue,
                              ),
                            ),
                          ),
                        ],
                        if (task.inSprint) ...[
                          const SizedBox(width: 8),
                          Icon(Icons.timer_outlined,
                              size: 14, color: AppColors.accentGreen),
                        ],
                        if (assigneeName != null) ...[
                          const Spacer(),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: AppColors.accentOrange.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.person,
                                    size: 10, color: AppColors.accentOrange),
                                const SizedBox(width: 3),
                                Text(
                                  assigneeName!,
                                  style: const TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.accentOrange,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
              if (_hasActions)
                PopupMenuButton<String>(
                  icon: const Icon(Icons.more_vert,
                      color: AppColors.textSecondary, size: 20),
                  onSelected: (value) {
                    if (value == 'delete') {
                      onDelete?.call();
                    } else if (value.startsWith('priority_')) {
                      final p = TaskPriority.values.firstWhere(
                          (e) => e.name == value.replaceFirst('priority_', ''));
                      onPriorityChanged?.call(p);
                    } else if (value.startsWith('status_')) {
                      final s = TaskStatus.values.firstWhere(
                          (e) => e.name == value.replaceFirst('status_', ''));
                      onStatusChanged?.call(s);
                    }
                  },
                  itemBuilder: (context) => [
                    if (onPriorityChanged != null)
                      PopupMenuItem(
                        enabled: false,
                        child: Text('Priority',
                            style: Theme.of(context)
                                .textTheme
                                .labelSmall
                                ?.copyWith(color: AppColors.textSecondary)),
                      ),
                    if (onPriorityChanged != null)
                      for (final p in TaskPriority.values)
                        PopupMenuItem(
                          value: 'priority_${p.name}',
                          child: Row(
                            children: [
                              if (p == task.priority)
                                const Icon(Icons.check, size: 16)
                              else
                                const SizedBox(width: 16),
                              const SizedBox(width: 8),
                              Text(_priorityLabel(p)),
                            ],
                          ),
                        ),
                    if (onStatusChanged != null && onPriorityChanged != null)
                      const PopupMenuDivider(),
                    if (onStatusChanged != null)
                      PopupMenuItem(
                        enabled: false,
                        child: Text('Status',
                            style: Theme.of(context)
                                .textTheme
                                .labelSmall
                                ?.copyWith(color: AppColors.textSecondary)),
                      ),
                    if (onStatusChanged != null)
                      for (final s in TaskStatus.values)
                        PopupMenuItem(
                          value: 'status_${s.name}',
                          child: Row(
                            children: [
                              if (s == task.status)
                                const Icon(Icons.check, size: 16)
                              else
                                const SizedBox(width: 16),
                              const SizedBox(width: 8),
                              Text(_statusLabel(s)),
                            ],
                          ),
                        ),
                    if (onDelete != null) ...[
                      const PopupMenuDivider(),
                      const PopupMenuItem(
                        value: 'delete',
                        child: Text('Delete',
                            style: TextStyle(color: AppColors.error)),
                      ),
                    ],
                  ],
                )
              else
                const Icon(Icons.chevron_right,
                    color: AppColors.textSecondary, size: 20),
            ],
          ),
        ),
      ),
    );
  }

  bool get _hasActions =>
      onDelete != null || onPriorityChanged != null || onStatusChanged != null;

  String _priorityLabel(TaskPriority p) {
    switch (p) {
      case TaskPriority.high:
        return AppStrings.high;
      case TaskPriority.medium:
        return AppStrings.medium;
      case TaskPriority.low:
        return AppStrings.low;
    }
  }

  String _statusLabel(TaskStatus s) {
    switch (s) {
      case TaskStatus.toDo:
        return AppStrings.toDo;
      case TaskStatus.inProgress:
        return AppStrings.inProgress;
      case TaskStatus.done:
        return AppStrings.done;
    }
  }
}

class _StatusDot extends StatelessWidget {
  final TaskStatus status;

  const _StatusDot({required this.status});

  @override
  Widget build(BuildContext context) {
    Color color;
    switch (status) {
      case TaskStatus.toDo:
        color = AppColors.statusToDo;
        break;
      case TaskStatus.inProgress:
        color = AppColors.statusInProgress;
        break;
      case TaskStatus.done:
        color = AppColors.statusDone;
        break;
    }
    return Container(
      width: 12,
      height: 12,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }
}
