import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../data/models/project_model.dart';

/// Project card widget for list display
class ProjectTile extends StatelessWidget {
  final ProjectModel project;
  final VoidCallback onTap;

  const ProjectTile({
    super.key,
    required this.project,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  // Project icon/photo
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: AppColors.primaryBlue.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: project.photoUrl != null
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.network(
                              project.photoUrl!,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => const Icon(
                                Icons.folder_outlined,
                                color: AppColors.primaryBlue,
                              ),
                            ),
                          )
                        : const Icon(
                            Icons.folder_outlined,
                            color: AppColors.primaryBlue,
                            size: 28,
                          ),
                  ),
                  const SizedBox(width: 16),
                  // Project info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          project.title,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Icon(Icons.people_outline,
                                size: 16, color: AppColors.textSecondary),
                            const SizedBox(width: 4),
                            Text(
                              '${project.members.length}',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(color: AppColors.textSecondary),
                            ),
                            const SizedBox(width: 12),
                            Icon(Icons.task_alt,
                                size: 16, color: AppColors.textSecondary),
                            const SizedBox(width: 4),
                            Text(
                              '${project.taskIds.length}',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(color: AppColors.textSecondary),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  // Mode badge
                  Chip(
                    label: Text(
                      project.mode == ProjectMode.work ? 'Work' : 'Personal',
                      style: const TextStyle(fontSize: 11),
                    ),
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    visualDensity: VisualDensity.compact,
                  ),
                  const SizedBox(width: 4),
                  const Icon(Icons.chevron_right, color: AppColors.textSecondary),
                ],
              ),
              // Sprint status indicator
              if (project.currentSprintId != null)
                Padding(
                  padding: const EdgeInsets.only(left: 72, top: 8),
                  child: Row(
                    children: [
                      Icon(Icons.speed,
                          size: 12, color: AppColors.accentGreen),
                      const SizedBox(width: 4),
                      Text(
                        'Sprint active',
                        style: TextStyle(
                          fontSize: 10,
                          color: AppColors.accentGreen,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            value: null,
                            minHeight: 3,
                            backgroundColor:
                                AppColors.accentGreen.withValues(alpha: 0.15),
                            valueColor: AlwaysStoppedAnimation<Color>(
                                AppColors.accentGreen),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
