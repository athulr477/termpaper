import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/widgets/empty_state_widget.dart';
import '../../../../core/widgets/shimmer_loading.dart';
import '../../../../core/widgets/error_widget.dart';
import '../../../auth/presentation/providers/permission_provider.dart';
import '../providers/task_controller.dart';
import '../providers/task_filter_provider.dart';
import '../providers/task_list_provider.dart';
import '../widgets/task_tile.dart';
import '../widgets/task_filter_chips.dart';
import '../widgets/create_task_dialog.dart';
import '../../../../core/services/smart_intelligence_service.dart';
import '../../../ai/presentation/widgets/ai_assist_button.dart';

/// Product backlog screen - shows tasks NOT in sprint
class ProductBacklogScreen extends ConsumerWidget {
  final String projectId;

  const ProductBacklogScreen({super.key, required this.projectId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasksAsync = ref.watch(backlogTasksProvider(projectId));
    final filter = ref.watch(taskFilterProvider);
    final permAsync = ref.watch(projectPermissionsProvider(projectId));

    // Resolve permissions: show FAB while loading (optimistic),
    // log errors visibly, and default to true for better UX.
    final canManageTask = permAsync.when(
      data: (p) => p.canManageTask,
      loading: () => true,
      error: (e, _) {
        debugPrint('[BacklogScreen] Permission error: $e');
        return true;
      },
    );
    final canChangeStatus = permAsync.when(
      data: (p) => p.canChangeTaskStatus,
      loading: () => true,
      error: (e, _) => true,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.productBacklog),
        actions: [
          if (canManageTask)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: AiAssistButton(
                label: 'AI Triage',
                onPressed: () {
                  // Toggle the 'Needs Attention' smart filter
                  final current = ref.read(taskFilterProvider);
                  ref.read(taskFilterProvider.notifier).state =
                      current.copyWith(needsAttention: !current.needsAttention);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        current.needsAttention
                            ? 'AI filter cleared'
                            : '✨ Showing tasks that need attention',
                      ),
                      duration: const Duration(seconds: 2),
                    ),
                  );
                },
              ),
            ),
        ],
      ),
      body: Column(
        children: [
          TaskFilterChips(
            currentFilter: filter,
            onFilterChanged: (newFilter) {
              ref.read(taskFilterProvider.notifier).state = newFilter;
            },
          ),
          Expanded(
            child: tasksAsync.when(
              data: (tasks) {
                // Apply filters
                var filtered = tasks;
                if (filter.statusFilter != null) {
                  filtered = filtered
                      .where((t) => t.status == filter.statusFilter)
                      .toList();
                }
                if (filter.priorityFilter != null) {
                  filtered = filtered
                      .where((t) => t.priority == filter.priorityFilter)
                      .toList();
                }
                if (filter.assignedToMe) {
                  final uid = FirebaseAuth.instance.currentUser?.uid;
                  filtered =
                      filtered.where((t) => t.assignedToUserId == uid).toList();
                }
                if (filter.needsAttention) {
                  filtered = filtered
                      .where((t) => SmartIntelligenceService.needsAttention(t))
                      .toList();
                }
                if (filter.unestimated) {
                  filtered =
                      filtered.where((t) => t.storyPoints == null).toList();
                }

                if (filtered.isEmpty) {
                  return const EmptyStateWidget(
                    icon: Icons.task_outlined,
                    title: AppStrings.noTasks,
                    description: AppStrings.noTasksDescription,
                  );
                }

                return RefreshIndicator(
                  onRefresh: () async {
                    ref.invalidate(backlogTasksProvider(projectId));
                  },
                  child: ReorderableListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: filtered.length,
                    onReorder: (oldIndex, newIndex) {
                      // Adjust index for ReorderableListView behavior
                      if (newIndex > oldIndex) newIndex--;
                      // Reorder is visual-only for now (no persistence)
                      // The list is already sorted by priority
                    },
                    proxyDecorator: (child, index, animation) {
                      return Material(
                        elevation: 4,
                        borderRadius: BorderRadius.circular(12),
                        child: child,
                      );
                    },
                    itemBuilder: (context, index) {
                      return TaskTile(
                        key: ValueKey(filtered[index].id),
                        task: filtered[index],
                        onTap: () {
                          context.push(
                            '/projects/$projectId/tasks/${filtered[index].id}',
                          );
                        },
                        onPriorityChanged: canManageTask
                            ? (priority) async {
                                await ref
                                    .read(taskControllerProvider.notifier)
                                    .updateTask(
                                      taskId: filtered[index].id,
                                      priority: priority,
                                    );
                              }
                            : null,
                        onStatusChanged: canChangeStatus
                            ? (status) async {
                                await ref
                                    .read(taskControllerProvider.notifier)
                                    .updateTask(
                                      taskId: filtered[index].id,
                                      status: status,
                                    );
                              }
                            : null,
                        onDelete: canManageTask
                            ? () async {
                                await ref
                                    .read(taskControllerProvider.notifier)
                                    .deleteTask(filtered[index].id, projectId);
                              }
                            : null,
                      );
                    },
                  ),
                );
              },
              loading: () => const ShimmerCardList(),
              error: (e, _) => AppErrorWidget(
                message: e.toString(),
                onRetry: () => ref.invalidate(backlogTasksProvider(projectId)),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: canManageTask
          ? FloatingActionButton.extended(
              onPressed: () => _showCreateTaskDialog(context, ref),
              icon: const Icon(Icons.add),
              label: const Text(AppStrings.createTask),
            )
          : null,
    );
  }

  void _showCreateTaskDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => CreateTaskDialog(
        projectId: projectId,
        onCreated: () {
          ref.invalidate(backlogTasksProvider(projectId));
        },
      ),
    );
  }
}
