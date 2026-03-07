import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kaizen/core/constants/app_strings.dart';
import 'package:kaizen/features/tasks/presentation/providers/task_controller.dart';
import 'package:kaizen/features/tasks/presentation/widgets/create_task_dialog.dart';

void main() {
  Widget buildDialog() {
    return ProviderScope(
      overrides: [
        taskControllerProvider.overrideWith(() => _FakeTaskController()),
      ],
      child: MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => ElevatedButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (_) => ProviderScope(
                    overrides: [
                      taskControllerProvider
                          .overrideWith(() => _FakeTaskController()),
                    ],
                    child: const CreateTaskDialog(projectId: 'proj-1'),
                  ),
                );
              },
              child: const Text('Open'),
            ),
          ),
        ),
      ),
    );
  }

  group('CreateTaskDialog', () {
    testWidgets('renders dialog with all fields', (tester) async {
      await tester.pumpWidget(buildDialog());
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      expect(find.text(AppStrings.createTask), findsNWidgets(2)); // title + button
      expect(find.text(AppStrings.taskTitle), findsOneWidget);
      expect(find.text('Description'), findsOneWidget);
      expect(find.text('Priority'), findsOneWidget);
      expect(find.text('Story Points'), findsOneWidget);
    });

    testWidgets('shows AI auto-estimate button', (tester) async {
      await tester.pumpWidget(buildDialog());
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      // The AI estimate button exists (FilledButton.tonalIcon)
      expect(find.byIcon(Icons.auto_awesome), findsOneWidget);
    });

    testWidgets('has cancel and create buttons', (tester) async {
      await tester.pumpWidget(buildDialog());
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      expect(find.text(AppStrings.cancel), findsOneWidget);
      expect(find.widgetWithText(ElevatedButton, AppStrings.createTask), findsOneWidget);
    });

    testWidgets('priority dropdown has all options', (tester) async {
      await tester.pumpWidget(buildDialog());
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      // Tap priority dropdown
      await tester.tap(find.text(AppStrings.medium));
      await tester.pumpAndSettle();

      expect(find.text(AppStrings.high), findsOneWidget);
      expect(find.text(AppStrings.low), findsOneWidget);
    });
  });
}

class _FakeTaskController extends TaskController {
  @override
  Future<void> build() async {}
}
