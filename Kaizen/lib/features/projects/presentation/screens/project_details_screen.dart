import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/router/route_constants.dart';
import '../../../../core/utils/permission_helper.dart';
import '../../../../core/widgets/confirmation_dialog.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../core/widgets/error_widget.dart';
import '../../data/models/project_model.dart';
import '../providers/project_controller.dart';
import '../providers/project_list_provider.dart';
import '../widgets/team_members_widget.dart';
import '../widgets/sprint_info_card.dart';

/// Project details screen
class ProjectDetailsScreen extends ConsumerWidget {
  final String projectId;

  const ProjectDetailsScreen({super.key, required this.projectId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final projectAsync = ref.watch(projectByIdProvider(projectId));
    final currentUserId = FirebaseAuth.instance.currentUser?.uid;

    return projectAsync.when(
      data: (project) {
        if (project == null) {
          return Scaffold(
            appBar: AppBar(),
            body: const Center(child: Text('Project not found')),
          );
        }

        final isCreator = project.creatorId == currentUserId;
        final isMember = project.members.any((m) => m.userId == currentUserId);
        final currentMember =
            project.members.where((m) => m.userId == currentUserId).firstOrNull;
        final userRole = currentMember?.role;
        final canEdit = currentUserId != null &&
            PermissionHelper.canEditProject(project, currentUserId);
        final canDelete = currentUserId != null &&
            PermissionHelper.canDeleteProject(project, currentUserId);

        return Scaffold(
          appBar: AppBar(
            title: Text(project.title),
            actions: [
              if (isMember)
                PopupMenuButton<String>(
                  onSelected: (value) => _handleMenuAction(
                      context, ref, value, project, isCreator),
                  itemBuilder: (context) => [
                    if (canEdit)
                      const PopupMenuItem(
                        value: 'edit',
                        child: ListTile(
                          leading: Icon(Icons.edit),
                          title: Text(AppStrings.editProject),
                          contentPadding: EdgeInsets.zero,
                        ),
                      ),
                    const PopupMenuItem(
                      value: 'qr',
                      child: ListTile(
                        leading: Icon(Icons.qr_code),
                        title: Text(AppStrings.shareQRCode),
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                    if (isMember && !isCreator)
                      const PopupMenuItem(
                        value: 'leave',
                        child: ListTile(
                          leading:
                              Icon(Icons.exit_to_app, color: Colors.orange),
                          title: Text(AppStrings.leaveProject),
                          contentPadding: EdgeInsets.zero,
                        ),
                      ),
                    if (canDelete)
                      const PopupMenuItem(
                        value: 'delete',
                        child: ListTile(
                          leading: Icon(Icons.delete, color: Colors.red),
                          title: Text(AppStrings.deleteProject),
                          contentPadding: EdgeInsets.zero,
                        ),
                      ),
                  ],
                ),
            ],
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Project info card
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                project.title,
                                style:
                                    Theme.of(context).textTheme.headlineSmall,
                              ),
                            ),
                            Chip(
                              label: Text(
                                project.mode == ProjectMode.work
                                    ? AppStrings.workMode
                                    : AppStrings.personalMode,
                              ),
                              backgroundColor: project.mode == ProjectMode.work
                                  ? AppColors.primaryBlue.withValues(alpha: 0.1)
                                  : AppColors.accentGreen
                                      .withValues(alpha: 0.1),
                            ),
                          ],
                        ),
                        if (project.description.isNotEmpty) ...[
                          const SizedBox(height: 8),
                          Text(
                            project.description,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ],
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Icon(Icons.people_outline,
                                size: 20, color: AppColors.textSecondary),
                            const SizedBox(width: 4),
                            Text(
                              '${project.members.length} members',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(color: AppColors.textSecondary),
                            ),
                            const SizedBox(width: 16),
                            Icon(Icons.task_alt,
                                size: 20, color: AppColors.textSecondary),
                            const SizedBox(width: 4),
                            Text(
                              '${project.taskIds.length} tasks',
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
                ),

                const SizedBox(height: 16),

                // User role badge (Scrum role-based UI)
                if (isMember && project.mode == ProjectMode.work)
                  Card(
                    color: AppColors.primaryBlue.withValues(alpha: 0.05),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        children: [
                          Icon(
                            _getRoleIcon(userRole),
                            color: AppColors.primaryBlue,
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Your Role: ${_getRoleDisplayName(userRole)}',
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.primaryBlue,
                                ),
                          ),
                          const Spacer(),
                          Chip(
                            label: Text(
                              isCreator ? 'Creator' : 'Member',
                              style: const TextStyle(fontSize: 10),
                            ),
                            visualDensity: VisualDensity.compact,
                          ),
                        ],
                      ),
                    ),
                  ),

                if (isMember && project.mode == ProjectMode.work)
                  const SizedBox(height: 16),

                // Sprint info
                SprintInfoCard(project: project),

                const SizedBox(height: 16),

                // Team members (FR15)
                TeamMembersWidget(members: project.members),

                const SizedBox(height: 24),

                // Navigation cards for Backlog, Sprint, QR
                Text(
                  'Quick Actions',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 12),

                // Product Backlog
                Card(
                  child: ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: Color(0xFFE3F2FD),
                      child: Icon(Icons.list_alt, color: AppColors.primaryBlue),
                    ),
                    title: const Text(AppStrings.productBacklog),
                    subtitle: Text('${project.taskIds.length} tasks'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      context.push('/projects/${project.id}/backlog');
                    },
                  ),
                ),
                const SizedBox(height: 8),

