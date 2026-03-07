import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../data/models/task_model.dart';

/// Priority badge widget
class PriorityIndicator extends StatelessWidget {
  final TaskPriority priority;

  const PriorityIndicator({super.key, required this.priority});

  @override
  Widget build(BuildContext context) {
    Color color;
    String label;
    switch (priority) {
      case TaskPriority.high:
        color = AppColors.priorityHigh;
        label = 'High';
        break;
      case TaskPriority.medium:
        color = AppColors.priorityMedium;
        label = 'Medium';
        break;
      case TaskPriority.low:
        color = AppColors.priorityLow;
        label = 'Low';
        break;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}
