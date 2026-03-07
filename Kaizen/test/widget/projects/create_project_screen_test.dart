import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kaizen/core/constants/app_strings.dart';
import 'package:kaizen/features/projects/presentation/providers/project_controller.dart';
import 'package:kaizen/features/projects/presentation/screens/create_project_screen.dart';

void main() {
  Widget buildScreen() {
    return ProviderScope(
      overrides: [
        projectControllerProvider
            .overrideWith(() => _FakeProjectController()),
      ],
      child: const MaterialApp(
        home: CreateProjectScreen(),
      ),
    );
  }

  group('CreateProjectScreen', () {
    testWidgets('renders title and description fields', (tester) async {
      await tester.pumpWidget(buildScreen());
      await tester.pumpAndSettle();

      expect(find.text(AppStrings.projectTitle), findsOneWidget);
      expect(find.text(AppStrings.projectDescription), findsOneWidget);
    });

    testWidgets('has Create Project in app bar', (tester) async {
      await tester.pumpWidget(buildScreen());
      await tester.pumpAndSettle();

      expect(find.text(AppStrings.createProject), findsWidgets);
    });

    testWidgets('shows team member invitation section', (tester) async {
      await tester.pumpWidget(buildScreen());
      await tester.pumpAndSettle();

      expect(find.text('Invite Team Members (optional)'), findsOneWidget);
      expect(find.text('Enter email address'), findsOneWidget);
    });

    testWidgets('validates empty title on submit', (tester) async {
      await tester.pumpWidget(buildScreen());
      await tester.pumpAndSettle();

      await tester.tap(
        find.widgetWithText(ElevatedButton, AppStrings.createProject),
      );
      await tester.pumpAndSettle();

      expect(find.text('Project title is required'), findsOneWidget);
    });

    testWidgets('validates short title', (tester) async {
      await tester.pumpWidget(buildScreen());
      await tester.pumpAndSettle();

      // Enter short title
      await tester.enterText(find.byType(TextFormField).first, 'AB');

      await tester.tap(
        find.widgetWithText(ElevatedButton, AppStrings.createProject),
      );
      await tester.pumpAndSettle();

      expect(find.text('Title must be at least 3 characters'), findsOneWidget);
    });

    testWidgets('adds invite email as chip', (tester) async {
      await tester.pumpWidget(buildScreen());
      await tester.pumpAndSettle();

      // Find the invite email TextField by its hint text
      final inviteField = find.byWidgetPredicate(
        (w) => w is TextField && w.decoration?.hintText == 'Enter email address',
      );

      await tester.enterText(inviteField, 'test@example.com');

      // Tap add button
      await tester.tap(find.byIcon(Icons.add));
      await tester.pumpAndSettle();

      expect(find.text('test@example.com'), findsOneWidget);
      expect(find.byType(Chip), findsOneWidget);
    });

    testWidgets('rejects invalid invite email', (tester) async {
      await tester.pumpWidget(buildScreen());
      await tester.pumpAndSettle();

      final inviteField = find.byWidgetPredicate(
        (w) => w is TextField && w.decoration?.hintText == 'Enter email address',
      );

      await tester.enterText(inviteField, 'bad-email');
      await tester.tap(find.byIcon(Icons.add));
      await tester.pumpAndSettle();

      // Should show error snackbar
      expect(find.text('Invalid email address'), findsOneWidget);
      expect(find.byType(Chip), findsNothing);
    });

    testWidgets('removes invite email chip', (tester) async {
      await tester.pumpWidget(buildScreen());
      await tester.pumpAndSettle();

      final inviteField = find.byWidgetPredicate(
        (w) => w is TextField && w.decoration?.hintText == 'Enter email address',
      );

      // Add an email
      await tester.enterText(inviteField, 'test@example.com');
      await tester.tap(find.byIcon(Icons.add));
      await tester.pumpAndSettle();

      expect(find.byType(Chip), findsOneWidget);

      // Remove the chip
      await tester.tap(find.byIcon(Icons.close));
      await tester.pumpAndSettle();

      expect(find.byType(Chip), findsNothing);
    });

    testWidgets('has title and description icons', (tester) async {
      await tester.pumpWidget(buildScreen());
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.title), findsOneWidget);
      expect(find.byIcon(Icons.description_outlined), findsOneWidget);
    });
  });
}

class _FakeProjectController extends ProjectController {
  @override
  Future<void> build() async {}
}
