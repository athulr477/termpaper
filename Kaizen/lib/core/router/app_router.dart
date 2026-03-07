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
        builder: (context, state) => const SplashScreen(),
      ),

      // Login
      GoRoute(
        path: RouteConstants.login,
        builder: (context, state) => const LoginScreen(),
      ),

      // Registration type chooser
      GoRoute(
        path: RouteConstants.register,
        builder: (context, state) => const ChooseRegistrationScreen(),
      ),

      // Normal user registration
      GoRoute(
        path: RouteConstants.registerNormal,
        builder: (context, state) => const RegisterNormalScreen(),
      ),

      // Scrum user registration
      GoRoute(
        path: RouteConstants.registerScrum,
        builder: (context, state) => const RegisterScrumScreen(),
      ),

      // Password reset
      GoRoute(
        path: RouteConstants.resetPassword,
        builder: (context, state) => const ResetPasswordScreen(),
      ),

      // Google user type selection
      GoRoute(
        path: RouteConstants.googleUserType,
        builder: (context, state) => const GoogleUserTypeScreen(),
      ),

      // Home = Projects list
      GoRoute(
        path: RouteConstants.home,
        builder: (context, state) => const ProjectsScreen(),
      ),

      // Projects
      GoRoute(
        path: RouteConstants.projects,
        builder: (context, state) => const ProjectsScreen(),
      ),

      // Create project
      GoRoute(
        path: RouteConstants.createProject,
        builder: (context, state) => const CreateProjectScreen(),
      ),

      // Project details
      GoRoute(
        path: '/projects/:projectId',
        builder: (context, state) {
          final projectId = state.pathParameters['projectId']!;
          return ProjectDetailsScreen(projectId: projectId);
        },
        routes: [
          // Product backlog
          GoRoute(
            path: 'backlog',
            builder: (context, state) {
              final projectId = state.pathParameters['projectId']!;
              return ProductBacklogScreen(projectId: projectId);
            },
          ),

          // Task details
          GoRoute(
            path: 'tasks/:taskId',
            builder: (context, state) {
              final projectId = state.pathParameters['projectId']!;
              final taskId = state.pathParameters['taskId']!;
              return TaskDetailsScreen(
                projectId: projectId,
                taskId: taskId,
              );
            },
          ),

          // Sprint
          GoRoute(
            path: 'sprint',
            builder: (context, state) {
              final projectId = state.pathParameters['projectId']!;
              return SprintScreen(projectId: projectId);
            },
          ),

          // Sprint report
          GoRoute(
            path: 'sprint/report',
            builder: (context, state) {
              final projectId = state.pathParameters['projectId']!;
              return SprintReportScreen(projectId: projectId);
            },
          ),
        ],
      ),

      // QR code display for project
      GoRoute(
        path: '/projects/qr/:projectId',
        builder: (context, state) {
          final projectId = state.pathParameters['projectId']!;
          return ProjectQrDialog(
            projectId: projectId,
          );
        },
      ),

      // QR scanner
      GoRoute(
        path: RouteConstants.qrScanner,
        builder: (context, state) => const QrScannerWidget(),
      ),

      // Profile
      GoRoute(
        path: RouteConstants.profile,
        builder: (context, state) => const ProfileScreen(),
      ),

      // Edit profile
      GoRoute(
        path: RouteConstants.editProfile,
        builder: (context, state) => const EditProfileScreen(),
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
