import 'package:flutter_test/flutter_test.dart';
import 'package:kaizen/features/tasks/data/models/task_model.dart';

void main() {
  group('TaskModel', () {
    test('creates with required fields', () {
      final task = TaskModel(
        id: 'task-1',
        projectId: 'proj-1',
        title: 'Test Task',
        createdBy: 'user-1',
        createdAt: DateTime(2026, 1, 1),
      );

      expect(task.id, 'task-1');
      expect(task.projectId, 'proj-1');
      expect(task.title, 'Test Task');
      expect(task.description, '');
      expect(task.priority, TaskPriority.medium);
      expect(task.status, TaskStatus.toDo);
      expect(task.storyPoints, isNull);
      expect(task.assignedToUserId, isNull);
      expect(task.inSprint, isFalse);
      expect(task.sprintId, isNull);
      expect(task.updatedAt, isNull);
    });

    test('creates with all fields', () {
      final task = TaskModel(
        id: 'task-1',
        projectId: 'proj-1',
        title: 'Full Task',
        description: 'A detailed description',
        priority: TaskPriority.high,
        storyPoints: 8,
        assignedToUserId: 'user-2',
        status: TaskStatus.inProgress,
        inSprint: true,
        sprintId: 'sprint-1',
        createdBy: 'user-1',
        createdAt: DateTime(2026, 1, 1),
        updatedAt: DateTime(2026, 1, 5),
      );

      expect(task.description, 'A detailed description');
      expect(task.priority, TaskPriority.high);
      expect(task.storyPoints, 8);
      expect(task.assignedToUserId, 'user-2');
      expect(task.status, TaskStatus.inProgress);
      expect(task.inSprint, isTrue);
      expect(task.sprintId, 'sprint-1');
      expect(task.updatedAt, isNotNull);
    });

    test('serializes to JSON correctly', () {
      final task = TaskModel(
        id: 'task-1',
        projectId: 'proj-1',
        title: 'Test Task',
        priority: TaskPriority.high,
        status: TaskStatus.done,
        storyPoints: 5,
        createdBy: 'user-1',
        createdAt: DateTime(2026, 1, 1),
      );

      final json = task.toJson();
      expect(json['title'], 'Test Task');
      expect(json['priority'], 'high');
      expect(json['status'], 'done');
      expect(json['storyPoints'], 5);
    });

    test('deserializes from JSON correctly', () {
      final json = {
        'id': 'task-1',
        'projectId': 'proj-1',
        'title': 'Test Task',
        'description': 'Desc',
        'priority': 'low',
        'status': 'in_progress',
        'storyPoints': 3,
        'assignedToUserId': 'user-2',
        'inSprint': true,
        'sprintId': 'sprint-1',
        'createdBy': 'user-1',
        'createdAt': '2026-01-01T00:00:00.000',
      };

      final task = TaskModel.fromJson(json);
      expect(task.id, 'task-1');
      expect(task.priority, TaskPriority.low);
      expect(task.status, TaskStatus.inProgress);
      expect(task.storyPoints, 3);
      expect(task.inSprint, isTrue);
    });

    test('copyWith works correctly', () {
      final task = TaskModel(
        id: 'task-1',
        projectId: 'proj-1',
        title: 'Original',
        createdBy: 'user-1',
        createdAt: DateTime(2026, 1, 1),
      );

      final updated = task.copyWith(
        title: 'Updated',
        status: TaskStatus.done,
        storyPoints: 5,
      );
      expect(updated.title, 'Updated');
      expect(updated.status, TaskStatus.done);
      expect(updated.storyPoints, 5);
      expect(updated.id, 'task-1');
      expect(updated.projectId, 'proj-1');
    });
  });

  group('TaskPriority', () {
    test('has correct values', () {
      expect(TaskPriority.values.length, 3);
      expect(TaskPriority.values, contains(TaskPriority.high));
      expect(TaskPriority.values, contains(TaskPriority.medium));
      expect(TaskPriority.values, contains(TaskPriority.low));
    });
  });

  group('TaskStatus', () {
    test('has correct values', () {
      expect(TaskStatus.values.length, 3);
      expect(TaskStatus.values, contains(TaskStatus.toDo));
      expect(TaskStatus.values, contains(TaskStatus.inProgress));
      expect(TaskStatus.values, contains(TaskStatus.done));
    });
  });
}
