import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/widgets/empty_state_widget.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../core/widgets/shimmer_loading.dart';
import '../../../../core/widgets/error_widget.dart';
import '../../../auth/presentation/providers/permission_provider.dart';
import '../../data/models/sprint_model.dart';
import '../../../tasks/data/models/task_model.dart';
import '../../../tasks/presentation/providers/task_list_provider.dart';
import '../../../tasks/presentation/providers/task_controller.dart';
import '../providers/sprint_controller.dart';
import '../widgets/sprint_timer_widget.dart';
import '../widgets/sprint_progress_card.dart';
import '../widgets/burndown_chart.dart';
import '../widgets/create_sprint_dialog.dart';
import '../widgets/edit_sprint_dialog.dart';
import '../../../../core/services/smart_intelligence_service.dart';
import '../../../../core/services/notification_service.dart';

/// Sprint management screen (FR18-FR21)
class SprintScreen extends ConsumerWidget {
  final String projectId;

  const SprintScreen({super.key, required this.projectId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sprintsAsync = ref.watch(projectSprintsProvider(projectId));
    final permAsync = ref.watch(projectPermissionsProvider(projectId));
    final canManageSprint = permAsync.when(
      data: (p) => p.canManageSprint,
      loading: () => true,
      error: (e, _) {
        debugPrint('[SprintScreen] Permission error: $e');
        return true;
      },
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.sprint),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            tooltip: 'Sprint History',
            onPressed: () {
              context.push('/projects/$projectId/sprint/report');
            },
          ),
        ],
      ),
      body: sprintsAsync.when(
        data: (sprints) {
          SprintModel? currentSprint;
          if (sprints.isNotEmpty) {
            currentSprint = sprints
                .where((s) => s.status == SprintStatus.active)
                .firstOrNull;
            currentSprint ??= sprints
                .where((s) => s.status == SprintStatus.planning)
                .firstOrNull;
            currentSprint ??= sprints.first;
          }

          if (currentSprint == null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const EmptyStateWidget(
                    icon: Icons.timer_off_outlined,
                    title: AppStrings.noActiveSprint,
                    description: AppStrings.noActiveSprintDescription,
                  ),
                  if (canManageSprint) ...[
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: () => _showCreateDialog(context, ref),
                      icon: const Icon(Icons.add),
                      label: const Text(AppStrings.createSprint),
                    ),
                  ] else ...[
                    const SizedBox(height: 16),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 32),
                      child: Card(
                        color: AppColors.primaryBlue.withValues(alpha: 0.07),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            children: [
                              Icon(Icons.info_outline,
                                  color: AppColors.primaryBlue, size: 20),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  'Sprints are created by the Scrum Master or Product Owner. '
                                  'Check back once a sprint has been started.',
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: AppColors.primaryBlue,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            );
          }

          return _ActiveSprintView(
            sprint: currentSprint,
            projectId: projectId,
          );
        },
        loading: () => const ShimmerCardList(),
        error: (e, _) => AppErrorWidget(
          message: e.toString(),
          onRetry: () => ref.invalidate(projectSprintsProvider(projectId)),
        ),
      ),
      floatingActionButton: canManageSprint
          ? FloatingActionButton(
              onPressed: () => _showCreateDialog(context, ref),
              child: const Icon(Icons.add),
            )
          : null,
    );
  }

  void _showCreateDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => CreateSprintDialog(projectId: projectId),
    );
  }
}

/// Active sprint view with timer, progress, and tasks
class _ActiveSprintView extends ConsumerWidget {
  final SprintModel sprint;
  final String projectId;

