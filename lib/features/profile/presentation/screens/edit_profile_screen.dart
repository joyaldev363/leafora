import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../providers/profile_provider.dart';
import '../widgets/edit_profile_form.dart';
import '../widgets/profile_image_picker.dart';
import '../widgets/save_profile_button.dart';

/// Screen allowing the user to update their photo, name, bio, email, and timezone.
class EditProfileScreen extends ConsumerStatefulWidget {
  const EditProfileScreen({super.key});

  @override
  ConsumerState<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends ConsumerState<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  late final TextEditingController _bioController;
  late String _selectedTimezone;

  @override
  void initState() {
    super.initState();
    final profile = ref.read(profileNotifierProvider).profile;
    _nameController = TextEditingController(text: profile?.fullName ?? 'Karthik');
    _emailController = TextEditingController(text: profile?.email ?? 'karthik@example.com');
    _bioController = TextEditingController(text: profile?.bio ?? 'Plant lover 🌱');
    _selectedTimezone = profile?.timezone ?? 'Asia/Kolkata';
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  Future<void> _handleSave() async {
    if (!_formKey.currentState!.validate()) return;

    final success = await ref
        .read(profileNotifierProvider.notifier)
        .saveProfileChanges(
          fullName: _nameController.text,
          email: _emailController.text,
          bio: _bioController.text,
          timezone: _selectedTimezone,
        );

    if (success && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Profile updated successfully!'),
          backgroundColor: AppColors.primaryGreen,
          behavior: SnackBarBehavior.floating,
        ),
      );
      context.pop();
    } else if (mounted) {
      final error = ref.read(profileNotifierProvider).errorMessage;
      if (error != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(error),
            backgroundColor: Colors.redAccent,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final profileState = ref.watch(profileNotifierProvider);
    final profile = profileState.profile;

    return Scaffold(
      backgroundColor: AppColors.warmIvory,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: AppColors.darkGreen),
          onPressed: () => context.pop(),
        ),
        title: const Text(
          'Edit Profile',
          style: TextStyle(
            color: AppColors.darkGreen,
            fontWeight: FontWeight.w700,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: AppSpacing.screenPaddingHorizontal,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: AppSpacing.space20),

              // 1. Profile Avatar Picker
              ProfileImagePicker(
                avatarUrl: profile?.avatarUrl,
                selectedFile: profileState.selectedImageFile,
                onImagePicked: (file) {
                  ref.read(profileNotifierProvider.notifier).setSelectedImage(file);
                },
              ),
              const SizedBox(height: AppSpacing.space24),

              // 2. Form Inputs
              EditProfileForm(
                formKey: _formKey,
                nameController: _nameController,
                emailController: _emailController,
                bioController: _bioController,
                selectedTimezone: _selectedTimezone,
                enabled: !profileState.isSaving,
                onTimezoneChanged: (tz) {
                  setState(() {
                    _selectedTimezone = tz;
                  });
                },
              ),
              const SizedBox(height: AppSpacing.space32),

              // 3. Save Changes Button
              SaveProfileButton(
                isLoading: profileState.isSaving,
                onPressed: _handleSave,
              ),
              const SizedBox(height: AppSpacing.space32),
            ],
          ),
        ),
      ),
    );
  }
}
