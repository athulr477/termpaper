import 'package:flutter_test/flutter_test.dart';
import 'package:kaizen/features/projects/data/models/project_member_model.dart';

void main() {
  group('ProjectMemberModel', () {
    test('creates with required fields', () {
      final member = ProjectMemberModel(
        userId: 'user-1',
        name: 'John',
        surname: 'Doe',
        joinedAt: DateTime(2026, 1, 1),
      );

      expect(member.userId, 'user-1');
      expect(member.name, 'John');
      expect(member.surname, 'Doe');
      expect(member.photoUrl, isNull);
      expect(member.role, isNull);
    });

    test('creates with optional fields', () {
      final member = ProjectMemberModel(
        userId: 'user-1',
        name: 'John',
        surname: 'Doe',
        photoUrl: 'https://example.com/photo.jpg',
        role: 'scrumMaster',
        joinedAt: DateTime(2026, 1, 1),
      );

      expect(member.photoUrl, 'https://example.com/photo.jpg');
      expect(member.role, 'scrumMaster');
    });

    test('serializes to JSON correctly', () {
      final member = ProjectMemberModel(
        userId: 'user-1',
        name: 'John',
        surname: 'Doe',
        role: 'developer',
        joinedAt: DateTime(2026, 1, 1),
      );

      final json = member.toJson();
      expect(json['userId'], 'user-1');
      expect(json['name'], 'John');
      expect(json['surname'], 'Doe');
      expect(json['role'], 'developer');
    });

    test('deserializes from JSON correctly', () {
      final json = {
        'userId': 'user-1',
        'name': 'Jane',
        'surname': 'Smith',
        'role': 'productOwner',
        'joinedAt': '2026-01-01T00:00:00.000',
      };

      final member = ProjectMemberModel.fromJson(json);
      expect(member.userId, 'user-1');
      expect(member.name, 'Jane');
      expect(member.role, 'productOwner');
    });

    test('copyWith works correctly', () {
      final member = ProjectMemberModel(
        userId: 'user-1',
        name: 'John',
        surname: 'Doe',
        role: 'developer',
        joinedAt: DateTime(2026, 1, 1),
      );

      final updated = member.copyWith(role: 'scrumMaster');
      expect(updated.role, 'scrumMaster');
      expect(updated.name, 'John');
    });
  });
}
