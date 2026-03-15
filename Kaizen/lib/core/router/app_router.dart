import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/providers/auth_state_provider.dart';
import '../../features/auth/data/models/user_model.dart';
import '../../features/auth/presentation/screens/splash_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/choose_registration_screen.dart';
import '../../features/auth/presentation/screens/register_normal_screen.dart';
import '../../features/auth/presentation/screens/register_scrum_screen.dart';
import '../../features/auth/presentation/screens/reset_password_screen.dart';
import '../../features/auth/presentation/screens/google_user_type_screen.dart';
import '../../features/projects/presentation/screens/projects_screen.dart';
import '../../features/projects/presentation/screens/project_details_screen.dart';
import '../../features/projects/presentation/screens/create_project_screen.dart';
import '../../features/projects/presentation/widgets/project_qr_dialog.dart';
import '../../features/projects/presentation/widgets/qr_scanner_widget.dart';
import '../../features/tasks/presentation/screens/product_backlog_screen.dart';
import '../../features/tasks/presentation/screens/task_details_screen.dart';
import '../../features/sprints/presentation/screens/sprint_screen.dart';
import '../../features/sprints/presentation/screens/sprint_report_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../features/profile/presentation/screens/edit_profile_screen.dart';
import 'route_constants.dart';

/// Shared fade transition builder used by every route
CustomTransitionPage<void> _fadePage({
  required LocalKey key,
  required Widget child,
}) {
  return CustomTransitionPage<void>(
    key: key,
    child: child,
    transitionDuration: const Duration(milliseconds: 250),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(
        opacity: CurveTween(curve: Curves.easeInOut).animate(animation),
        child: child,
      );
    },
  );
}

