import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kaizen/core/constants/app_strings.dart';
import 'package:kaizen/features/auth/presentation/screens/choose_registration_screen.dart';

void main() {
  Widget buildScreen() {
    return const MaterialApp(
      home: ChooseRegistrationScreen(),
    );
  }

  group('ChooseRegistrationScreen', () {
    testWidgets('renders title and subtitle', (tester) async {
      await tester.pumpWidget(buildScreen());

      expect(find.text(AppStrings.chooseAccountType), findsOneWidget);
      expect(
        find.text('Select the type of account that best fits your needs'),
        findsOneWidget,
      );
    });

    testWidgets('shows Normal User card', (tester) async {
      await tester.pumpWidget(buildScreen());

      expect(find.text(AppStrings.normalUser), findsOneWidget);
      expect(find.text(AppStrings.normalUserDescription), findsOneWidget);
      expect(find.byIcon(Icons.person_outlined), findsOneWidget);
    });

    testWidgets('shows Scrum Team User card', (tester) async {
      await tester.pumpWidget(buildScreen());

      expect(find.text(AppStrings.scrumTeamUser), findsOneWidget);
      expect(find.text(AppStrings.scrumTeamDescription), findsOneWidget);
      expect(find.byIcon(Icons.groups_outlined), findsOneWidget);
    });

    testWidgets('shows "Already have an account?" link', (tester) async {
      await tester.pumpWidget(buildScreen());

      expect(find.text(AppStrings.alreadyHaveAccount), findsOneWidget);
      expect(find.text(AppStrings.signIn), findsOneWidget);
    });

    testWidgets('has Register in app bar', (tester) async {
      await tester.pumpWidget(buildScreen());

      expect(find.text(AppStrings.register), findsOneWidget);
    });

    testWidgets('has forward arrow icons on cards', (tester) async {
      await tester.pumpWidget(buildScreen());

      expect(find.byIcon(Icons.arrow_forward_ios), findsNWidgets(2));
    });
  });
}
