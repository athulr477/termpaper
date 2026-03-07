import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../tasks/data/models/task_model.dart';

/// Sprint progress visualization card
class SprintProgressCard extends StatelessWidget {
  final List<TaskModel> tasks;

  const SprintProgressCard({super.key, required this.tasks});

  @override
  Widget build(BuildContext context) {
    final total = tasks.length;
    final done = tasks.where((t) => t.status == TaskStatus.done).length;
    final inProgress =
        tasks.where((t) => t.status == TaskStatus.inProgress).length;
    final toDo = tasks.where((t) => t.status == TaskStatus.toDo).length;
    final progress = total > 0 ? done / total : 0.0;

    // Story points calculation
    final totalSP = tasks.fold<int>(0, (sum, t) => sum + (t.storyPoints ?? 0));
    final doneSP = tasks
        .where((t) => t.status == TaskStatus.done)
        .fold<int>(0, (sum, t) => sum + (t.storyPoints ?? 0));

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Progress',
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),

            // Progress bar
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: SizedBox(
                height: 24,
                child: total > 0
                    ? Row(
                        children: [
                          if (done > 0)
                            Flexible(
                              flex: done,
                              child: Container(color: AppColors.statusDone),
                            ),
                          if (inProgress > 0)
                            Flexible(
                              flex: inProgress,
                              child: Container(color: AppColors.statusInProgress),
                            ),
                          if (toDo > 0)
                            Flexible(
                              flex: toDo,
                              child: Container(color: AppColors.statusToDo),
                            ),
                        ],
                      )
                    : Container(
                        decoration: BoxDecoration(
                          color: Colors.grey.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
              ),
            ),

            const SizedBox(height: 12),

            // Stats
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _StatItem(
                  color: AppColors.statusToDo,
                  label: 'To Do',
                  value: '$toDo',
                ),
                _StatItem(
                  color: AppColors.statusInProgress,
                  label: 'In Progress',
                  value: '$inProgress',
                ),
                _StatItem(
                  color: AppColors.statusDone,
                  label: 'Done',
                  value: '$done',
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Percentage and story points
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${(progress * 100).toStringAsFixed(0)}% complete',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryBlue,
                      ),
                ),
                if (totalSP > 0)
                  Text(
                    '$doneSP / $totalSP SP',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final Color color;
  final String label;
  final String value;

  const _StatItem({
    required this.color,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 4),
            Text(value,
                style: const TextStyle(
                    fontWeight: FontWeight.bold, fontSize: 16)),
          ],
        ),
        const SizedBox(height: 2),
        Text(label,
            style: Theme.of(context)
                .textTheme
                .bodySmall
                ?.copyWith(color: AppColors.textSecondary)),
      ],
    );
  }
}
