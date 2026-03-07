import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_strings.dart';
import '../../data/models/task_model.dart';
import '../providers/task_controller.dart';

/// Edit task dialog (FR22)
class EditTaskDialog extends ConsumerStatefulWidget {
  final TaskModel task;

  const EditTaskDialog({super.key, required this.task});

  @override
  ConsumerState<EditTaskDialog> createState() => _EditTaskDialogState();
}

class _EditTaskDialogState extends ConsumerState<EditTaskDialog> {
  late final TextEditingController _titleController;
  late final TextEditingController _descController;
  late final TextEditingController _spController;
  late TaskPriority _priority;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.task.title);
    _descController = TextEditingController(text: widget.task.description);
    _spController = TextEditingController(
        text: widget.task.storyPoints?.toString() ?? '');
    _priority = widget.task.priority;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    _spController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text(AppStrings.editTask),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _titleController,
              decoration:
                  const InputDecoration(labelText: AppStrings.taskTitle),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _descController,
              decoration:
                  const InputDecoration(labelText: 'Description'),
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
            TextField(
              controller: _spController,
              decoration: const InputDecoration(
                  labelText: 'Story Points'),
              keyboardType: TextInputType.number,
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
          onPressed: _save,
          child: const Text(AppStrings.save),
        ),
      ],
    );
  }

  Future<void> _save() async {
    if (_titleController.text.trim().isEmpty) return;

    final sp = int.tryParse(_spController.text.trim());

    await ref.read(taskControllerProvider.notifier).updateTask(
          taskId: widget.task.id,
          title: _titleController.text.trim(),
          description: _descController.text.trim(),
          priority: _priority,
          storyPoints: sp,
        );

    if (mounted) Navigator.pop(context);
  }
}
