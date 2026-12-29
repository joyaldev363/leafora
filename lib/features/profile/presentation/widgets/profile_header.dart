import 'package:flutter/material.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../domain/entities/profile_entity.dart';
import 'profile_avatar.dart';

/// Top profile header card showcasing user identity, bio, and edit navigation.
class ProfileHeader extends StatelessWidget {
  const ProfileHeader({
    super.key,
    required this.profile,
    required this.onTapEdit,
    required this.onTapSettings,
  });

  final ProfileEntity? profile;
  final VoidCallback onTapEdit;
  final VoidCallback onTapSettings;

  @override
  Widget build(BuildContext context) {
    final name = profile?.fullName ?? 'Karthik';
    final email = profile?.email ?? 'karthik@example.com';
    final bio = profile?.bio ?? 'Plant lover 🌱';

    return Column(
      children: [
        // Top App Bar row with Settings icon
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Profile',
              style: AppTextStyles.headingLarge.copyWith(
                color: AppColors.darkGreen,
                fontWeight: FontWeight.w700,
              ),
            ),
            IconButton(
              icon: const Icon(
                Icons.settings_outlined,
                color: AppColors.darkGreen,
                size: 24.0,
              ),
              tooltip: 'Settings',
              onPressed: onTapSettings,
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.space16),

        // Interactive User Identity Card
        InkWell(
          onTap: onTapEdit,
          borderRadius: BorderRadius.circular(20.0),
          child: Container(
            padding: const EdgeInsets.all(AppSpacing.space16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20.0),
              border: Border.all(
                color: AppColors.secondaryText.withValues(alpha: 0.12),
                width: 1.0,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.03),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Row(
              children: [
                ProfileAvatar(
                  avatarUrl: profile?.avatarUrl,
                  radius: 34.0,
                ),
                const SizedBox(width: AppSpacing.space16),

                // Name, Email, Bio
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: AppTextStyles.headingMedium.copyWith(
                          color: AppColors.darkGreen,
                          fontWeight: FontWeight.w700,
                          fontSize: 18.0,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2.0),
                      Text(
                        email,
                        style: AppTextStyles.caption.copyWith(
                          color: AppColors.secondaryText,
                          fontSize: 12.5,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4.0),
                      Text(
                        bio,
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: AppColors.primaryGreen,
                          fontWeight: FontWeight.w600,
                          fontSize: 12.5,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),

                const Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 16.0,
                  color: AppColors.secondaryText,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
