import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../data/models/project_model.dart';

/// Sprint summary card in project details
class SprintInfoCard extends StatelessWidget {
  final ProjectModel project;

  const SprintInfoCard({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    final hasSprint = project.currentSprintId != null;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.timer_outlined, size: 20),
                const SizedBox(width: 8),
                Text(
                  AppStrings.currentSprint,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (hasSprint)
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.primaryBlue.withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.play_circle_filled,
                        color: AppColors.accentGreen, size: 24),
                    const SizedBox(width: 8),
                    const Text('Sprint active'),
                    const Spacer(),
                    TextButton(
                      onPressed: () {
                        context.go('/projects/${project.id}/sprint');
                      },
                      child: const Text('View'),
                    ),
                  ],
                ),
              )
            else
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey.withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.info_outline,
                        color: AppColors.textSecondary, size: 24),
                    SizedBox(width: 8),
                    Text(AppStrings.noActiveSprint),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
