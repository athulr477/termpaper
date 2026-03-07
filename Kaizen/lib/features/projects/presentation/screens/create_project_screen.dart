import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../providers/project_controller.dart';

/// Create project form screen (FR09, FR11)
class CreateProjectScreen extends ConsumerStatefulWidget {
  const CreateProjectScreen({super.key});

  @override
  ConsumerState<CreateProjectScreen> createState() =>
      _CreateProjectScreenState();
}

class _CreateProjectScreenState extends ConsumerState<CreateProjectScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _inviteEmailController = TextEditingController();
  final List<String> _inviteEmails = [];

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _inviteEmailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controllerState = ref.watch(projectControllerProvider);

    ref.listen(projectControllerProvider, (_, state) {
      if (state.hasError) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(state.error.toString()),
            backgroundColor: Colors.red,
          ),
        );
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.createProject),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              CustomTextField(
                controller: _titleController,
                label: AppStrings.projectTitle,
                hint: 'Enter project title',
                prefixIcon: Icons.title,
                validator: Validators.projectTitle,
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: _descriptionController,
                label: AppStrings.projectDescription,
                hint: 'Describe your project (optional)',
                prefixIcon: Icons.description_outlined,
                maxLines: 4,
              ),
              const SizedBox(height: 24),

              // Team member invitation
              Text(
                'Invite Team Members (optional)',
                style: Theme.of(context).textTheme.titleSmall,
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _inviteEmailController,
                      decoration: const InputDecoration(
                        hintText: 'Enter email address',
                        prefixIcon: Icon(Icons.email_outlined),
                        isDense: true,
                      ),
                      keyboardType: TextInputType.emailAddress,
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filled(
                    onPressed: _addInviteEmail,
                    icon: const Icon(Icons.add),
                  ),
                ],
              ),
              if (_inviteEmails.isNotEmpty) ...[
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  runSpacing: 4,
                  children: _inviteEmails.map((email) {
                    return Chip(
                      label: Text(email, style: const TextStyle(fontSize: 12)),
                      deleteIcon: const Icon(Icons.close, size: 16),
                      onDeleted: () {
                        setState(() => _inviteEmails.remove(email));
                      },
                      visualDensity: VisualDensity.compact,
                    );
                  }).toList(),
                ),
              ],

              const SizedBox(height: 32),
              CustomButton(
                text: AppStrings.createProject,
                isLoading: controllerState.isLoading,
                onPressed: _createProject,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _addInviteEmail() {
    final email = _inviteEmailController.text.trim();
    if (email.isEmpty) return;
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Invalid email address')),
      );
      return;
    }
    if (_inviteEmails.contains(email)) return;
    setState(() {
      _inviteEmails.add(email);
      _inviteEmailController.clear();
    });
  }

  Future<void> _createProject() async {
    if (!_formKey.currentState!.validate()) return;

    final success = await ref
        .read(projectControllerProvider.notifier)
        .createProject(
          title: _titleController.text.trim(),
          description: _descriptionController.text.trim(),
          inviteEmails: List<String>.from(_inviteEmails),
        );

    if (success && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(AppStrings.projectCreated)),
      );
      context.pop();
    }
  }
}
