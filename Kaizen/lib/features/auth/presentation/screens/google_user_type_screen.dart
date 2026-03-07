import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/router/route_constants.dart';
import '../providers/google_registration_provider.dart';

/// Google user-type selection screen (FR03)
///
/// Shown after a new Google sign-in when no Firestore user document exists.
/// Routes to the existing Normal or Scrum registration forms which will
/// detect Google mode via [googleRegistrationDataProvider] and pre-fill fields.
class GoogleUserTypeScreen extends ConsumerWidget {
  const GoogleUserTypeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final googleData = ref.watch(googleRegistrationDataProvider);

    // If there's no pending Google data, this screen was reached in error
    if (googleData == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) context.go(RouteConstants.login);
      });
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Complete Registration'),
        backgroundColor: Colors.transparent,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            // Clear pending data and go back to login
            ref.read(googleRegistrationDataProvider.notifier).state = null;
            context.go(RouteConstants.login);
          },
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 16),

              // Google account info
              Card(
                color: AppColors.primaryBlue.withValues(alpha: 0.05),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 24,
                        backgroundImage: googleData.photoUrl != null
                            ? NetworkImage(googleData.photoUrl!)
                            : null,
                        child: googleData.photoUrl == null
                            ? Text(
                                googleData.name.isNotEmpty
                                    ? googleData.name[0].toUpperCase()
                                    : 'G',
                                style: const TextStyle(fontSize: 20),
                              )
                            : null,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${googleData.name} ${googleData.surname}'.trim(),
                              style: AppTextStyles.bodyLarge,
                            ),
                            Text(
                              googleData.email,
                              style: AppTextStyles.bodySmall.copyWith(
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              Text(
                AppStrings.chooseAccountType,
                style: AppTextStyles.h2,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'Select the type of account to complete your registration',
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),

              // Normal User Card
              _TypeCard(
                icon: Icons.person_outlined,
                title: AppStrings.normalUser,
                description: AppStrings.normalUserDescription,
                color: AppColors.primaryBlue,
                onTap: () => context.push(RouteConstants.registerNormal),
              ),
              const SizedBox(height: 20),

              // Scrum Team User Card
              _TypeCard(
                icon: Icons.groups_outlined,
                title: AppStrings.scrumTeamUser,
                description: AppStrings.scrumTeamDescription,
                color: AppColors.roleScrumMaster,
                onTap: () => context.push(RouteConstants.registerScrum),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TypeCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final Color color;
  final VoidCallback onTap;

  const _TypeCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: color.withValues(alpha: 0.3)),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Row(
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(icon, color: color, size: 32),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppTextStyles.h4.copyWith(color: color),
                    ),
                    const SizedBox(height: 4),
                    Text(description, style: AppTextStyles.bodySmall),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_ios, color: color, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}