/// GoRouter configuration with auth guard + user document verification
final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authStateProvider);
  final currentUser = ref.watch(currentUserProvider);

  return GoRouter(
    initialLocation: RouteConstants.splash,
    debugLogDiagnostics: true,
    redirect: (context, state) {
      final isLoggedIn = authState.value != null;
      final isAuthRoute = state.matchedLocation == RouteConstants.login ||
          state.matchedLocation == RouteConstants.register ||
          state.matchedLocation == RouteConstants.registerNormal ||
          state.matchedLocation == RouteConstants.registerScrum ||
          state.matchedLocation == RouteConstants.resetPassword ||
          state.matchedLocation == RouteConstants.googleUserType;
      final isSplash = state.matchedLocation == RouteConstants.splash;

      // If loading auth state, stay on splash
      if (authState.isLoading) {
        return isSplash ? null : RouteConstants.splash;
      }

      // If not logged in and not on an auth route, redirect to login
      if (!isLoggedIn && !isAuthRoute) {
        return RouteConstants.login;
      }

      if (isLoggedIn) {
        final isUserLoading = currentUser.isLoading;
        final userDoc = currentUser.valueOrNull;

        debugPrint('[Router] redirect: path=${state.matchedLocation}, '
            'isLoggedIn=$isLoggedIn, isUserLoading=$isUserLoading, '
            'hasUserDoc=${userDoc != null}, '
            'userType=${userDoc?.userType.name}, '
            'scrumRole=${userDoc?.scrumRole?.name}');

        // On splash: wait for user doc, then redirect appropriately
        if (isSplash) {
          if (isUserLoading) return null; // stay on splash while loading
          if (userDoc != null) return RouteConstants.home;
          // User is authenticated but has no Firestore doc → needs registration
          debugPrint('[Router] User authenticated but no Firestore doc → login');
          return RouteConstants.login;
        }

        // On auth route: only redirect to home if user doc exists and is valid
        if (isAuthRoute) {
          if (!isUserLoading && userDoc != null) {
            // Verify role is valid for scrum team users
            if (userDoc.userType == UserType.scrumTeam &&
                userDoc.scrumRole == null) {
              debugPrint('[Router] Scrum user with null role → stay on auth');
              return null; // stay to complete registration
            }
            return RouteConstants.home;
          }
          // Stay on auth route (loading or needs registration)
          return null;
        }

        // On protected route without user doc → redirect to login
        if (!isUserLoading && userDoc == null) {
          debugPrint('[Router] Protected route without user doc → login');
          return RouteConstants.login;
        }
      }

      return null;
    },
    routes: [
      // Splash
      GoRoute(
        path: RouteConstants.splash,
        pageBuilder: (context, state) => _fadePage(
          key: state.pageKey,
          child: const SplashScreen(),
        ),
      ),

      // Login
      GoRoute(
        path: RouteConstants.login,
        pageBuilder: (context, state) => _fadePage(
          key: state.pageKey,
          child: const LoginScreen(),
        ),
      ),

      // Registration type chooser
      GoRoute(
        path: RouteConstants.register,
        pageBuilder: (context, state) => _fadePage(
          key: state.pageKey,
          child: const ChooseRegistrationScreen(),
        ),
      ),

      // Normal user registration
      GoRoute(
        path: RouteConstants.registerNormal,
        pageBuilder: (context, state) => _fadePage(
          key: state.pageKey,
          child: const RegisterNormalScreen(),
        ),
      ),

      // Scrum user registration
      GoRoute(
        path: RouteConstants.registerScrum,
        pageBuilder: (context, state) => _fadePage(
          key: state.pageKey,
          child: const RegisterScrumScreen(),
        ),
      ),

      // Password reset
      GoRoute(
        path: RouteConstants.resetPassword,
        pageBuilder: (context, state) => _fadePage(
          key: state.pageKey,
          child: const ResetPasswordScreen(),
        ),
      ),

      // Google user type selection
      GoRoute(
        path: RouteConstants.googleUserType,
        pageBuilder: (context, state) => _fadePage(
          key: state.pageKey,
          child: const GoogleUserTypeScreen(),
        ),
      ),

      // Home = Projects list
      GoRoute(
        path: RouteConstants.home,
        pageBuilder: (context, state) => _fadePage(
          key: state.pageKey,
          child: const ProjectsScreen(),
        ),
      ),

      // Projects
      GoRoute(
        path: RouteConstants.projects,
        pageBuilder: (context, state) => _fadePage(
          key: state.pageKey,
          child: const ProjectsScreen(),
        ),
      ),

      // Create project
      GoRoute(
        path: RouteConstants.createProject,
        pageBuilder: (context, state) => _fadePage(
          key: state.pageKey,
          child: const CreateProjectScreen(),
        ),
      ),

      // Project details
      GoRoute(
        path: '/projects/:projectId',
        pageBuilder: (context, state) {
          final projectId = state.pathParameters['projectId']!;
          return _fadePage(
            key: state.pageKey,
            child: ProjectDetailsScreen(projectId: projectId),
          );
        },
        routes: [
          // Product backlog
          GoRoute(
            path: 'backlog',
            pageBuilder: (context, state) {
              final projectId = state.pathParameters['projectId']!;
              return _fadePage(
                key: state.pageKey,
                child: ProductBacklogScreen(projectId: projectId),
              );
            },
          ),

          // Task details
          GoRoute(
            path: 'tasks/:taskId',
            pageBuilder: (context, state) {
              final projectId = state.pathParameters['projectId']!;
              final taskId = state.pathParameters['taskId']!;
              return _fadePage(
                key: state.pageKey,
                child: TaskDetailsScreen(
                  projectId: projectId,
                  taskId: taskId,
                ),
              );
            },
          ),

          // Sprint
          GoRoute(
            path: 'sprint',
            pageBuilder: (context, state) {
              final projectId = state.pathParameters['projectId']!;
              return _fadePage(
                key: state.pageKey,
                child: SprintScreen(projectId: projectId),
              );
            },
          ),

          // Sprint report
          GoRoute(
            path: 'sprint/report',
            pageBuilder: (context, state) {
              final projectId = state.pathParameters['projectId']!;
              return _fadePage(
                key: state.pageKey,
                child: SprintReportScreen(projectId: projectId),
              );
            },
          ),
        ],
      ),

      // QR code display for project
      GoRoute(
        path: '/projects/qr/:projectId',
        pageBuilder: (context, state) {
          final projectId = state.pathParameters['projectId']!;
          return _fadePage(
            key: state.pageKey,
            child: ProjectQrDialog(projectId: projectId),
          );
        },
      ),

      // QR scanner
      GoRoute(
        path: RouteConstants.qrScanner,
        pageBuilder: (context, state) => _fadePage(
          key: state.pageKey,
          child: const QrScannerWidget(),
        ),
      ),

      // Profile
      GoRoute(
        path: RouteConstants.profile,
        pageBuilder: (context, state) => _fadePage(
          key: state.pageKey,
          child: const ProfileScreen(),
        ),
      ),

      // Edit profile
      GoRoute(
        path: RouteConstants.editProfile,
        pageBuilder: (context, state) => _fadePage(
          key: state.pageKey,
          child: const EditProfileScreen(),
        ),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            Text(
              'Page not found',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(state.error?.message ?? 'Unknown error'),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => context.go(RouteConstants.home),
              child: const Text('Go Home'),
            ),
          ],
        ),
      ),
    ),
  );
});
