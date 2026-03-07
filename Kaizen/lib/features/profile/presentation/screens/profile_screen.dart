import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/router/route_constants.dart';
import '../../../../core/theme/theme_provider.dart';
import '../../../../core/widgets/confirmation_dialog.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../auth/data/models/user_model.dart';
import '../../../auth/presentation/providers/auth_controller.dart';
import '../../../projects/presentation/providers/project_list_provider.dart';
import '../providers/profile_controller.dart';
import '../widgets/profile_header.dart';
import '../widgets/profile_info_tile.dart';

/// Profile screen (FR06)
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileAsync = ref.watch(userProfileProvider);
    final projectsAsync = ref.watch(projectListProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.profile),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            onPressed: () => context.push(RouteConstants.editProfile),
          ),
        ],
      ),
      body: profileAsync.when(
        data: (user) {
          if (user == null) {
            return const Center(child: Text('User not found'));
          }
          return SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              24,
              24,
              24,
              24 + MediaQuery.of(context).padding.bottom,
            ),
            child: Column(
              children: [
                ProfileHeader(user: user),
                const SizedBox(height: 32),
                ProfileInfoTile(
                  icon: Icons.email_outlined,
                  label: AppStrings.email,
                  value: user.email,
                ),
                ProfileInfoTile(
                  icon: Icons.person_outline,
                  label: 'User Type',
                  value: user.userType == UserType.normal
                      ? AppStrings.normalUser
                      : AppStrings.scrumTeamUser,
                ),
                if (user.scrumRole != null)
                  ProfileInfoTile(
                    icon: Icons.badge_outlined,
                    label: 'Scrum Role',
                    value: _getRoleName(user.scrumRole!),
                  ),
                ProfileInfoTile(
                  icon: Icons.folder_outlined,
                  label: AppStrings.projects,
                  value: '${user.projectIds.length} projects',
                ),

                // Active projects list
                const SizedBox(height: 16),
                projectsAsync.when(
                  data: (projects) {
                    if (projects.isEmpty) return const SizedBox.shrink();
                    return Card(
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Active Projects',
                                style: Theme.of(context).textTheme.titleSmall),
                            const SizedBox(height: 8),
                            Wrap(
                              spacing: 8,
                              runSpacing: 4,
                              children: projects.map((p) {
                                final isCreator = p.creatorId ==
                                    FirebaseAuth.instance.currentUser?.uid;
                                return Chip(
                                  avatar: Icon(
                                    isCreator
                                        ? Icons.star
                                        : Icons.person,
                                    size: 16,
                                    color: isCreator
                                        ? AppColors.accentOrange
                                        : AppColors.primaryBlue,
                                  ),
                                  label: Text(p.title,
                                      style: const TextStyle(fontSize: 12)),
                                  visualDensity: VisualDensity.compact,
                                );
                              }).toList(),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                  loading: () => const SizedBox.shrink(),
                  error: (_, __) => const SizedBox.shrink(),
                ),

                const SizedBox(height: 24),

                // Theme toggle
                Builder(builder: (context) {
                  final themeMode = ref.watch(themeModeProvider);
                  return Card(
                    child: SwitchListTile(
                      secondary: Icon(
                        themeMode == ThemeMode.dark
                            ? Icons.dark_mode
                            : Icons.light_mode,
                        color: AppColors.primaryBlue,
                      ),
                      title: const Text('Dark Mode'),
                      subtitle: Text(
                        themeMode == ThemeMode.dark
                            ? 'Dark theme active'
                            : 'Light theme active',
                      ),
                      value: themeMode == ThemeMode.dark,
                      onChanged: (_) {
                        ref.read(themeModeProvider.notifier).toggleTheme();
                      },
                    ),
                  );
                }),

                const SizedBox(height: 16),

                // Change password
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.lock_outline,
                        color: AppColors.primaryBlue),
                    title: const Text('Change Password'),
                    subtitle: const Text('Update your account password'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => _showChangePasswordDialog(context),
                  ),
                ),

                const SizedBox(height: 24),

                // Sign out with confirmation
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () => _confirmSignOut(context, ref),
                    icon: const Icon(Icons.logout, color: AppColors.error),
                    label: const Text(
                      AppStrings.signOut,
                      style: TextStyle(color: AppColors.error),
                    ),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: AppColors.error),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          );
        },
        loading: () => const LoadingIndicator(),
        error: (e, _) => Center(child: Text(e.toString())),
      ),
    );
  }

  void _confirmSignOut(BuildContext context, WidgetRef ref) {
    ConfirmationDialog.show(
      context: context,
      title: AppStrings.signOut,
      message: 'Are you sure you want to sign out?',
      confirmText: AppStrings.signOut,
      isDestructive: true,
      onConfirm: () async {
        await ref.read(authControllerProvider.notifier).signOut();
        if (context.mounted) {
          context.go(RouteConstants.login);
        }
      },
    );
  }

  void _showChangePasswordDialog(BuildContext context) {
    final currentPwController = TextEditingController();
    final newPwController = TextEditingController();
    final confirmPwController = TextEditingController();
    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Change Password'),
        content: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: currentPwController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Current Password',
                  prefixIcon: Icon(Icons.lock_outline),
                ),
                validator: (v) =>
                    (v == null || v.isEmpty) ? 'Required' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: newPwController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'New Password',
                  prefixIcon: Icon(Icons.lock_reset),
                ),
                validator: (v) {
                  if (v == null || v.isEmpty) return 'Required';
                  if (v.length < 6) return 'At least 6 characters';
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: confirmPwController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Confirm New Password',
                  prefixIcon: Icon(Icons.lock_reset),
                ),
                validator: (v) {
                  if (v != newPwController.text) return 'Passwords don\'t match';
                  return null;
                },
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
            onPressed: () async {
              if (!formKey.currentState!.validate()) return;
              try {
                final user = FirebaseAuth.instance.currentUser;
                if (user == null || user.email == null) return;

                // Re-authenticate
                final credential = EmailAuthProvider.credential(
                  email: user.email!,
                  password: currentPwController.text,
                );
                await user.reauthenticateWithCredential(credential);
                await user.updatePassword(newPwController.text);

                if (context.mounted) {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text('Password changed successfully')),
                  );
                }
              } on FirebaseAuthException catch (e) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(e.message ?? 'Failed to change password'),
                      backgroundColor: AppColors.error,
                    ),
                  );
                }
              }
            },
            child: const Text('Update'),
          ),
        ],
      ),
    );
  }

  String _getRoleName(ScrumRole role) {
    switch (role) {
      case ScrumRole.scrumMaster:
        return AppStrings.scrumMaster;
      case ScrumRole.productOwner:
        return AppStrings.productOwner;
      case ScrumRole.developer:
        return AppStrings.developer;
    }
  }
}
