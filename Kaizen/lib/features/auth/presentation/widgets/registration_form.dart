import 'package:flutter/material.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/custom_text_field.dart';

/// Shared registration form fields widget
class RegistrationForm extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController surnameController;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;
  final bool isPasswordVisible;
  final VoidCallback onTogglePasswordVisibility;
  final bool enabled;

  const RegistrationForm({
    super.key,
    required this.nameController,
    required this.surnameController,
    required this.emailController,
    required this.passwordController,
    required this.confirmPasswordController,
    required this.isPasswordVisible,
    required this.onTogglePasswordVisibility,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomTextField(
          controller: nameController,
          label: 'Name',
          hint: 'Enter your name',
          prefixIcon: Icons.person_outlined,
          validator: Validators.name,
          enabled: enabled,
          textInputAction: TextInputAction.next,
        ),
        const SizedBox(height: 16),
        CustomTextField(
          controller: surnameController,
          label: 'Surname',
          hint: 'Enter your surname',
          prefixIcon: Icons.person_outlined,
          validator: Validators.surname,
          enabled: enabled,
          textInputAction: TextInputAction.next,
        ),
        const SizedBox(height: 16),
        CustomTextField(
          controller: emailController,
          label: 'Email',
          hint: 'Enter your email',
          prefixIcon: Icons.email_outlined,
          keyboardType: TextInputType.emailAddress,
          validator: Validators.email,
          enabled: enabled,
          textInputAction: TextInputAction.next,
        ),
        const SizedBox(height: 16),
        CustomTextField(
          controller: passwordController,
          label: 'Password',
          hint: 'Enter your password',
          prefixIcon: Icons.lock_outlined,
          obscureText: !isPasswordVisible,
          suffixIcon: IconButton(
            icon: Icon(
              isPasswordVisible
                  ? Icons.visibility_off_outlined
                  : Icons.visibility_outlined,
            ),
            onPressed: onTogglePasswordVisibility,
          ),
          validator: Validators.password,
          enabled: enabled,
          textInputAction: TextInputAction.next,
        ),
        const SizedBox(height: 16),
        CustomTextField(
          controller: confirmPasswordController,
          label: 'Confirm Password',
          hint: 'Confirm your password',
          prefixIcon: Icons.lock_outlined,
          obscureText: !isPasswordVisible,
          validator: Validators.confirmPassword(passwordController.text),
          enabled: enabled,
          textInputAction: TextInputAction.done,
        ),
      ],
    );
  }
}
