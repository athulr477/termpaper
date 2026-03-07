import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_strings.dart';
import '../providers/sprint_controller.dart';

/// Create sprint dialog (FR18)
class CreateSprintDialog extends ConsumerStatefulWidget {
  final String projectId;

  const CreateSprintDialog({super.key, required this.projectId});

  @override
  ConsumerState<CreateSprintDialog> createState() =>
      _CreateSprintDialogState();
}

class _CreateSprintDialogState extends ConsumerState<CreateSprintDialog> {
  final _titleController = TextEditingController();
  late DateTime _startDate;
  late DateTime _endDate;
  bool _isCreating = false;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _startDate = DateTime(now.year, now.month, now.day);
    _endDate = _startDate.add(const Duration(days: 14));
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text(AppStrings.createSprint),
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
              onTap: _isCreating ? null : () async {
                final today = DateTime(_startDate.year, _startDate.month, _startDate.day);
                final initial = _startDate.isBefore(today) ? today : _startDate;

                final date = await showDatePicker(
                  context: context,
                  initialDate: initial,
                  firstDate: today,
                  lastDate: today.add(const Duration(days: 365)),
                );
                if (date != null) setState(() => _startDate = date);
              },
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.stop),
              title: const Text(AppStrings.endDate),
              subtitle: Text(_formatDate(_endDate)),
              onTap: _isCreating ? null : () async {
                final initial = _endDate.isBefore(_startDate) ? _startDate : _endDate;

                final date = await showDatePicker(
                  context: context,
                  initialDate: initial,
                  firstDate: _startDate,
                  lastDate: _startDate.add(const Duration(days: 365)),
                );
                if (date != null) setState(() => _endDate = date);
              },
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: _isCreating ? null : () => Navigator.pop(context),
          child: const Text(AppStrings.cancel),
        ),
        ElevatedButton(
          onPressed: _isCreating ? null : _create,
          child: _isCreating
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Text(AppStrings.createSprint),
        ),
      ],
    );
  }

  String _formatDate(DateTime date) =>
      '${date.day}/${date.month}/${date.year}';

  Future<void> _create() async {
    if (_titleController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a sprint title')),
      );
      return;
    }

    setState(() => _isCreating = true);

    try {
      final success = await ref
          .read(sprintControllerProvider.notifier)
          .createSprint(
            projectId: widget.projectId,
            title: _titleController.text.trim(),
            startDate: _startDate,
            endDate: _endDate,
          );

      if (mounted) {
        if (success) {
          Navigator.pop(context);
        } else {
          setState(() => _isCreating = false);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Failed to create sprint. Please try again.'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isCreating = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }
}
