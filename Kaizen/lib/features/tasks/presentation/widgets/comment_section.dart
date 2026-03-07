import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../providers/task_controller.dart';
import '../providers/task_list_provider.dart';
import 'comment_tile.dart';
import 'add_comment_field.dart';

/// Comments container (FR25)
class CommentSection extends ConsumerWidget {
  final String taskId;
  final bool canComment;

  const CommentSection({
    super.key,
    required this.taskId,
    this.canComment = true,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final commentsAsync = ref.watch(commentsProvider(taskId));

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.chat_bubble_outline, size: 20),
              const SizedBox(width: 8),
              Text(
                AppStrings.comments,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Comment input – only PO, Dev, Normal (not SM)
          if (canComment)
            AddCommentField(
              onSubmit: (text) {
                ref.read(taskControllerProvider.notifier).addComment(
                      taskId: taskId,
                      text: text,
                    );
              },
            ),

          if (canComment) const SizedBox(height: 12),

          // Comments list
          commentsAsync.when(
            data: (comments) {
              if (comments.isEmpty) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 24),
                  child: Center(
                    child: Text(
                      AppStrings.noComments,
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium
                          ?.copyWith(color: AppColors.textSecondary),
                    ),
                  ),
                );
              }
              return Column(
                children:
                    comments.map((c) => CommentTile(comment: c)).toList(),
              );
            },
            loading: () =>
                const Center(child: CircularProgressIndicator()),
            error: (e, _) => Text(e.toString()),
          ),
        ],
      ),
    );
  }
}