                // Sprint
                Card(
                  child: ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: Color(0xFFF3E5F5),
                      child: Icon(Icons.speed, color: Colors.purple),
                    ),
                    title: const Text(AppStrings.sprint),
                    subtitle: Text(
                      project.currentSprintId != null
                          ? 'Active Sprint'
                          : 'No active sprint',
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      context.push('/projects/${project.id}/sprint');
                    },
                  ),
                ),
                const SizedBox(height: 8),

                // Sprint History Link
                Card(
                  child: ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: Color(0xFFF3E5F5),
                      child: Icon(Icons.history, color: Colors.deepPurple),
                    ),
                    title: const Text('Sprint History'),
                    subtitle: const Text('View past sprint reports'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => context.push('/projects/${project.id}/sprint/report'),
                  ),
                ),
                const SizedBox(height: 8),

                // Share QR Code
                Card(
                  child: ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: Color(0xFFE8F5E9),
                      child: Icon(Icons.qr_code, color: Colors.green),
                    ),
                    title: const Text(AppStrings.shareQRCode),
                    subtitle: const Text('Invite others to join'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      context.push('${RouteConstants.projectQr}/${project.id}');
                    },
                  ),
                ),
                const SizedBox(height: 8),

                // Scan QR
                Card(
                  child: ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: Color(0xFFFFF3E0),
                      child: Icon(Icons.qr_code_scanner, color: Colors.orange),
                    ),
                    title: const Text(AppStrings.scanQRCode),
                    subtitle: const Text('Join another project'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      context.push(RouteConstants.qrScanner);
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
      loading: () => Scaffold(
        appBar: AppBar(),
        body: const LoadingIndicator(),
      ),
      error: (e, _) => Scaffold(
        appBar: AppBar(),
        body: AppErrorWidget(
          message: e.toString(),
          onRetry: () => ref.invalidate(projectByIdProvider(projectId)),
        ),
      ),
    );
  }

  void _handleMenuAction(BuildContext context, WidgetRef ref, String action,
      ProjectModel project, bool isCreator) {
    switch (action) {
      case 'edit':
        _showEditDialog(context, ref, project);
        break;
      case 'qr':
        context.push('${RouteConstants.projectQr}/${project.id}');
        break;
      case 'leave':
        ConfirmationDialog.show(
          context: context,
          title: AppStrings.leaveProject,
          message: 'Are you sure you want to leave "${project.title}"?',
          confirmText: 'Leave',
          onConfirm: () async {
            await ref
                .read(projectControllerProvider.notifier)
                .leaveProject(project.id);
            if (context.mounted) context.go(RouteConstants.home);
          },
        );
        break;
      case 'delete':
        ConfirmationDialog.show(
          context: context,
          title: AppStrings.deleteProject,
          message:
              'Are you sure you want to delete "${project.title}"? This cannot be undone.',
          confirmText: AppStrings.delete,
          isDestructive: true,
          onConfirm: () async {
            await ref
                .read(projectControllerProvider.notifier)
                .deleteProject(project.id);
            if (context.mounted) context.go(RouteConstants.home);
          },
        );
        break;
    }
  }

  void _showEditDialog(
      BuildContext context, WidgetRef ref, ProjectModel project) {
    final titleController = TextEditingController(text: project.title);
    final descController = TextEditingController(text: project.description);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(AppStrings.editProject),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: AppStrings.projectTitle,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: descController,
              decoration: const InputDecoration(
                labelText: AppStrings.projectDescription,
              ),
              maxLines: 3,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(AppStrings.cancel),
          ),
          ElevatedButton(
            onPressed: () async {
              await ref.read(projectControllerProvider.notifier).updateProject(
                    projectId: project.id,
                    title: titleController.text.trim(),
                    description: descController.text.trim(),
                  );
              if (context.mounted) {
                Navigator.pop(context);
                ref.invalidate(projectByIdProvider(project.id));
              }
            },
            child: const Text(AppStrings.save),
          ),
        ],
      ),
    );
  }

  static IconData _getRoleIcon(String? role) {
    if (role == null) return Icons.person_outline;
    final normalized = role.toLowerCase().replaceAll(' ', '').replaceAll('_', '');
    
    switch (normalized) {
      case 'scrummaster':
        return Icons.shield_outlined;
      case 'productowner':
        return Icons.inventory_outlined;
      case 'developer':
        return Icons.code;
      default:
        return Icons.person_outline;
    }
  }

  static String _getRoleDisplayName(String? role) {
    if (role == null) return 'Member';
    final normalized = role.toLowerCase().replaceAll(' ', '').replaceAll('_', '');

    switch (normalized) {
      case 'scrummaster':
        return 'Scrum Master';
      case 'productowner':
        return 'Product Owner';
      case 'developer':
        return 'Developer';
      default:
        return 'Member';
    }
  }
}
