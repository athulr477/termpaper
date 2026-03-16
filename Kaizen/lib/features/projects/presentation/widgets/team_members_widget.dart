import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../data/models/project_member_model.dart';

/// Team members list widget (FR15)
class TeamMembersWidget extends StatelessWidget {
  final List<ProjectMemberModel> members;

  const TeamMembersWidget({super.key, required this.members});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.people_outline, size: 20),
                const SizedBox(width: 8),
                Text(
                  'Team (${members.length})',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ],
            ),
            const SizedBox(height: 12),
            ...members.map((member) => _MemberTile(member: member)),
          ],
        ),
      ),
    );
  }
}

class _MemberTile extends StatelessWidget {
  final ProjectMemberModel member;

  const _MemberTile({required this.member});

  Color _getRoleColor(String? role) {
    if (role == null) return AppColors.textSecondary;
    final normalized = role.toLowerCase().replaceAll(' ', '').replaceAll('_', '');

    switch (normalized) {
      case 'scrummaster':
        return AppColors.roleScrumMaster;
      case 'productowner':
        return AppColors.roleProductOwner;
      case 'developer':
        return AppColors.roleDeveloper;
      default:
        return AppColors.textSecondary;
    }
  }

  String _getRoleLabel(String? role) {
    if (role == null) return 'Member';
    final normalized = role.toLowerCase().replaceAll(' ', '').replaceAll('_', '');

    switch (normalized) {
      case 'scrummaster':
        return 'Scrum Master';
      case 'productowner':
        return 'Product Owner';
      case 'developer':
        return 'Developer';
      default:
        return 'Member';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: AppColors.primaryBlue.withValues(alpha: 0.1),
            backgroundImage: member.photoUrl != null
                ? NetworkImage(member.photoUrl!)
                : null,
            child: member.photoUrl == null
                ? Text(
                    '${member.name[0]}${member.surname[0]}'.toUpperCase(),
                    style: const TextStyle(
                      color: AppColors.primaryBlue,
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  )
                : null,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${member.name} ${member.surname}',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: _getRoleColor(member.role).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              _getRoleLabel(member.role),
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: _getRoleColor(member.role),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
