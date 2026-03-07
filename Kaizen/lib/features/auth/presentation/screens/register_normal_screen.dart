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
import '../providers/auth_controller.dart';
import '../providers/google_registration_provider.dart';

/// Normal user registration screen (FR01)
///
/// Fields: Name, Surname, Email, Password
/// Creates: UserModel with userType: normal
class RegisterNormalScreen extends ConsumerStatefulWidget {
  const RegisterNormalScreen({super.key});

  @override
  ConsumerState<RegisterNormalScreen> createState() =>
      _RegisterNormalScreenState();
}

class _RegisterNormalScreenState extends ConsumerState<RegisterNormalScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _surnameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _isPasswordVisible = false;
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
        title: const Text(AppStrings.normalUser),
        backgroundColor: Colors.transparent,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Header icon
                Container(
                  width: 80,
                  height: 80,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.primaryBlue.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(
                    Icons.person_outlined,
                    size: 40,
                    color: AppColors.primaryBlue,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Create your personal account',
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
                  onSubmitted: (_) => _handleRegister(),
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
    );
  }

  Future<void> _handleRegister() async {
    if (_formKey.currentState!.validate()) {
      if (_isGoogleMode) {
        // Google registration: use stored credential
        final success = await ref
            .read(authControllerProvider.notifier)
            .completeGoogleRegistrationNormal(
              password: _passwordController.text,
              name: _nameController.text.trim(),
              surname: _surnameController.text.trim(),
            );
        if (success && mounted) {
          context.go('/home');
        }
      } else {
        // Standard email/password registration
        final success = await ref.read(authControllerProvider.notifier).registerNormalUser(
              email: _emailController.text.trim(),
              password: _passwordController.text,
              name: _nameController.text.trim(),
              surname: _surnameController.text.trim(),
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
    super.dispose();
  }
}
