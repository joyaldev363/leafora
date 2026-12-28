import 'package:flutter/material.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import 'profile_text_field.dart';
import 'timezone_dropdown.dart';

/// Form inputs validating display name, email, bio, and timezone.
class EditProfileForm extends StatelessWidget {
  const EditProfileForm({
    super.key,
    required this.formKey,
    required this.nameController,
    required this.emailController,
    required this.bioController,
    required this.selectedTimezone,
    required this.onTimezoneChanged,
    this.enabled = true,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController bioController;
  final String selectedTimezone;
  final ValueChanged<String> onTimezoneChanged;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Display Name
          ProfileTextField(
            controller: nameController,
            label: 'Display Name',
            hintText: 'Enter your name',
            enabled: enabled,
            prefixIcon: const Icon(
              Icons.person_outline_rounded,
              color: AppColors.primaryGreen,
              size: 20,
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Please enter your display name.';
              }
              if (value.trim().length < 2) {
                return 'Name must be at least 2 characters.';
              }
              return null;
            },
          ),
          const SizedBox(height: AppSpacing.space16),

          // 2. Email
          ProfileTextField(
            controller: emailController,
            label: 'Email Address',
            hintText: 'name@example.com',
            enabled: enabled,
            keyboardType: TextInputType.emailAddress,
            prefixIcon: const Icon(
              Icons.mail_outline_rounded,
              color: AppColors.primaryGreen,
              size: 20,
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Please enter your email.';
              }
              final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
              if (!emailRegex.hasMatch(value.trim())) {
                return 'Please enter a valid email address.';
              }
              return null;
            },
          ),
          const SizedBox(height: AppSpacing.space16),

          // 3. Bio
          ProfileTextField(
            controller: bioController,
            label: 'Bio (Optional)',
            hintText: 'Tell fellow plant parents about your garden...',
            enabled: enabled,
            maxLines: 3,
            maxLength: 160,
          ),
          const SizedBox(height: AppSpacing.space8),

          // 4. Time Zone
          TimezoneDropdown(
            selectedTimezone: selectedTimezone,
            onChanged: onTimezoneChanged,
          ),
        ],
      ),
    );
  }
}