  const _ActiveSprintView({
    required this.sprint,
    required this.projectId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sprintTasksAsync = ref.watch(
      sprintTasksProvider((sprintId: sprint.id, projectId: projectId)),
    );
    final permAsync = ref.watch(projectPermissionsProvider(projectId));
    final canManageSprint = permAsync.when(
      data: (p) => p.canManageSprint,
      loading: () => true,
      error: (e, _) {
        debugPrint('[SprintView] Permission error (sprint): $e');
        return true;
      },
    );
    final canManageTask = permAsync.when(
      data: (p) => p.canManageTask,
      loading: () => true,
      error: (e, _) {
        debugPrint('[SprintView] Permission error (task): $e');
        return true;
      },
    );

    // Show notification if sprint ends in 1 or 2 days
    final daysLeft = sprint.endDate.difference(DateTime.now()).inDays;
    if (daysLeft <= 2 &&
        daysLeft >= 0 &&
        sprint.status == SprintStatus.active) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        NotificationService.showSprintDeadlineNotification(
          sprintTitle: sprint.title,
          daysLeft: daysLeft,
        );
      });
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Sprint header card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(sprint.title,
                            style: Theme.of(context).textTheme.titleLarge),
                      ),
                      if (canManageSprint &&
                          sprint.status != SprintStatus.completed)
                        IconButton(
                          icon: const Icon(Icons.edit_outlined, size: 20),
                          tooltip: AppStrings.editSprint,
                          onPressed: () => showDialog(
                            context: context,
                            builder: (_) => EditSprintDialog(sprint: sprint),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Sprint timer (FR21)
                  SprintTimerWidget(sprint: sprint),

                  const SizedBox(height: 12),

                  // Actions – only SM / Normal can start or complete
                  if (canManageSprint)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        if (sprint.status == SprintStatus.planning)
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                ref
                                    .read(sprintControllerProvider.notifier)
                                    .startSprint(sprint.id, projectId);
                              },
                              child: const Text('Start Sprint'),
                            ),
                          ),
                        if (sprint.status == SprintStatus.active)
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () {
                                ref
                                    .read(sprintControllerProvider.notifier)
                                    .completeSprint(sprint.id, projectId);
                              },
                              child: const Text('Complete Sprint'),
                            ),
                          ),
                      ],
                    ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Progress card
          sprintTasksAsync.when(
            data: (tasks) => SprintProgressCard(tasks: tasks),
            loading: () => const SizedBox(
              height: 100,
              child: LoadingIndicator(),
            ),
            error: (e, _) => Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text('Could not load progress: $e'),
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Burndown chart
          sprintTasksAsync.when(
            data: (tasks) => BurndownChart(sprint: sprint, tasks: tasks),
            loading: () => const SizedBox.shrink(),
            error: (_, __) => const SizedBox.shrink(),
          ),

          const SizedBox(height: 16),

          // Sprint tasks - Kanban board (swim-lane view)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Sprint Board',
                  style: Theme.of(context).textTheme.titleMedium),
              if (canManageTask)
                TextButton.icon(
                  onPressed: () =>
                      _showAddTasksDialog(context, ref, sprint, projectId),
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text('Add Tasks'),
                ),
            ],
          ),
          const SizedBox(height: 8),

          sprintTasksAsync.when(
            data: (tasks) {
              if (tasks.isEmpty) {
                return const Padding(
                  padding: EdgeInsets.all(24),
                  child: Center(child: Text('No tasks in sprint')),
                );
              }

              final todoTasks =
                  tasks.where((t) => t.status == TaskStatus.toDo).toList();
              final inProgressTasks = tasks
                  .where((t) => t.status == TaskStatus.inProgress)
                  .toList();
              final doneTasks =
                  tasks.where((t) => t.status == TaskStatus.done).toList();

              return SizedBox(
                height: 400,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _KanbanColumn(
                      title: 'To Do',
                      status: TaskStatus.toDo,
                      color: AppColors.statusToDo,
                      tasks: todoTasks,
                      projectId: projectId,
                    ),
                    const SizedBox(width: 8),
                    _KanbanColumn(
                      title: 'In Progress',
                      status: TaskStatus.inProgress,
                      color: AppColors.statusInProgress,
                      tasks: inProgressTasks,
                      projectId: projectId,
                    ),
                    const SizedBox(width: 8),
                    _KanbanColumn(
                      title: 'Done',
                      status: TaskStatus.done,
                      color: AppColors.statusDone,
                      tasks: doneTasks,
                      projectId: projectId,
                    ),
                  ],
                ),
              );
            },
            loading: () => const SizedBox(
              height: 100,
              child: LoadingIndicator(),
            ),
            error: (e, _) => Padding(
              padding: const EdgeInsets.all(16),
              child: Text('Could not load tasks: $e'),
            ),
          ),
        ],
      ),
    );
  }

  static void _showAddTasksDialog(
    BuildContext context,
    WidgetRef ref,
    SprintModel sprint,
    String projectId,
  ) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => _AddBacklogTasksSheet(
        sprint: sprint,
        projectId: projectId,
      ),
    );
  }
}

