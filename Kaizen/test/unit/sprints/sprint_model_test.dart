import 'package:flutter_test/flutter_test.dart';
import 'package:kaizen/features/sprints/data/models/sprint_model.dart';

void main() {
  group('SprintModel', () {
    test('creates with required fields', () {
      final sprint = SprintModel(
        id: 'sprint-1',
        projectId: 'proj-1',
        title: 'Sprint 1',
        startDate: DateTime(2026, 1, 1),
        endDate: DateTime(2026, 1, 14),
        createdAt: DateTime(2026, 1, 1),
        createdBy: 'user-1',
      );

      expect(sprint.id, 'sprint-1');
      expect(sprint.projectId, 'proj-1');
      expect(sprint.title, 'Sprint 1');
      expect(sprint.status, SprintStatus.planning);
      expect(sprint.taskIds, isEmpty);
      expect(sprint.completedAt, isNull);
    });

    test('serializes to JSON correctly', () {
      final sprint = SprintModel(
        id: 'sprint-1',
        projectId: 'proj-1',
        title: 'Sprint 1',
        status: SprintStatus.active,
        startDate: DateTime(2026, 1, 1),
        endDate: DateTime(2026, 1, 14),
        createdAt: DateTime(2026, 1, 1),
        createdBy: 'user-1',
      );

      final json = sprint.toJson();
      expect(json['title'], 'Sprint 1');
      expect(json['status'], 'active');
      expect(json['projectId'], 'proj-1');
    });

    test('deserializes from JSON correctly', () {
      final json = {
        'id': 'sprint-1',
        'projectId': 'proj-1',
        'title': 'Sprint 1',
        'status': 'completed',
        'taskIds': <String>['t1', 't2'],
        'startDate': '2026-01-01T00:00:00.000',
        'endDate': '2026-01-14T00:00:00.000',
        'createdAt': '2026-01-01T00:00:00.000',
        'createdBy': 'user-1',
      };

      final sprint = SprintModel.fromJson(json);
      expect(sprint.id, 'sprint-1');
      expect(sprint.status, SprintStatus.completed);
      expect(sprint.taskIds, hasLength(2));
    });

    group('durationDays', () {
      test('calculates duration correctly', () {
        final sprint = SprintModel(
          id: 's1',
          projectId: 'p1',
          title: 'Sprint',
          startDate: DateTime(2026, 1, 1),
          endDate: DateTime(2026, 1, 14),
          createdAt: DateTime(2026, 1, 1),
          createdBy: 'u1',
        );
        expect(sprint.durationDays, 13);
      });
    });

    group('remainingDays', () {
      test('returns 0 for past sprint', () {
        final sprint = SprintModel(
          id: 's1',
          projectId: 'p1',
          title: 'Sprint',
          startDate: DateTime(2020, 1, 1),
          endDate: DateTime(2020, 1, 14),
          createdAt: DateTime(2020, 1, 1),
          createdBy: 'u1',
        );
        expect(sprint.remainingDays, 0);
      });

      test('returns positive for future end date', () {
        final sprint = SprintModel(
          id: 's1',
          projectId: 'p1',
          title: 'Sprint',
          startDate: DateTime.now(),
          endDate: DateTime.now().add(const Duration(days: 10)),
          createdAt: DateTime.now(),
          createdBy: 'u1',
        );
        expect(sprint.remainingDays, greaterThanOrEqualTo(9));
      });
    });

    group('isActive', () {
      test('returns true when status is active', () {
        final sprint = SprintModel(
          id: 's1',
          projectId: 'p1',
          title: 'Sprint',
          status: SprintStatus.active,
          startDate: DateTime(2026, 1, 1),
          endDate: DateTime(2026, 1, 14),
          createdAt: DateTime(2026, 1, 1),
          createdBy: 'u1',
        );
        expect(sprint.isActive, isTrue);
      });

      test('returns false when status is planning', () {
        final sprint = SprintModel(
          id: 's1',
          projectId: 'p1',
          title: 'Sprint',
          status: SprintStatus.planning,
          startDate: DateTime(2026, 1, 1),
          endDate: DateTime(2026, 1, 14),
          createdAt: DateTime(2026, 1, 1),
          createdBy: 'u1',
        );
        expect(sprint.isActive, isFalse);
      });
    });

    group('isCompleted', () {
      test('returns true when status is completed', () {
        final sprint = SprintModel(
          id: 's1',
          projectId: 'p1',
          title: 'Sprint',
          status: SprintStatus.completed,
          startDate: DateTime(2026, 1, 1),
          endDate: DateTime(2026, 1, 14),
          createdAt: DateTime(2026, 1, 1),
          createdBy: 'u1',
        );
        expect(sprint.isCompleted, isTrue);
      });

      test('returns false when status is active', () {
        final sprint = SprintModel(
          id: 's1',
          projectId: 'p1',
          title: 'Sprint',
          status: SprintStatus.active,
          startDate: DateTime(2026, 1, 1),
          endDate: DateTime(2026, 1, 14),
          createdAt: DateTime(2026, 1, 1),
          createdBy: 'u1',
        );
        expect(sprint.isCompleted, isFalse);
      });
    });

    test('copyWith works correctly', () {
      final sprint = SprintModel(
        id: 's1',
        projectId: 'p1',
        title: 'Sprint 1',
        status: SprintStatus.planning,
        startDate: DateTime(2026, 1, 1),
        endDate: DateTime(2026, 1, 14),
        createdAt: DateTime(2026, 1, 1),
        createdBy: 'u1',
      );

      final updated = sprint.copyWith(
        title: 'Sprint 1 Updated',
        status: SprintStatus.active,
      );
      expect(updated.title, 'Sprint 1 Updated');
      expect(updated.status, SprintStatus.active);
      expect(updated.id, 's1');
    });
  });

  group('SprintStatus', () {
    test('has correct values', () {
      expect(SprintStatus.values.length, 3);
      expect(SprintStatus.values, contains(SprintStatus.planning));
      expect(SprintStatus.values, contains(SprintStatus.active));
      expect(SprintStatus.values, contains(SprintStatus.completed));
    });
  });
}
