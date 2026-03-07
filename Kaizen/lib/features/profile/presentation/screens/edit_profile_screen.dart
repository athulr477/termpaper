import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/services/storage_service.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../providers/profile_controller.dart';

/// Edit profile screen (FR06)
class EditProfileScreen extends ConsumerStatefulWidget {
  const EditProfileScreen({super.key});

  @override
  ConsumerState<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends ConsumerState<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _surnameController = TextEditingController();
  bool _initialized = false;
  File? _pickedImage;

  @override
  void dispose() {
    _nameController.dispose();
    _surnameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final profileAsync = ref.watch(userProfileProvider);
    final controllerState = ref.watch(profileControllerProvider);

    // Initialize controllers with current values
    if (!_initialized) {
      profileAsync.whenData((user) {
        if (user != null) {
          _nameController.text = user.name;
          _surnameController.text = user.surname;
          _initialized = true;
        }
      });
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.editProfile),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Profile avatar with upload capability
              GestureDetector(
                onTap: _pickAvatar,
                child: Stack(
                  children: [
                    profileAsync.when(
                      data: (user) => CircleAvatar(
                        radius: 50,
                        backgroundImage: _pickedImage != null
                            ? FileImage(_pickedImage!)
                            : (user?.photoUrl != null
                                ? NetworkImage(user!.photoUrl!)
                                    as ImageProvider
                                : null),
                        child: (_pickedImage == null && user?.photoUrl == null)
                            ? const Icon(Icons.person, size: 40)
                            : null,
                      ),
                      loading: () => const CircleAvatar(
                        radius: 50,
                        child: CircularProgressIndicator(),
                      ),
                      error: (_, __) => const CircleAvatar(
                        radius: 50,
                        child: Icon(Icons.error),
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Colors.blue,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.camera_alt,
                          size: 18,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              CustomTextField(
                controller: _nameController,
                label: AppStrings.name,
                hint: AppStrings.enterName,
                prefixIcon: Icons.person_outline,
                validator: Validators.name,
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: _surnameController,
                label: AppStrings.surname,
                hint: AppStrings.enterSurname,
                prefixIcon: Icons.person_outline,
                validator: Validators.surname,
              ),
              const SizedBox(height: 32),
              CustomButton(
                text: AppStrings.save,
                isLoading: controllerState.isLoading,
                onPressed: _saveProfile,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _pickAvatar() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 512,
      maxHeight: 512,
      imageQuality: 75,
    );
    if (pickedFile != null) {
      setState(() {
        _pickedImage = File(pickedFile.path);
      });
    }
  }

  Future<void> _saveProfile() async {
    if (!_formKey.currentState!.validate()) return;
    
    // Set loading state
    ref.read(profileControllerProvider.notifier).setLoading(true);

    String? photoUrl;
    final user = FirebaseAuth.instance.currentUser;

    try {
      // 1. Upload image to Storage if picked
      if (_pickedImage != null && user != null) {
        final storageService = ref.read(storageServiceProvider);
        photoUrl = await storageService.uploadProfilePicture(user.uid, _pickedImage!);
      }

      // 2. Update Firestore Profile
      final success = await ref
          .read(profileControllerProvider.notifier)
          .updateProfile(
            name: _nameController.text.trim(),
            surname: _surnameController.text.trim(),
            photoUrl: photoUrl, // Pass new URL, null means don't update
          );

      if (success && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text(AppStrings.profileUpdated)),
        );
        context.pop();
      }
    } catch (e) {
      if (mounted) {
         ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error updating profile: $e')),
        );
      }
    } finally {
      if (mounted) {
        ref.read(profileControllerProvider.notifier).setLoading(false);
      }
    }
  }
}
