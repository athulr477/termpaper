import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';

/// Card displaying an AI suggestion with accept/dismiss actions.
class AiSuggestionCard extends StatelessWidget {
  final String title;
  final String content;
  final VoidCallback? onAccept;
  final VoidCallback? onDismiss;
  final String acceptLabel;
  final String dismissLabel;
  final Widget? trailing;

  const AiSuggestionCard({
    super.key,
    required this.title,
    required this.content,
    this.onAccept,
    this.onDismiss,
    this.acceptLabel = 'Apply',
    this.dismissLabel = 'Dismiss',
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: AppColors.accentGreen.withValues(alpha: 0.3),
          width: 1.5,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.auto_awesome, size: 18, color: AppColors.accentGreen),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    title,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppColors.accentGreen,
                        ),
                  ),
                ),
                if (trailing != null) trailing!,
              ],
            ),
            const SizedBox(height: 8),
            Text(
              content,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            if (onAccept != null || onDismiss != null) ...[
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  if (onDismiss != null)
                    TextButton(
                      onPressed: onDismiss,
                      child: Text(dismissLabel),
                    ),
                  if (onAccept != null) ...[
                    const SizedBox(width: 8),
                    FilledButton.icon(
                      onPressed: onAccept,
                      icon: const Icon(Icons.check, size: 16),
                      label: Text(acceptLabel),
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.accentGreen,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
