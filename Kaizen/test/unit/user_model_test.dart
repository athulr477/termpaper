import 'package:flutter_test/flutter_test.dart';
import 'package:kaizen/features/auth/data/models/user_model.dart';

void main() {
  group('UserModel', () {
    test('creates a normal user model', () {
      final user = UserModel(
        id: 'test-id',
        email: 'test@example.com',
        name: 'John',
        surname: 'Doe',
        userType: UserType.normal,
        projectIds: [],
        createdAt: DateTime(2026, 1, 1),
      );

      expect(user.id, 'test-id');
      expect(user.email, 'test@example.com');
      expect(user.name, 'John');
      expect(user.surname, 'Doe');
      expect(user.userType, UserType.normal);
      expect(user.scrumRole, isNull);
      expect(user.projectIds, isEmpty);
    });

    test('creates a scrum team user model', () {
      final user = UserModel(
        id: 'test-id',
        email: 'scrum@example.com',
        name: 'Jane',
        surname: 'Smith',
        userType: UserType.scrumTeam,
        scrumRole: ScrumRole.scrumMaster,
        projectIds: ['proj-1'],
        createdAt: DateTime(2026, 1, 1),
      );

      expect(user.userType, UserType.scrumTeam);
      expect(user.scrumRole, ScrumRole.scrumMaster);
      expect(user.projectIds, hasLength(1));
    });

    test('serializes to JSON correctly', () {
      final user = UserModel(
        id: 'test-id',
        email: 'test@example.com',
        name: 'John',
        surname: 'Doe',
        userType: UserType.normal,
        projectIds: [],
        createdAt: DateTime(2026, 1, 1),
      );

      final json = user.toJson();
      expect(json['email'], 'test@example.com');
      expect(json['name'], 'John');
      expect(json['surname'], 'Doe');
      expect(json['userType'], 'normal');
    });

    test('deserializes from JSON correctly', () {
      final json = {
        'id': 'test-id',
        'email': 'test@example.com',
        'name': 'John',
        'surname': 'Doe',
        'userType': 'normal',
        'projectIds': <String>[],
        'createdAt': '2026-01-01T00:00:00.000',
      };

      final user = UserModel.fromJson(json);
      expect(user.id, 'test-id');
      expect(user.email, 'test@example.com');
      expect(user.userType, UserType.normal);
    });

    test('scrum role serializes correctly', () {
      final user = UserModel(
        id: 'test-id',
        email: 'test@example.com',
        name: 'Jane',
        surname: 'Smith',
        userType: UserType.scrumTeam,
        scrumRole: ScrumRole.productOwner,
        projectIds: [],
        createdAt: DateTime(2026, 1, 1),
      );

      final json = user.toJson();
      expect(json['userType'], 'scrum_team');
      expect(json['scrumRole'], 'product_owner');
    });

    test('default projectIds is empty list', () {
      final user = UserModel(
        id: 'test-id',
        email: 'test@example.com',
        name: 'John',
        surname: 'Doe',
        userType: UserType.normal,
        createdAt: DateTime(2026, 1, 1),
      );

      expect(user.projectIds, isEmpty);
    });

    test('lastLoginAt is nullable', () {
      final user = UserModel(
        id: 'test-id',
        email: 'test@example.com',
        name: 'John',
        surname: 'Doe',
        userType: UserType.normal,
        createdAt: DateTime(2026, 1, 1),
      );

      expect(user.lastLoginAt, isNull);
    });

    test('copyWith works correctly', () {
      final user = UserModel(
        id: 'test-id',
        email: 'test@example.com',
        name: 'John',
        surname: 'Doe',
        userType: UserType.normal,
        createdAt: DateTime(2026, 1, 1),
      );

      final updated = user.copyWith(name: 'Jane', surname: 'Smith');
      expect(updated.name, 'Jane');
      expect(updated.surname, 'Smith');
      expect(updated.email, 'test@example.com'); // unchanged
    });
  });

  group('UserType', () {
    test('has correct values', () {
      expect(UserType.values.length, 2);
      expect(UserType.values, contains(UserType.normal));
      expect(UserType.values, contains(UserType.scrumTeam));
    });
  });

  group('ScrumRole', () {
    test('has correct values', () {
      expect(ScrumRole.values.length, 3);
      expect(ScrumRole.values, contains(ScrumRole.scrumMaster));
      expect(ScrumRole.values, contains(ScrumRole.productOwner));
      expect(ScrumRole.values, contains(ScrumRole.developer));
    });
  });
}
