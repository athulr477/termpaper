import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../data/models/user_model.dart';

/// Scrum role dropdown selector widget (FR01)
class RoleSelector extends StatelessWidget {
  final ScrumRole? selectedRole;
  final ValueChanged<ScrumRole> onRoleSelected;
  final bool enabled;

  const RoleSelector({
    super.key,
    required this.selectedRole,
    required this.onRoleSelected,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.selectRole,
          style: AppTextStyles.labelLarge,
        ),
        const SizedBox(height: 12),
        _RoleCard(
          role: ScrumRole.scrumMaster,
          title: AppStrings.scrumMaster,
          description: 'Lead the team, facilitate ceremonies, remove blockers',
          icon: Icons.shield_outlined,
          color: AppColors.roleScrumMaster,
          isSelected: selectedRole == ScrumRole.scrumMaster,
          enabled: enabled,
          onTap: () => onRoleSelected(ScrumRole.scrumMaster),
        ),
        const SizedBox(height: 8),
        _RoleCard(
          role: ScrumRole.productOwner,
          title: AppStrings.productOwner,
          description: 'Manage backlog, define priorities, represent stakeholders',
          icon: Icons.inventory_2_outlined,
          color: AppColors.roleProductOwner,
          isSelected: selectedRole == ScrumRole.productOwner,
          enabled: enabled,
          onTap: () => onRoleSelected(ScrumRole.productOwner),
        ),
        const SizedBox(height: 8),
        _RoleCard(
          role: ScrumRole.developer,
          title: AppStrings.developer,
          description: 'Build the product, estimate tasks, deliver increments',
          icon: Icons.code_outlined,
          color: AppColors.roleDeveloper,
          isSelected: selectedRole == ScrumRole.developer,
          enabled: enabled,
          onTap: () => onRoleSelected(ScrumRole.developer),
        ),
      ],
    );
  }
}

class _RoleCard extends StatelessWidget {
  final ScrumRole role;
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final bool isSelected;
  final bool enabled;
  final VoidCallback onTap;

  const _RoleCard({
    required this.role,
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.isSelected,
    required this.enabled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isSelected ? color : AppColors.divider,
          width: isSelected ? 2 : 1,
        ),
        color: isSelected ? color.withValues(alpha: 0.05) : Colors.transparent,
      ),
      child: InkWell(
        onTap: enabled ? onTap : null,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: isSelected
                      ? color.withValues(alpha: 0.15)
                      : AppColors.divider.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  color: isSelected ? color : AppColors.textSecondary,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppTextStyles.labelLarge.copyWith(
                        color: isSelected ? color : AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      description,
                      style: AppTextStyles.caption,
                    ),
                  ],
                ),
              ),
              if (isSelected)
                Icon(Icons.check_circle, color: color, size: 24),
            ],
          ),
        ),
      ),
    );
  }
}
