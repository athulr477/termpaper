import 'package:flutter_test/flutter_test.dart';
import 'package:kaizen/features/projects/data/models/project_model.dart';
import 'package:kaizen/features/projects/data/models/project_member_model.dart';

void main() {
  group('ProjectModel', () {
    test('creates with required fields', () {
      final project = ProjectModel(
        id: 'proj-1',
        title: 'Test Project',
        mode: ProjectMode.work,
        creatorId: 'user-1',
        createdAt: DateTime(2026, 1, 1),
      );

      expect(project.id, 'proj-1');
      expect(project.title, 'Test Project');
      expect(project.mode, ProjectMode.work);
      expect(project.creatorId, 'user-1');
      expect(project.description, '');
      expect(project.members, isEmpty);
      expect(project.taskIds, isEmpty);
      expect(project.photoUrl, isNull);
      expect(project.currentSprintId, isNull);
      expect(project.updatedAt, isNull);
    });

    test('serializes to JSON correctly', () {
      final project = ProjectModel(
        id: 'proj-1',
        title: 'Test Project',
        description: 'A test',
        mode: ProjectMode.personal,
        creatorId: 'user-1',
        createdAt: DateTime(2026, 1, 1),
      );

      final json = project.toJson();
      expect(json['title'], 'Test Project');
      expect(json['description'], 'A test');
      expect(json['mode'], 'personal');
      expect(json['creatorId'], 'user-1');
    });

    test('deserializes from JSON correctly', () {
      final json = {
        'id': 'proj-1',
        'title': 'Test Project',
        'description': 'A test',
        'mode': 'work',
        'creatorId': 'user-1',
        'members': <Map<String, dynamic>>[],
        'taskIds': <String>[],
        'createdAt': '2026-01-01T00:00:00.000',
      };

      final project = ProjectModel.fromJson(json);
      expect(project.id, 'proj-1');
      expect(project.mode, ProjectMode.work);
    });

    test('copyWith works correctly', () {
      final project = ProjectModel(
        id: 'proj-1',
        title: 'Original',
        mode: ProjectMode.work,
        creatorId: 'user-1',
        createdAt: DateTime(2026, 1, 1),
      );

      final updated = project.copyWith(title: 'Updated');
      expect(updated.title, 'Updated');
      expect(updated.id, 'proj-1');
      expect(updated.mode, ProjectMode.work);
    });

    test('handles members list', () {
      final member = ProjectMemberModel(
        userId: 'user-1',
        name: 'John',
        surname: 'Doe',
        role: 'scrumMaster',
        joinedAt: DateTime(2026, 1, 1),
      );

      final project = ProjectModel(
        id: 'proj-1',
        title: 'Test',
        mode: ProjectMode.work,
        creatorId: 'user-1',
        members: [member],
        createdAt: DateTime(2026, 1, 1),
      );

      expect(project.members.length, 1);
      expect(project.members.first.role, 'scrumMaster');
    });
  });

  group('ProjectMode', () {
    test('has correct values', () {
      expect(ProjectMode.values.length, 2);
      expect(ProjectMode.values, contains(ProjectMode.personal));
      expect(ProjectMode.values, contains(ProjectMode.work));
    });
  });
}
