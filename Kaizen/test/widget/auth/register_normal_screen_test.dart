import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kaizen/core/constants/app_strings.dart';
import 'package:kaizen/features/auth/presentation/providers/auth_controller.dart';
import 'package:kaizen/features/auth/presentation/screens/register_normal_screen.dart';

void main() {
  Widget buildScreen({List<Override> overrides = const []}) {
    return ProviderScope(
      overrides: [
        authControllerProvider.overrideWith(() => _FakeAuthController()),
        ...overrides,
      ],
      child: const MaterialApp(
        home: RegisterNormalScreen(),
      ),
    );
  }

  group('RegisterNormalScreen', () {
    testWidgets('renders all form fields', (tester) async {
      await tester.pumpWidget(buildScreen());
      await tester.pumpAndSettle();

      expect(find.text(AppStrings.name), findsOneWidget);
      expect(find.text(AppStrings.surname), findsOneWidget);
      expect(find.text(AppStrings.email), findsOneWidget);
      expect(find.text(AppStrings.password), findsOneWidget);
      expect(find.text(AppStrings.confirmPassword), findsOneWidget);
    });

    testWidgets('shows Register button', (tester) async {
      await tester.pumpWidget(buildScreen());
      await tester.pumpAndSettle();

      expect(find.text(AppStrings.register), findsWidgets);
    });

    testWidgets('has Normal User in app bar', (tester) async {
      await tester.pumpWidget(buildScreen());
      await tester.pumpAndSettle();

      expect(find.text(AppStrings.normalUser), findsOneWidget);
    });

    testWidgets('validates empty fields on submit', (tester) async {
      await tester.pumpWidget(buildScreen());
      await tester.pumpAndSettle();

      // Scroll to the Register button first (it's below the fold)
      final registerButton = find.widgetWithText(ElevatedButton, AppStrings.register);
      await tester.ensureVisible(registerButton);
      await tester.pumpAndSettle();

      await tester.tap(registerButton);
      await tester.pumpAndSettle();

      expect(find.text('Name is required'), findsOneWidget);
    });

    testWidgets('validates password mismatch', (tester) async {
      await tester.pumpWidget(buildScreen());
      await tester.pumpAndSettle();

      final fields = find.byType(TextFormField);
      // Name
      await tester.enterText(fields.at(0), 'John');
      // Surname
      await tester.enterText(fields.at(1), 'Doe');
      // Email
      await tester.enterText(fields.at(2), 'john@example.com');
      // Password
      await tester.enterText(fields.at(3), 'password123');
      // Confirm Password
      await tester.enterText(fields.at(4), 'different');

      final registerButton = find.widgetWithText(ElevatedButton, AppStrings.register);
      await tester.ensureVisible(registerButton);
      await tester.pumpAndSettle();

      await tester.tap(registerButton);
      await tester.pumpAndSettle();

      expect(find.text('Passwords do not match'), findsOneWidget);
    });

    testWidgets('has person and lock icons', (tester) async {
      await tester.pumpWidget(buildScreen());
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.person_outlined), findsWidgets);
      expect(find.byIcon(Icons.email_outlined), findsOneWidget);
      expect(find.byIcon(Icons.lock_outlined), findsWidgets);
    });

    testWidgets('toggles password visibility', (tester) async {
      await tester.pumpWidget(buildScreen());
      await tester.pumpAndSettle();

      // There should be a visibility icon
      expect(find.byIcon(Icons.visibility_outlined), findsOneWidget);

      await tester.tap(find.byIcon(Icons.visibility_outlined));
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.visibility_off_outlined), findsOneWidget);
    });
  });
}

class _FakeAuthController extends AuthController {
  @override
  Future<void> build() async {}
}
