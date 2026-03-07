import 'package:flutter/material.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/custom_text_field.dart';

/// Edit profile form fields widget
class EditProfileForm extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController surnameController;

  const EditProfileForm({
    super.key,
    required this.nameController,
    required this.surnameController,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomTextField(
          controller: nameController,
          label: AppStrings.name,
          hint: AppStrings.enterName,
          prefixIcon: Icons.person_outline,
          validator: Validators.name,
        ),
        const SizedBox(height: 16),
        CustomTextField(
          controller: surnameController,
          label: AppStrings.surname,
          hint: AppStrings.enterSurname,
          prefixIcon: Icons.person_outline,
          validator: Validators.surname,
        ),
      ],
    );
  }
}
