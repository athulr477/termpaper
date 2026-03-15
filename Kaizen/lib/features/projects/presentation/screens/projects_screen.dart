import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/router/route_constants.dart';
import '../../../../core/theme/theme_provider.dart';
import '../../../../core/utils/permission_helper.dart';
import '../../../auth/data/models/user_model.dart';
import '../../../../core/widgets/empty_state_widget.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../core/widgets/shimmer_loading.dart';
import '../../../../core/widgets/error_widget.dart';
import '../../../auth/presentation/providers/auth_controller.dart';
import '../../../auth/presentation/providers/auth_state_provider.dart';
import '../providers/project_list_provider.dart';
import '../widgets/project_tile.dart';

/// Projects list screen (FR05)
class ProjectsScreen extends ConsumerWidget {
  const ProjectsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final projectsAsync = ref.watch(projectListProvider);
    final themeMode = ref.watch(themeModeProvider);
    final userAsync = ref.watch(currentUserProvider);

    // Debug logging for role verification
    userAsync.whenData((user) {
      if (user != null) {
        debugPrint('[ProjectsScreen] User loaded: uid=${user.id}, '
            'userType=${user.userType.name}, '
            'scrumRole=${user.scrumRole?.name}, '
            'email=${user.email}');
        debugPrint('[ProjectsScreen] canCreateProject=${PermissionHelper.canCreateProject(user)}');
      } else {
        debugPrint('[ProjectsScreen] User doc is null - role not initialized');
      }
    });

    // --- Safety: block UI if user document is not loaded ---
    // If user doc is still loading, show loading indicator
    if (userAsync.isLoading) {
      return Scaffold(
        appBar: AppBar(title: const Text(AppStrings.myProjects)),
        body: const LoadingIndicator(),
      );
    }

    // If user doc is null after loading, the user hasn't completed registration
    final user = userAsync.valueOrNull;
    if (user == null) {
      return Scaffold(
        appBar: AppBar(title: const Text(AppStrings.myProjects)),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, size: 64, color: Colors.orange),
                const SizedBox(height: 16),
                Text(
                  'User role not initialized. Please complete registration.',
                  style: Theme.of(context).textTheme.titleMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  'Your account was not fully set up. Please sign out and register again.',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.grey,
                      ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                ElevatedButton.icon(
                  onPressed: () async {
                    await ref.read(authControllerProvider.notifier).signOut();
                    if (context.mounted) {
                      context.go(RouteConstants.login);
                    }
                  },
                  icon: const Icon(Icons.logout),
                  label: const Text('Sign Out & Re-register'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    // Validate role for scrum team users
    if (user.userType == UserType.scrumTeam && user.scrumRole == null) {
      return Scaffold(
        appBar: AppBar(title: const Text(AppStrings.myProjects)),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.warning_amber_rounded, size: 64, color: Colors.orange),
                const SizedBox(height: 16),
                Text(
                  'User role not initialized. Please complete registration.',
                  style: Theme.of(context).textTheme.titleMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  'Your Scrum team role is missing. Please sign out and register with a valid role.',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.grey,
                      ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                ElevatedButton.icon(
                  onPressed: () async {
                    await ref.read(authControllerProvider.notifier).signOut();
                    if (context.mounted) {
                      context.go(RouteConstants.login);
                    }
                  },
                  icon: const Icon(Icons.logout),
                  label: const Text('Sign Out & Re-register'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final canCreate = PermissionHelper.canCreateProject(user);

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _getGreetingText(user.name),
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              'Your projects are breathing.',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
        centerTitle: false,
        actions: [
          // Theme toggle
          IconButton(
            icon: Icon(
              themeMode == ThemeMode.dark
                  ? Icons.light_mode_outlined
                  : Icons.dark_mode_outlined,
            ),
            tooltip: themeMode == ThemeMode.dark ? 'Light Mode' : 'Dark Mode',
            onPressed: () {
              ref.read(themeModeProvider.notifier).toggleTheme();
            },
          ),
          // QR scan to join project (FR13)
          IconButton(
            icon: const Icon(Icons.qr_code_scanner),
            tooltip: AppStrings.scanQRCode,
            onPressed: () => context.push(RouteConstants.qrScanner),
          ),
          // Profile
          IconButton(
            icon: const Icon(Icons.person_outline),
            onPressed: () => context.push(RouteConstants.profile),
          ),
        ],
      ),
      body: projectsAsync.when(
        data: (projects) {
          if (projects.isEmpty) {
            return const EmptyStateWidget(
              icon: Icons.folder_open_outlined,
              title: AppStrings.noProjects,
              description: AppStrings.noProjectsDescription,
            );
          }
          return RefreshIndicator(
            onRefresh: () async {
              ref.invalidate(projectListProvider);
            },
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: projects.length,
              itemBuilder: (context, index) {
                return ProjectTile(
                  project: projects[index],
                  onTap: () {
                    context.push(
                      '/projects/${projects[index].id}',
                    );
                  },
                );
              },
            ),
          );
        },
        loading: () => const ShimmerCardList(),
        error: (e, _) => AppErrorWidget(
          message: e.toString(),
          onRetry: () => ref.invalidate(projectListProvider),
        ),
      ),
      floatingActionButton: canCreate
          ? FloatingActionButton.extended(
              onPressed: () => context.push(RouteConstants.createProject),
              icon: const Icon(Icons.add),
              label: const Text(AppStrings.createProject),
            )
          : null,
    );
  }
}

/// Returns a time-aware greeting optionally including the user's first name.
String _getGreetingText(String name) {
  final hour = DateTime.now().hour;
  final greeting = hour < 12
      ? 'Good Morning'
      : hour < 17
          ? 'Good Afternoon'
          : 'Good Evening';
  return name.isNotEmpty ? '$greeting, $name.' : '$greeting.';
}