/// Kanban column for swim-lane board
class _KanbanColumn extends ConsumerWidget {
  final String title;
  final TaskStatus status;
  final Color color;
  final List<TaskModel> tasks;
  final String projectId;

  const _KanbanColumn({
    required this.title,
    required this.status,
    required this.color,
    required this.tasks,
    required this.projectId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Expanded(
      child: DragTarget<TaskModel>(
        onWillAcceptWithDetails: (details) {
          // Don't accept if it's already in this column
          return details.data.status != status;
        },
        onAcceptWithDetails: (details) async {
          final task = details.data;
          HapticFeedback.lightImpact();
          await ref.read(taskControllerProvider.notifier).updateTask(
                taskId: task.id,
                status: status,
              );
        },
        builder: (context, candidateData, rejectedData) {
          final isHovering = candidateData.isNotEmpty;
          return Container(
            decoration: BoxDecoration(
              color: isHovering
                  ? color.withValues(alpha: 0.15)
                  : color.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: isHovering ? color : color.withValues(alpha: 0.2),
                width: isHovering ? 2 : 1,
              ),
            ),
            child: Column(
              children: [
                // Column header
                Container(
                  width: double.infinity,
                  padding:
                      const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.15),
                    borderRadius:
                        const BorderRadius.vertical(top: Radius.circular(8)),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: color,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          title,
                          style:
                              Theme.of(context).textTheme.labelMedium?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: color.withValues(alpha: 0.3),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          '${tasks.length}',
                          style: const TextStyle(
                              fontSize: 10, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),
                // Task cards
                Expanded(
                  child: tasks.isEmpty
                      ? Center(
                          child: Padding(
                            padding: const EdgeInsets.all(8),
                            child: Text(
                              'Drop tasks here',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                    color: AppColors.textSecondary,
                                  ),
                            ),
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.all(4),
                          itemCount: tasks.length,
                          itemBuilder: (context, index) {
                            final task = tasks[index];
                            return _KanbanCard(
                              task: task,
                              onTap: () {
                                context.push(
                                  '/projects/$projectId/tasks/${task.id}',
                                );
                              },
                            );
                          },
                        ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

/// Compact task card for Kanban column
class _KanbanCard extends StatelessWidget {
  final TaskModel task;
  final VoidCallback onTap;

  const _KanbanCard({required this.task, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final cardContent = Card(
      margin: const EdgeInsets.only(bottom: 4),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              task.title,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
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
                _PriorityDot(priority: task.priority),
                if (task.storyPoints != null) ...[
                  const SizedBox(width: 4),
                  Text(
                    '${task.storyPoints}SP',
                    style: const TextStyle(
                      fontSize: 9,
                      color: AppColors.primaryBlue,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );

    return LongPressDraggable<TaskModel>(
      data: task,
      feedback: Material(
        elevation: 8,
        borderRadius: BorderRadius.circular(8),
        child: SizedBox(
          width: 120, // Approximate width of the swimlane column
          child: cardContent,
        ),
      ),
      childWhenDragging: Opacity(
        opacity: 0.3,
        child: cardContent,
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: cardContent,
      ),
    );
  }
}

class _PriorityDot extends StatelessWidget {
  final TaskPriority priority;

  const _PriorityDot({required this.priority});

  @override
  Widget build(BuildContext context) {
    Color color;
    switch (priority) {
      case TaskPriority.high:
        color = AppColors.error;
        break;
      case TaskPriority.medium:
        color = AppColors.accentOrange;
        break;
      case TaskPriority.low:
        color = AppColors.accentGreen;
        break;
    }
    return Container(
      width: 6,
      height: 6,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

/// Bottom sheet to add backlog tasks to sprint
class _AddBacklogTasksSheet extends ConsumerWidget {
  final SprintModel sprint;
  final String projectId;

  const _AddBacklogTasksSheet({
    required this.sprint,
    required this.projectId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final backlogAsync = ref.watch(backlogTasksProvider(projectId));
    final sprintsAsync = ref.watch(projectSprintsProvider(projectId));
    final allTasksAsync = ref.watch(projectTasksProvider(projectId));

    int velocity = 10;
    if (sprintsAsync.hasValue && allTasksAsync.hasValue) {
      final completed = sprintsAsync.value!
          .where((s) => s.status == SprintStatus.completed)
          .toList();
      velocity = SmartIntelligenceService.calculateVelocity(
          completed, allTasksAsync.value!);
    }

    return DraggableScrollableSheet(
      initialChildSize: 0.6,
      minChildSize: 0.3,
      maxChildSize: 0.9,
      expand: false,
      builder: (context, scrollController) {
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Add Backlog Tasks',
                      style: Theme.of(context).textTheme.titleMedium),
                  Row(
                    children: [
                      if (backlogAsync.hasValue &&
                          backlogAsync.value!.isNotEmpty)
                        FilledButton.tonalIcon(
                          icon: const Icon(Icons.auto_awesome, size: 16),
                          label: Text('Smart Plan ($velocity SP)'),
                          style: FilledButton.styleFrom(
                            backgroundColor:
                                AppColors.accentGreen.withValues(alpha: 0.2),
                            foregroundColor: AppColors.accentGreen,
                          ),
                          onPressed: () async {
                            final suggested =
                                SmartIntelligenceService.suggestSprintBacklog(
                              productBacklog: backlogAsync.value!,
                              teamVelocity: velocity,
                            );
                            if (suggested.isEmpty) return;

                            int count = 0;
                            for (final t in suggested) {
                              final success = await ref
                                  .read(sprintControllerProvider.notifier)
                                  .addTaskToSprint(t.id, sprint.id);
                              if (success) count++;
                            }
                            if (context.mounted) {
                              Navigator.pop(context);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                    content: Text(
                                        'Smart planned $count tasks for this sprint!')),
                              );
                              ref.invalidate(backlogTasksProvider(projectId));
                              ref.invalidate(sprintTasksProvider(
                                (sprintId: sprint.id, projectId: projectId),
                              ));
                            }
                          },
                        ),
                      const SizedBox(width: 8),
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: backlogAsync.when(
                data: (tasks) {
                  if (tasks.isEmpty) {
                    return const Center(
                      child: Padding(
                        padding: EdgeInsets.all(24),
                        child: Text('No backlog tasks available'),
                      ),
                    );
                  }
                  return ListView.builder(
                    controller: scrollController,
                    padding: const EdgeInsets.all(8),
                    itemCount: tasks.length,
                    itemBuilder: (context, index) {
                      final task = tasks[index];
                      return ListTile(
                        title: Text(task.title),
                        subtitle: Text(
                          '${task.priority.name} • ${task.storyPoints ?? 0} SP',
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.add_circle_outline),
                          onPressed: () async {
                            final success = await ref
                                .read(sprintControllerProvider.notifier)
                                .addTaskToSprint(task.id, sprint.id);
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(success
                                      ? '"${task.title}" added to sprint'
                                      : 'Failed to add task'),
                                ),
                              );
                              if (success) {
                                ref.invalidate(backlogTasksProvider(projectId));
                                ref.invalidate(sprintTasksProvider(
                                  (sprintId: sprint.id, projectId: projectId),
                                ));
                              }
                            }
                          },
                        ),
                      );
                    },
                  );
                },
                loading: () => const LoadingIndicator(),
                error: (e, _) => Center(child: Text(e.toString())),
              ),
            ),
          ],
        );
      },
    );
  }
}
