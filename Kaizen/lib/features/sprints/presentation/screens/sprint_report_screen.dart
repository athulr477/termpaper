import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../data/models/sprint_model.dart';
import '../../../tasks/presentation/providers/task_list_provider.dart';
import '../providers/sprint_controller.dart';
import '../widgets/sprint_progress_card.dart';
import '../widgets/burndown_chart.dart';

/// Sprint report / history screen (FR20)
class SprintReportScreen extends ConsumerWidget {
  final String projectId;

  const SprintReportScreen({super.key, required this.projectId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sprintsAsync = ref.watch(projectSprintsProvider(projectId));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sprint History'),
      ),
      body: sprintsAsync.when(
        data: (sprints) {
          if (sprints.isEmpty) {
            return const Center(child: Text('No sprints yet'));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: sprints.length,
            itemBuilder: (context, index) {
              final sprint = sprints[index];
              return _SprintReportCard(sprint: sprint);
            },
          );
        },
        loading: () => const LoadingIndicator(),
        error: (e, _) => Center(child: Text(e.toString())),
      ),
    );
  }
}

class _SprintReportCard extends ConsumerWidget {
  final SprintModel sprint;

  const _SprintReportCard({required this.sprint});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasksAsync = ref.watch(
      sprintTasksProvider((sprintId: sprint.id, projectId: sprint.projectId)),
    );

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ExpansionTile(
        title: Text(sprint.title),
        subtitle: Text(
          _statusLabel(sprint.status),
          style: TextStyle(
            color: _statusColor(sprint.status),
            fontSize: 12,
          ),
        ),
        trailing: Text(
          '${sprint.durationDays} days',
          style: Theme.of(context)
              .textTheme
              .bodySmall
              ?.copyWith(color: AppColors.textSecondary),
        ),
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${_formatDate(sprint.startDate)} → ${_formatDate(sprint.endDate)}',
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(color: AppColors.textSecondary),
                ),
                const SizedBox(height: 12),
                tasksAsync.when(
                  data: (tasks) => Column(
                    children: [
                      SprintProgressCard(tasks: tasks),
                      const SizedBox(height: 12),
                      BurndownChart(sprint: sprint, tasks: tasks),
                    ],
                  ),
                  loading: () => const LoadingIndicator(),
                  error: (e, _) => Text(e.toString()),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _statusLabel(SprintStatus status) {
    switch (status) {
      case SprintStatus.planning:
        return 'Planning';
      case SprintStatus.active:
        return 'Active';
      case SprintStatus.completed:
        return 'Completed';
    }
  }

  Color _statusColor(SprintStatus status) {
    switch (status) {
      case SprintStatus.planning:
        return Colors.amber;
      case SprintStatus.active:
        return AppColors.accentGreen;
      case SprintStatus.completed:
        return AppColors.primaryBlue;
    }
  }

  String _formatDate(DateTime date) =>
      '${date.day}/${date.month}/${date.year}';
}
