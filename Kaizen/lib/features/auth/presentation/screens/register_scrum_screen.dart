import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/extensions/context_extension.dart';
import '../../../../core/utils/error_handler.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../data/models/user_model.dart';
import '../providers/auth_controller.dart';
import '../providers/google_registration_provider.dart';
import '../widgets/role_selector.dart';

/// Scrum user registration screen (FR01)
///
/// Fields: Name, Surname, Email, Password, Role
/// Role selector: Scrum Master, Product Owner, Developer
/// Creates: UserModel with userType: scrumTeam
class RegisterScrumScreen extends ConsumerStatefulWidget {
  const RegisterScrumScreen({super.key});

  @override
  ConsumerState<RegisterScrumScreen> createState() =>
      _RegisterScrumScreenState();
}

class _RegisterScrumScreenState extends ConsumerState<RegisterScrumScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _surnameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _scrollController = ScrollController();
  bool _isPasswordVisible = false;
  ScrumRole? _selectedRole;
  bool _prefilled = false;

  /// True when this screen is reached via the Google registration flow.
  bool get _isGoogleMode =>
      ref.read(googleRegistrationDataProvider) != null;

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authControllerProvider);
    final googleData = ref.watch(googleRegistrationDataProvider);

    // Pre-fill from Google data once
    if (googleData != null && !_prefilled) {
      _emailController.text = googleData.email;
      _nameController.text = googleData.name;
      _surnameController.text = googleData.surname;
      _prefilled = true;
    }

    ref.listen<AsyncValue<void>>(
      authControllerProvider,
      (_, state) {
        state.whenOrNull(
          error: (error, _) {
            context.showErrorSnackBar(ErrorHandler.getErrorMessage(error));
          },
        );
      },
    );

    // Navigation is handled explicitly in _handleRegister after doc creation.
    // No auth state listener — prevents race condition where auth fires
    // before the Firestore user document is created.

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.scrumTeamUser),
        backgroundColor: Colors.transparent,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
      ),
      body: SafeArea(
        child: Scrollbar(
          controller: _scrollController,
          thumbVisibility: true,
          child: SingleChildScrollView(
            controller: _scrollController,
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 40),
            child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Header icon
                Container(
                  width: 60,
                  height: 60,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.roleScrumMaster.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(
                    Icons.groups_outlined,
                    size: 32,
                    color: AppColors.roleScrumMaster,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Join a Scrum team with a specific role',
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),

                // Name
                CustomTextField(
                  controller: _nameController,
                  label: AppStrings.name,
                  hint: AppStrings.enterName,
                  prefixIcon: Icons.person_outlined,
                  validator: Validators.name,
                  enabled: !authState.isLoading,
                  textInputAction: TextInputAction.next,
                ),
                const SizedBox(height: 16),

                // Surname
                CustomTextField(
                  controller: _surnameController,
                  label: AppStrings.surname,
                  hint: AppStrings.enterSurname,
                  prefixIcon: Icons.person_outlined,
                  validator: Validators.surname,
                  enabled: !authState.isLoading,
                  textInputAction: TextInputAction.next,
                ),
                const SizedBox(height: 16),

                // Email
                CustomTextField(
                  controller: _emailController,
                  label: AppStrings.email,
                  hint: AppStrings.enterEmail,
                  prefixIcon: Icons.email_outlined,
                  keyboardType: TextInputType.emailAddress,
                  validator: Validators.email,
                  enabled: !authState.isLoading,
                  readOnly: googleData != null,
                  textInputAction: TextInputAction.next,
                ),
                const SizedBox(height: 16),

                // Password
                CustomTextField(
                  controller: _passwordController,
                  label: AppStrings.password,
                  hint: AppStrings.enterPassword,
                  prefixIcon: Icons.lock_outlined,
                  obscureText: !_isPasswordVisible,
                  suffixIcon: IconButton(
                    icon: Icon(
                      _isPasswordVisible
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                    ),
                    onPressed: () {
                      setState(() {
                        _isPasswordVisible = !_isPasswordVisible;
                      });
                    },
                  ),
                  validator: Validators.password,
                  enabled: !authState.isLoading,
                  textInputAction: TextInputAction.next,
                ),
                const SizedBox(height: 16),

                // Confirm Password
                CustomTextField(
                  controller: _confirmPasswordController,
                  label: AppStrings.confirmPassword,
                  hint: 'Confirm your password',
                  prefixIcon: Icons.lock_outlined,
                  obscureText: !_isPasswordVisible,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please confirm your password';
                    }
                    if (value != _passwordController.text) {
                      return 'Passwords do not match';
                    }
                    return null;
                  },
                  enabled: !authState.isLoading,
                  textInputAction: TextInputAction.done,
                ),
                const SizedBox(height: 24),

                // Role selector
                RoleSelector(
                  selectedRole: _selectedRole,
                  onRoleSelected: (role) {
                    setState(() => _selectedRole = role);
                  },
                  enabled: !authState.isLoading,
                ),
                const SizedBox(height: 32),

                // Register button
                CustomButton(
                  text: AppStrings.register,
                  onPressed: authState.isLoading ? null : _handleRegister,
                  isLoading: authState.isLoading,
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
      ),
    );
  }

  Future<void> _handleRegister() async {
    if (_selectedRole == null) {
      context.showErrorSnackBar('Please select a Scrum role');
      return;
    }
    if (_formKey.currentState!.validate()) {
      if (_isGoogleMode) {
        // Google registration: use stored credential
        final success = await ref
            .read(authControllerProvider.notifier)
            .completeGoogleRegistrationScrum(
              password: _passwordController.text,
              name: _nameController.text.trim(),
              surname: _surnameController.text.trim(),
              role: _selectedRole!,
            );
        if (success && mounted) {
          context.go('/home');
        }
      } else {
        // Standard email/password registration
        final success = await ref.read(authControllerProvider.notifier).registerScrumUser(
              email: _emailController.text.trim(),
              password: _passwordController.text,
              name: _nameController.text.trim(),
              surname: _surnameController.text.trim(),
              role: _selectedRole!,
            );
        if (success && mounted) {
          context.go('/home');
        }
      }
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _surnameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _scrollController.dispose();
    super.dispose();
  }
}
