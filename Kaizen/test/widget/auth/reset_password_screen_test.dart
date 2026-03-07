import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kaizen/core/constants/app_strings.dart';
import 'package:kaizen/features/auth/presentation/providers/auth_controller.dart';
import 'package:kaizen/features/auth/presentation/screens/reset_password_screen.dart';

void main() {
  Widget buildScreen() {
    return ProviderScope(
      overrides: [
        authControllerProvider.overrideWith(() => _FakeAuthController()),
      ],
      child: const MaterialApp(
        home: ResetPasswordScreen(),
      ),
    );
  }

  group('ResetPasswordScreen', () {
    testWidgets('renders title and description', (tester) async {
      await tester.pumpWidget(buildScreen());
      await tester.pumpAndSettle();

      expect(find.text(AppStrings.resetPasswordTitle), findsWidgets);
      expect(find.text(AppStrings.resetPasswordDescription), findsOneWidget);
    });

    testWidgets('shows email field', (tester) async {
      await tester.pumpWidget(buildScreen());
      await tester.pumpAndSettle();

      expect(find.text(AppStrings.email), findsOneWidget);
      expect(find.byIcon(Icons.email_outlined), findsOneWidget);
    });

    testWidgets('shows send reset email button', (tester) async {
      await tester.pumpWidget(buildScreen());
      await tester.pumpAndSettle();

      expect(find.text(AppStrings.sendResetEmail), findsOneWidget);
    });

    testWidgets('validates empty email', (tester) async {
      await tester.pumpWidget(buildScreen());
      await tester.pumpAndSettle();

      await tester.tap(
        find.widgetWithText(ElevatedButton, AppStrings.sendResetEmail),
      );
      await tester.pumpAndSettle();

      expect(find.text('Email is required'), findsOneWidget);
    });

    testWidgets('validates invalid email format', (tester) async {
      await tester.pumpWidget(buildScreen());
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextFormField), 'bad-email');
      await tester.tap(
        find.widgetWithText(ElevatedButton, AppStrings.sendResetEmail),
      );
      await tester.pumpAndSettle();

      expect(find.text('Please enter a valid email address'), findsOneWidget);
    });

    testWidgets('has lock reset icon', (tester) async {
      await tester.pumpWidget(buildScreen());
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.lock_reset), findsOneWidget);
    });
  });
}

class _FakeAuthController extends AuthController {
  @override
  Future<void> build() async {}
}
