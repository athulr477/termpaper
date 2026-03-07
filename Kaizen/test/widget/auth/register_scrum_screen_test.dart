import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kaizen/core/constants/app_strings.dart';
import 'package:kaizen/features/auth/presentation/providers/auth_controller.dart';
import 'package:kaizen/features/auth/presentation/screens/register_scrum_screen.dart';

void main() {
  Widget buildScreen() {
    return ProviderScope(
      overrides: [
        authControllerProvider.overrideWith(() => _FakeAuthController()),
      ],
      child: const MaterialApp(
        home: RegisterScrumScreen(),
      ),
    );
  }

  group('RegisterScrumScreen', () {
    testWidgets('renders all form fields', (tester) async {
      await tester.pumpWidget(buildScreen());
      await tester.pumpAndSettle();

      expect(find.text(AppStrings.name), findsOneWidget);
      expect(find.text(AppStrings.surname), findsOneWidget);
      expect(find.text(AppStrings.email), findsOneWidget);
      expect(find.text(AppStrings.password), findsOneWidget);
      expect(find.text(AppStrings.confirmPassword), findsOneWidget);
    });

    testWidgets('shows Scrum Team User in app bar', (tester) async {
      await tester.pumpWidget(buildScreen());
      await tester.pumpAndSettle();

      expect(find.text(AppStrings.scrumTeamUser), findsOneWidget);
    });

    testWidgets('shows role selector', (tester) async {
      await tester.pumpWidget(buildScreen());
      await tester.pumpAndSettle();

      // Role selector should show all three roles
      expect(find.text(AppStrings.scrumMaster), findsOneWidget);
      expect(find.text(AppStrings.productOwner), findsOneWidget);
      expect(find.text(AppStrings.developer), findsOneWidget);
    });

    testWidgets('shows Register button', (tester) async {
      await tester.pumpWidget(buildScreen());
      await tester.pumpAndSettle();

      expect(find.text(AppStrings.register), findsWidgets);
    });

    testWidgets('validates empty fields on submit', (tester) async {
      await tester.pumpWidget(buildScreen());
      await tester.pumpAndSettle();

      final registerButton = find.widgetWithText(ElevatedButton, AppStrings.register);
      await tester.ensureVisible(registerButton);
      await tester.pumpAndSettle();

      await tester.tap(registerButton);
      await tester.pumpAndSettle();

      // Role check comes first — snackbar appears before form validation
      expect(find.text('Please select a Scrum role'), findsOneWidget);
    });

    testWidgets('has groups icon in header', (tester) async {
      await tester.pumpWidget(buildScreen());
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.groups_outlined), findsOneWidget);
    });

    testWidgets('shows subtitle text', (tester) async {
      await tester.pumpWidget(buildScreen());
      await tester.pumpAndSettle();

      expect(
        find.text('Join a Scrum team with a specific role'),
        findsOneWidget,
      );
    });
  });
}

class _FakeAuthController extends AuthController {
  @override
  Future<void> build() async {}
}
