import 'package:flutter_test/flutter_test.dart';
import 'package:kaizen/core/utils/permission_helper.dart';
import 'package:kaizen/features/auth/data/models/user_model.dart';
import 'package:kaizen/features/projects/data/models/project_model.dart';
import 'package:kaizen/features/projects/data/models/project_member_model.dart';

void main() {
  test('casing variations for Product Owner', () {
    final variations = ['Product Owner', 'product owner', 'productOwner', 'product_owner'];
    for (final v in variations) {
      final p = ProjectModel(
        id: '1', title: 'test', mode: ProjectMode.work, creatorId: '2',
        createdAt: DateTime.now(),
        members: [
          ProjectMemberModel(userId: '1', name: 'a', surname: 'b', role: v, joinedAt: DateTime.now())
        ]
      );
      expect(PermissionHelper.canManageTask(p, '1'), isTrue, reason: 'Failed for $v');
    }
  });
}
