import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kaizen/core/constants/app_strings.dart';
import 'package:kaizen/features/auth/data/models/user_model.dart';
import 'package:kaizen/features/auth/presentation/providers/auth_controller.dart';
import 'package:kaizen/features/auth/presentation/providers/auth_state_provider.dart';
import 'package:kaizen/features/projects/data/models/project_model.dart';
import 'package:kaizen/features/projects/data/models/project_member_model.dart';
import 'package:kaizen/features/projects/presentation/providers/project_controller.dart';
import 'package:kaizen/features/projects/presentation/providers/project_list_provider.dart';
import 'package:kaizen/features/projects/presentation/screens/projects_screen.dart';

void main() {
  // ── Test data ──────────────────────────────────────────────────
  final testUser = UserModel(
    id: 'test-uid',
    email: 'test@example.com',
    name: 'John',
    surname: 'Doe',
    userType: UserType.normal,
    projectIds: [],
    createdAt: DateTime(2026, 1, 1),
  );

  final testProject = ProjectModel(
    id: 'proj-1',
    title: 'Test Project',
    description: 'A test project',
    mode: ProjectMode.personal,
    creatorId: 'test-uid',
    members: [
      ProjectMemberModel(
        userId: 'test-uid',
        name: 'John',
        surname: 'Doe',
        role: null,
        joinedAt: DateTime(2026, 1, 1),
      ),
    ],
    createdAt: DateTime(2026, 1, 1),
  );

  Widget buildScreen({
    List<ProjectModel> projects = const [],
  }) {
    return ProviderScope(
      overrides: [
        authControllerProvider.overrideWith(() => _FakeAuthController()),
        projectControllerProvider
            .overrideWith(() => _FakeProjectController()),
        currentUserProvider.overrideWith((ref) async => testUser),
        projectListProvider.overrideWith((ref) {
          return Stream.value(projects);
        }),
      ],
      child: const MaterialApp(
        home: ProjectsScreen(),
      ),
    );
  }

  group('ProjectsScreen', () {
    testWidgets('shows empty state when no projects', (tester) async {
      await tester.pumpWidget(buildScreen());
      await tester.pumpAndSettle();

      expect(find.text(AppStrings.noProjects), findsOneWidget);
      expect(find.text(AppStrings.noProjectsDescription), findsOneWidget);
    });

    testWidgets('shows My Projects title', (tester) async {
      await tester.pumpWidget(buildScreen());
      await tester.pumpAndSettle();

      expect(find.text(AppStrings.myProjects), findsOneWidget);
    });

    testWidgets('shows project in list', (tester) async {
      await tester.pumpWidget(buildScreen(projects: [testProject]));
      await tester.pumpAndSettle();

      expect(find.text('Test Project'), findsOneWidget);
    });

    testWidgets('shows multiple projects', (tester) async {
      final project2 = testProject.copyWith(id: 'proj-2', title: 'Second Project');
      await tester.pumpWidget(
        buildScreen(projects: [testProject, project2]),
      );
      await tester.pumpAndSettle();

      expect(find.text('Test Project'), findsOneWidget);
      expect(find.text('Second Project'), findsOneWidget);
    });
  });
}

class _FakeAuthController extends AuthController {
  @override
  Future<void> build() async {}
}

class _FakeProjectController extends ProjectController {
  @override
  Future<void> build() async {}
}
