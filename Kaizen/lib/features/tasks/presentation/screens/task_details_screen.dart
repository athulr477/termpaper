import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../auth/presentation/providers/permission_provider.dart';
import '../../../projects/presentation/providers/project_list_provider.dart';
import '../../../sprints/presentation/providers/sprint_controller.dart';
import '../../data/models/task_model.dart';
import '../providers/task_controller.dart';
import '../providers/task_list_provider.dart';
import '../widgets/comment_section.dart';
import '../widgets/priority_indicator.dart';
import '../widgets/edit_task_dialog.dart';
import '../../../../core/services/smart_intelligence_service.dart';
import '../../../ai/presentation/widgets/ai_suggestion_card.dart';

/// Task details screen + comments (FR25)
class TaskDetailsScreen extends ConsumerWidget {
  final String projectId;
  final String taskId;

  const TaskDetailsScreen({
    super.key,
    required this.projectId,
    required this.taskId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasksAsync = ref.watch(projectTasksProvider(projectId));
    final permAsync = ref.watch(projectPermissionsProvider(projectId));
    final canManageTask = permAsync.when(
      data: (p) => p.canManageTask,
      loading: () => true,
      error: (e, _) {
        debugPrint('[TaskDetails] Permission error (task): $e');
        return true;
      },
    );
    final canChangeStatus = permAsync.when(
      data: (p) => p.canChangeTaskStatus,
      loading: () => true,
      error: (e, _) {
        debugPrint('[TaskDetails] Permission error (status): $e');
        return true;
      },
    );
    final canComment = permAsync.when(
      data: (p) => p.canComment,
      loading: () => true,
      error: (e, _) {
        debugPrint('[TaskDetails] Permission error (comment): $e');
        return true;
      },
    );

    return tasksAsync.when(
      data: (tasks) {
        final task = tasks.where((t) => t.id == taskId).firstOrNull;
        if (task == null) {
          return Scaffold(
            appBar: AppBar(),
            body: const Center(child: Text('Task not found')),
          );
        }

        return Scaffold(
          appBar: AppBar(
            title: Text(task.title),
            actions: [
              if (canManageTask)
                IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () => _showEditDialog(context, ref, task),
                ),
              if (canManageTask)
                PopupMenuButton<String>(
                  onSelected: (value) {
                    if (value == 'delete') {
                      _deleteTask(context, ref, task);
                    } else if (value == 'add_sprint') {
                      _addToSprint(context, ref, task);
                    } else if (value == 'remove_sprint') {
                      _removeFromSprint(context, ref, task);
                    }
                  },
                  itemBuilder: (context) => [
                    if (!task.inSprint)
                      const PopupMenuItem(
                        value: 'add_sprint',
                        child: Text(AppStrings.addToSprint),
                      ),
                    if (task.inSprint)
                      const PopupMenuItem(
                        value: 'remove_sprint',
                        child: Text(AppStrings.removeFromSprint),
                      ),
                    const PopupMenuItem(
                      value: 'delete',
                      child: Text(AppStrings.deleteTask,
                          style: TextStyle(color: Colors.red)),
                    ),
                  ],
                ),
            ],
          ),
          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Task details card
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              PriorityIndicator(priority: task.priority),
                              const SizedBox(width: 8),
                              _StatusChip(status: task.status),
                              if (task.inSprint) ...[
                                const SizedBox(width: 8),
                                Chip(
                                  label: const Text('In Sprint',
                                      style: TextStyle(fontSize: 11)),
                                  backgroundColor: AppColors.accentGreen
                                      .withValues(alpha: 0.1),
                                  visualDensity: VisualDensity.compact,
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(height: 12),
                          Text(
                            task.title,
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          if (task.description.isNotEmpty) ...[
                            const SizedBox(height: 8),
                            Text(
                              task.description,
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ],
                          const SizedBox(height: 16),
                          if (task.storyPoints != null)
                            _InfoRow(
                              icon: Icons.star_outline,
                              label: 'Story Points',
                              value: '${task.storyPoints}',
                            )
                          else if (canManageTask)
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 4),
                              child: ActionChip(
                                avatar: const Icon(Icons.auto_awesome, size: 16, color: AppColors.accentGreen),
                                label: const Text('Auto-Estimate Points'),
                                onPressed: () {
                                  final points = SmartIntelligenceService.estimateStoryPoints(
                                    task.title,
                                    task.description,
                                  );
                                  showModalBottomSheet(
                                    context: context,
                                    builder: (_) => Padding(
                                      padding: const EdgeInsets.all(16),
                                      child: AiSuggestionCard(
                                        title: 'Story Point Estimate',
                                        content: 'Suggested complexity: $points story points\nBased on task title and description keywords.',
                                        acceptLabel: 'Apply',
                                        dismissLabel: 'Cancel',
                                        onAccept: () {
                                          ref.read(taskControllerProvider.notifier).updateTask(
                                            taskId: task.id,
                                            storyPoints: points,
                                          );
                                          Navigator.pop(context);
                                        },
                                        onDismiss: () => Navigator.pop(context),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          _InfoRow(
                            icon: Icons.calendar_today_outlined,
                            label: 'Created',
                            value:
                                '${task.createdAt.day}/${task.createdAt.month}/${task.createdAt.year}',
                          ),
                          if (task.assignedToUserId != null) ...[
                            Builder(
                              builder: (context) {
                                final projectAsync = ref.watch(projectByIdProvider(projectId));
                                final members = projectAsync.value?.members ?? [];
                                final assignee = members.where((m) => m.userId == task.assignedToUserId).firstOrNull;
                                return _InfoRow(
                                  icon: Icons.person_outline,
                                  label: 'Assignee',
                                  value: assignee != null ? '${assignee.name} ${assignee.surname}' : 'Unknown User',
                                );
                              }
                            )
                          ] else if (canManageTask)
                            Builder(
                              builder: (context) {
                                // ref.watch keeps the widget reactive so the
                                // assignee row below updates when the project loads.
                                ref.watch(projectByIdProvider(projectId));
                                return Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 4),
                                  child: ActionChip(
                                    avatar: const Icon(Icons.person_add_outlined, size: 16, color: AppColors.accentGreen),
                                    label: const Text('Smart Assign'),
                                    onPressed: () async {
                                      // Read the future directly so members are
                                      // always fully resolved at tap-time, not captured
                                      // as a stale null during the initial loading state.
                                      final project = await ref.read(
                                        projectByIdProvider(projectId).future,
                                      );
                                      final resolvedMembers = project?.members ?? [];
                                      final bestMember = SmartIntelligenceService.suggestAssignee(
                                        taskToAssign: task,
                                        allProjectTasks: tasks,
                                        projectMembers: resolvedMembers,
                                      );
                                      if (!context.mounted) return;
                                      if (bestMember != null) {
                                        showModalBottomSheet(
                                          context: context,
                                          builder: (_) => Padding(
                                            padding: const EdgeInsets.all(16),
                                            child: AiSuggestionCard(
                                              title: 'Smart Assign Suggestion',
                                              content: 'Suggested assignee: ${bestMember.name} ${bestMember.surname}\nReason: Least active tasks + role match',
                                              acceptLabel: 'Assign',
                                              dismissLabel: 'Cancel',
                                              onAccept: () {
                                                ref.read(taskControllerProvider.notifier).updateTask(
                                                  taskId: task.id,
                                                  assignedToUserId: bestMember.userId,
                                                );
                                                Navigator.pop(context);
                                              },
                                              onDismiss: () => Navigator.pop(context),
                                            ),
                                          ),
                                        );
                                      } else {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          const SnackBar(content: Text('Cannot suggest assignee: No team members')),
                                        );
                                      }
                                    },
                                  ),
                                );
                              }
                            ),
                        ],
                      ),
                    ),
                  ),
                ),

                // Status selector
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Status',
                              style: Theme.of(context).textTheme.titleSmall),
                          const SizedBox(height: 8),
                          SegmentedButton<TaskStatus>(
                            segments: const [
                              ButtonSegment(
                                value: TaskStatus.toDo,
                                label: Text('To Do'),
                              ),
                              ButtonSegment(
                                value: TaskStatus.inProgress,
                                label: Text('In Progress'),
                              ),
                              ButtonSegment(
                                value: TaskStatus.done,
                                label: Text('Done'),
                              ),
                            ],
                            selected: {task.status},
                            onSelectionChanged: canChangeStatus
                                ? (selected) {
                                    ref
                                        .read(
                                            taskControllerProvider.notifier)
                                        .updateTask(
                                          taskId: task.id,
                                          status: selected.first,
                                        );
                                  }
                                : null,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // Comments section (FR25)
                CommentSection(taskId: taskId, canComment: canComment),
              ],
            ),
          ),
        );
      },
      loading: () => Scaffold(
        appBar: AppBar(),
        body: const LoadingIndicator(),
      ),
      error: (e, _) => Scaffold(
        appBar: AppBar(),
        body: Center(child: Text(e.toString())),
      ),
    );
  }

  void _showEditDialog(
      BuildContext context, WidgetRef ref, TaskModel task) {
    showDialog(
      context: context,
      builder: (context) => EditTaskDialog(task: task),
    );
  }

  void _deleteTask(BuildContext context, WidgetRef ref, TaskModel task) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(AppStrings.deleteTask),
        content: const Text(AppStrings.deleteConfirmation),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(AppStrings.cancel),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(context);
              await ref
                  .read(taskControllerProvider.notifier)
                  .deleteTask(task.id, projectId);
              if (context.mounted) Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
            ),
            child: const Text(AppStrings.delete),
          ),
        ],
      ),
    );
  }

  Future<void> _addToSprint(
      BuildContext context, WidgetRef ref, TaskModel task) async {
    // Look up the active sprint via provider (Clean Architecture: no direct datasource)
    final projectAsync = await ref.read(projectByIdProvider(projectId).future);
    String? sprintId = projectAsync?.currentSprintId;

    // If no currentSprintId on the project, query through the provider
    if (sprintId == null) {
      final sprint = await ref.read(activeSprintProvider(projectId).future);
      sprintId = sprint?.id;
    }

    if (sprintId == null) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('No active sprint. Create a sprint first.'),
          ),
        );
      }
      return;
    }

    final success = await ref
        .read(sprintControllerProvider.notifier)
        .addTaskToSprint(task.id, sprintId);

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            success
                ? 'Task added to sprint'
                : 'Failed to add task to sprint',
          ),
        ),
      );
      // Refresh task list to reflect the change
      if (success) {
        ref.invalidate(projectTasksProvider(projectId));
      }
    }
  }

  void _removeFromSprint(
      BuildContext context, WidgetRef ref, TaskModel task) {
    if (task.sprintId != null) {
      ref
          .read(taskControllerProvider.notifier)
          .removeFromSprint(task.id, task.sprintId!);
    }
  }
}

class _StatusChip extends StatelessWidget {
  final TaskStatus status;

  const _StatusChip({required this.status});

  @override
  Widget build(BuildContext context) {
    Color color;
    String label;
    switch (status) {
      case TaskStatus.toDo:
        color = AppColors.statusToDo;
        label = AppStrings.toDo;
        break;
      case TaskStatus.inProgress:
        color = AppColors.statusInProgress;
        label = AppStrings.inProgress;
        break;
      case TaskStatus.done:
        color = AppColors.statusDone;
        label = AppStrings.done;
        break;
    }
    return Chip(
      label: Text(label, style: TextStyle(fontSize: 11, color: color)),
      backgroundColor: color.withValues(alpha: 0.1),
      visualDensity: VisualDensity.compact,
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, size: 18, color: AppColors.textSecondary),
          const SizedBox(width: 8),
          Text(
            '$label: ',
            style: Theme.of(context)
                .textTheme
                .bodySmall
                ?.copyWith(color: AppColors.textSecondary),
          ),
          Text(value, style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }
}
