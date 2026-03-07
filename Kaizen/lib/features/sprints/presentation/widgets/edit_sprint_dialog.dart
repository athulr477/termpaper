import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_strings.dart';
import '../../data/models/sprint_model.dart';
import '../providers/sprint_controller.dart';

/// Edit sprint dialog (FR18) – modify title, start date, finish date
class EditSprintDialog extends ConsumerStatefulWidget {
  final SprintModel sprint;

  const EditSprintDialog({super.key, required this.sprint});

  @override
  ConsumerState<EditSprintDialog> createState() => _EditSprintDialogState();
}

class _EditSprintDialogState extends ConsumerState<EditSprintDialog> {
  late final TextEditingController _titleController;
  late DateTime _startDate;
  late DateTime _endDate;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.sprint.title);
    _startDate = widget.sprint.startDate;
    _endDate = widget.sprint.endDate;
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text(AppStrings.editSprint),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Sprint Title',
                hintText: 'e.g. Sprint 1',
              ),
              autofocus: true,
            ),
            const SizedBox(height: 16),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.play_arrow),
              title: const Text(AppStrings.startDate),
              subtitle: Text(_formatDate(_startDate)),
              onTap: _isSaving
                  ? null
                  : () async {
                      final today = DateTime.now();
                      final firstAllowed = _startDate.isBefore(today)
                          ? _startDate
                          : DateTime(
                              today.year, today.month, today.day);
                      final date = await showDatePicker(
                        context: context,
                        initialDate: _startDate,
                        firstDate: firstAllowed,
                        lastDate:
                            firstAllowed.add(const Duration(days: 365)),
                      );
                      if (date != null) {
                        setState(() {
                          _startDate = date;
                          if (_endDate.isBefore(_startDate)) {
                            _endDate =
                                _startDate.add(const Duration(days: 14));
                          }
                        });
                      }
                    },
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.stop),
              title: const Text(AppStrings.endDate),
              subtitle: Text(_formatDate(_endDate)),
              onTap: _isSaving
                  ? null
                  : () async {
                      final initial = _endDate.isBefore(_startDate)
                          ? _startDate
                          : _endDate;
                      final date = await showDatePicker(
                        context: context,
                        initialDate: initial,
                        firstDate: _startDate,
                        lastDate:
                            _startDate.add(const Duration(days: 365)),
                      );
                      if (date != null) setState(() => _endDate = date);
                    },
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: _isSaving ? null : () => Navigator.pop(context),
          child: const Text(AppStrings.cancel),
        ),
        ElevatedButton(
          onPressed: _isSaving ? null : _save,
          child: _isSaving
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Text(AppStrings.save),
        ),
      ],
    );
  }

  String _formatDate(DateTime date) =>
      '${date.day}/${date.month}/${date.year}';

  Future<void> _save() async {
    final title = _titleController.text.trim();
    if (title.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a sprint title')),
      );
      return;
    }

    setState(() => _isSaving = true);

    try {
      final success =
          await ref.read(sprintControllerProvider.notifier).editSprint(
                sprintId: widget.sprint.id,
                projectId: widget.sprint.projectId,
                title: title,
                startDate: _startDate,
                endDate: _endDate,
              );

      if (mounted) {
        if (success) {
          Navigator.pop(context);
        } else {
          setState(() => _isSaving = false);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Failed to update sprint. Please try again.'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isSaving = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
        );
      }
    }
  }
}
