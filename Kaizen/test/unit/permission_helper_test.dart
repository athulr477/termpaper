import 'package:flutter_test/flutter_test.dart';
import 'package:kaizen/core/utils/permission_helper.dart';
import 'package:kaizen/features/auth/data/models/user_model.dart';
import 'package:kaizen/features/projects/data/models/project_model.dart';
import 'package:kaizen/features/projects/data/models/project_member_model.dart';

void main() {
  // ── Helpers ────────────────────────────────────────────────────
  ProjectMemberModel makeMember(String userId, {String? role}) =>
      ProjectMemberModel(
        userId: userId,
        name: 'Test',
        surname: 'User',
        role: role,
        joinedAt: DateTime(2026, 1, 1),
      );

  ProjectModel makeProject({
    ProjectMode mode = ProjectMode.work,
    String creatorId = 'creator',
    List<ProjectMemberModel>? members,
  }) =>
      ProjectModel(
        id: 'proj-1',
        title: 'Test Project',
        mode: mode,
        creatorId: creatorId,
        members: members ?? [],
        createdAt: DateTime(2026, 1, 1),
      );

  UserModel makeUser({
    UserType userType = UserType.normal,
    ScrumRole? scrumRole,
  }) =>
      UserModel(
        id: 'user-1',
        email: 'test@example.com',
        name: 'Test',
        surname: 'User',
        userType: userType,
        scrumRole: scrumRole,
        createdAt: DateTime(2026, 1, 1),
      );

  // ── getUserRole ────────────────────────────────────────────────
  group('getUserRole', () {
    test('returns role when user is a member', () {
      final project = makeProject(members: [
        makeMember('user-1', role: 'scrumMaster'),
      ]);
      expect(PermissionHelper.getUserRole(project, 'user-1'), 'scrumMaster');
    });

    test('returns null when user is not a member', () {
      final project = makeProject(members: [
        makeMember('other-user', role: 'developer'),
      ]);
      expect(PermissionHelper.getUserRole(project, 'user-1'), isNull);
    });
  });

  // ── isPersonalProject ──────────────────────────────────────────
  group('isPersonalProject', () {
    test('returns true for personal mode', () {
      expect(
        PermissionHelper.isPersonalProject(
            makeProject(mode: ProjectMode.personal)),
        isTrue,
      );
    });

    test('returns false for work mode', () {
      expect(
        PermissionHelper.isPersonalProject(makeProject(mode: ProjectMode.work)),
        isFalse,
      );
    });
  });

  // ── canCreateProject ───────────────────────────────────────────
  group('canCreateProject', () {
    test('normal user can create project', () {
      expect(PermissionHelper.canCreateProject(makeUser()), isTrue);
    });

    test('scrum master can create project', () {
      expect(
        PermissionHelper.canCreateProject(
          makeUser(userType: UserType.scrumTeam, scrumRole: ScrumRole.scrumMaster),
        ),
        isTrue,
      );
    });

    test('product owner cannot create project', () {
      expect(
        PermissionHelper.canCreateProject(
          makeUser(
              userType: UserType.scrumTeam, scrumRole: ScrumRole.productOwner),
        ),
        isFalse,
      );
    });

    test('developer cannot create project', () {
      expect(
        PermissionHelper.canCreateProject(
          makeUser(userType: UserType.scrumTeam, scrumRole: ScrumRole.developer),
        ),
        isFalse,
      );
    });
  });

  // ── canDeleteProject ───────────────────────────────────────────
  group('canDeleteProject', () {
    test('creator can delete personal project', () {
      final project =
          makeProject(mode: ProjectMode.personal, creatorId: 'creator');
      expect(PermissionHelper.canDeleteProject(project, 'creator'), isTrue);
    });

    test('sole member can delete personal project', () {
      final project = makeProject(
        mode: ProjectMode.personal,
        creatorId: 'other',
        members: [makeMember('user-1')],
      );
      expect(PermissionHelper.canDeleteProject(project, 'user-1'), isTrue);
    });

    test('scrum master can delete work project', () {
      final project = makeProject(
        mode: ProjectMode.work,
        members: [makeMember('user-1', role: 'scrumMaster')],
      );
      expect(PermissionHelper.canDeleteProject(project, 'user-1'), isTrue);
    });

    test('developer cannot delete work project', () {
      final project = makeProject(
        mode: ProjectMode.work,
        creatorId: 'other',
        members: [makeMember('user-1', role: 'developer')],
      );
      expect(PermissionHelper.canDeleteProject(project, 'user-1'), isFalse);
    });

    test('creator can delete work project', () {
      final project = makeProject(
        mode: ProjectMode.work,
        creatorId: 'user-1',
        members: [makeMember('user-1', role: 'developer')],
      );
      expect(PermissionHelper.canDeleteProject(project, 'user-1'), isTrue);
    });
  });

  // ── canEditProject ─────────────────────────────────────────────
  group('canEditProject', () {
    test('any member can edit personal project', () {
      final project = makeProject(mode: ProjectMode.personal);
      expect(PermissionHelper.canEditProject(project, 'anyone'), isTrue);
    });

    test('scrum master can edit work project', () {
      final project = makeProject(
        members: [makeMember('user-1', role: 'scrumMaster')],
      );
      expect(PermissionHelper.canEditProject(project, 'user-1'), isTrue);
    });

    test('developer cannot edit work project', () {
      final project = makeProject(
        members: [makeMember('user-1', role: 'developer')],
      );
      expect(PermissionHelper.canEditProject(project, 'user-1'), isFalse);
    });

    test('product owner cannot edit work project', () {
      final project = makeProject(
        members: [makeMember('user-1', role: 'productOwner')],
      );
      expect(PermissionHelper.canEditProject(project, 'user-1'), isFalse);
    });
  });

  // ── canManageSprint ────────────────────────────────────────────
  group('canManageSprint', () {
    test('any member can manage sprint in personal project', () {
      final project = makeProject(mode: ProjectMode.personal);
      expect(PermissionHelper.canManageSprint(project, 'anyone'), isTrue);
    });

    test('scrum master can manage sprint in work project', () {
      final project = makeProject(
        members: [makeMember('user-1', role: 'scrumMaster')],
      );
      expect(PermissionHelper.canManageSprint(project, 'user-1'), isTrue);
    });

    test('developer cannot manage sprint in work project', () {
      final project = makeProject(
        members: [makeMember('user-1', role: 'developer')],
      );
      expect(PermissionHelper.canManageSprint(project, 'user-1'), isFalse);
    });

    test('product owner cannot manage sprint in work project', () {
      final project = makeProject(
        members: [makeMember('user-1', role: 'productOwner')],
      );
      expect(PermissionHelper.canManageSprint(project, 'user-1'), isFalse);
    });
  });

  // ── canManageTask ──────────────────────────────────────────────
  group('canManageTask', () {
    test('any member can manage task in personal project', () {
      final project = makeProject(mode: ProjectMode.personal);
      expect(PermissionHelper.canManageTask(project, 'anyone'), isTrue);
    });

    test('product owner can manage task in work project', () {
      final project = makeProject(
        members: [makeMember('user-1', role: 'productOwner')],
      );
      expect(PermissionHelper.canManageTask(project, 'user-1'), isTrue);
    });

    test('scrum master cannot manage task in work project', () {
      final project = makeProject(
        members: [makeMember('user-1', role: 'scrumMaster')],
      );
      expect(PermissionHelper.canManageTask(project, 'user-1'), isFalse);
    });

    test('developer cannot manage task in work project', () {
      final project = makeProject(
        members: [makeMember('user-1', role: 'developer')],
      );
      expect(PermissionHelper.canManageTask(project, 'user-1'), isFalse);
    });
  });

  // ── canChangeTaskStatus ────────────────────────────────────────
  group('canChangeTaskStatus', () {
    test('any member can change status in personal project', () {
      final project = makeProject(mode: ProjectMode.personal);
      expect(
          PermissionHelper.canChangeTaskStatus(project, 'anyone'), isTrue);
    });

    test('product owner can change status in work project', () {
      final project = makeProject(
        members: [makeMember('user-1', role: 'productOwner')],
      );
      expect(
          PermissionHelper.canChangeTaskStatus(project, 'user-1'), isTrue);
    });

    test('developer can change status in work project', () {
      final project = makeProject(
        members: [makeMember('user-1', role: 'developer')],
      );
      expect(
          PermissionHelper.canChangeTaskStatus(project, 'user-1'), isTrue);
    });

    test('scrum master cannot change task status in work project', () {
      final project = makeProject(
        members: [makeMember('user-1', role: 'scrumMaster')],
      );
      expect(
          PermissionHelper.canChangeTaskStatus(project, 'user-1'), isFalse);
    });
  });

  // ── canComment ─────────────────────────────────────────────────
  group('canComment', () {
    test('any member can comment in personal project', () {
      final project = makeProject(mode: ProjectMode.personal);
      expect(PermissionHelper.canComment(project, 'anyone'), isTrue);
    });

    test('product owner can comment in work project', () {
      final project = makeProject(
        members: [makeMember('user-1', role: 'productOwner')],
      );
      expect(PermissionHelper.canComment(project, 'user-1'), isTrue);
    });

    test('developer can comment in work project', () {
      final project = makeProject(
        members: [makeMember('user-1', role: 'developer')],
      );
      expect(PermissionHelper.canComment(project, 'user-1'), isTrue);
    });

    test('scrum master can comment in work project', () {
      final project = makeProject(
        members: [makeMember('user-1', role: 'scrumMaster')],
      );
      expect(PermissionHelper.canComment(project, 'user-1'), isTrue);
    });
  });
}
