import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';

/// Comment input field (FR25)
class AddCommentField extends StatefulWidget {
  final ValueChanged<String> onSubmit;

  const AddCommentField({super.key, required this.onSubmit});

  @override
  State<AddCommentField> createState() => _AddCommentFieldState();
}

class _AddCommentFieldState extends State<AddCommentField> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: _controller,
            decoration: InputDecoration(
              hintText: AppStrings.addComment,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(24),
              ),
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            ),
            maxLines: null,
            textInputAction: TextInputAction.send,
            onSubmitted: _submit,
          ),
        ),
        const SizedBox(width: 8),
        IconButton(
          onPressed: () => _submit(_controller.text),
          icon: const Icon(Icons.send),
          color: AppColors.primaryBlue,
        ),
      ],
    );
  }

  void _submit(String text) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;
    widget.onSubmit(trimmed);
    _controller.clear();
  }
}
