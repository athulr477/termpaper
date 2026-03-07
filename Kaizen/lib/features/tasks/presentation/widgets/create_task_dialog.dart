import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_strings.dart';
import '../../data/models/task_model.dart';
import '../../../../core/services/smart_intelligence_service.dart';
import '../providers/task_controller.dart';

/// Create task dialog (FR23)
class CreateTaskDialog extends ConsumerStatefulWidget {
  final String projectId;
  final VoidCallback? onCreated;

  const CreateTaskDialog({
    super.key,
    required this.projectId,
    this.onCreated,
  });

  @override
  ConsumerState<CreateTaskDialog> createState() => _CreateTaskDialogState();
}

class _CreateTaskDialogState extends ConsumerState<CreateTaskDialog> {
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  final _storyPointsController = TextEditingController();
  TaskPriority _priority = TaskPriority.medium;

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    _storyPointsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text(AppStrings.createTask),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: AppStrings.taskTitle,
                hintText: 'Enter task title',
              ),
              autofocus: true,
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _descController,
              decoration: const InputDecoration(
                labelText: 'Description',
                hintText: 'Optional description',
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<TaskPriority>(
              initialValue: _priority,
              decoration: const InputDecoration(labelText: 'Priority'),
              items: const [
                DropdownMenuItem(
                    value: TaskPriority.high, child: Text(AppStrings.high)),
                DropdownMenuItem(
                    value: TaskPriority.medium,
                    child: Text(AppStrings.medium)),
                DropdownMenuItem(
                    value: TaskPriority.low, child: Text(AppStrings.low)),
              ],
              onChanged: (v) => setState(() => _priority = v!),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _storyPointsController,
                    decoration: const InputDecoration(
                      labelText: 'Story Points',
                      hintText: 'Optional',
                    ),
                    keyboardType: TextInputType.number,
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton.tonalIcon(
                  onPressed: () {
                    final points = SmartIntelligenceService.estimateStoryPoints(
                      _titleController.text.trim(),
                      _descController.text.trim(),
                    );
                    _storyPointsController.text = points.toString();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Auto-estimated $points points based on description')),
                    );
                  },
                  icon: const Icon(Icons.auto_awesome, size: 16),
                  label: const Text('Auto-Estimate'),
                ),
              ],
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text(AppStrings.cancel),
        ),
        ElevatedButton(
          onPressed: _create,
          child: const Text(AppStrings.createTask),
        ),
      ],
    );
  }

  Future<void> _create() async {
    if (_titleController.text.trim().isEmpty) return;

    final sp = int.tryParse(_storyPointsController.text.trim());

    final success = await ref
        .read(taskControllerProvider.notifier)
        .createTask(
          projectId: widget.projectId,
          title: _titleController.text.trim(),
          description: _descController.text.trim(),
          priority: _priority,
          storyPoints: sp,
        );

    if (success && mounted) {
      Navigator.pop(context);
      widget.onCreated?.call();
    }
  }
}
