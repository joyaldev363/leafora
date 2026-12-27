import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../providers/profile_provider.dart';
import '../widgets/logout_button.dart';
import '../widgets/profile_header.dart';
import '../widgets/profile_menu_item.dart';
import '../widgets/profile_section.dart';
import '../widgets/profile_stats_card.dart';

/// Screen managing user profile details, botanical stats, settings, and sign-out.
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  void _showAboutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: const BoxDecoration(
                color: AppColors.sageGreen,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.local_florist_rounded,
                color: AppColors.primaryGreen,
                size: 38,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Leafora',
              style: TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 22,
                color: AppColors.darkGreen,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Version 1.0.0 (Production Build)',
              style: TextStyle(fontSize: 12, color: AppColors.secondaryText),
            ),
            const SizedBox(height: 12),
            const Text(
              'Your premium botanical companion. Designed to help your indoor jungle thrive with smart watering schedules, AI diagnostics, and curated species guides.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, height: 1.4),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryGreen,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Close'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileState = ref.watch(profileNotifierProvider);
    final notifier = ref.read(profileNotifierProvider.notifier);

    return Scaffold(
      backgroundColor: AppColors.warmIvory,
      body: SafeArea(
        child: RefreshIndicator(
          color: AppColors.primaryGreen,
          backgroundColor: Colors.white,
          onRefresh: () => notifier.refresh(),
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(
              parent: BouncingScrollPhysics(),
            ),
            padding: AppSpacing.screenPaddingHorizontal,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: AppSpacing.space16),

                // 1. Profile Header
                ProfileHeader(
                  profile: profileState.profile,
                  onTapEdit: () => context.push(RouteNames.profileEdit),
                  onTapSettings: () => context.push(RouteNames.profileNotifications),
                ),
                const SizedBox(height: AppSpacing.space20),

                // 2. Profile Stats Card
                ProfileStatsCard(stats: profileState.stats),
                const SizedBox(height: AppSpacing.space24),

                // 3. Account Menu Section
                ProfileSection(
                  title: 'Account & Preferences',
                  children: [
                    ProfileMenuItem(
                      icon: Icons.person_outline_rounded,
                      title: 'Edit Profile',
                      subtitle: 'Name, photo, bio and timezone',
                      onTap: () => context.push(RouteNames.profileEdit),
                    ),
                    ProfileMenuItem(
                      icon: Icons.notifications_outlined,
                      title: 'Notification Settings',
                      subtitle: 'Watering and fertilizer reminders',
                      onTap: () => context.push(RouteNames.profileNotifications),
                    ),
                    ProfileMenuItem(
                      icon: Icons.yard_outlined,
                      title: 'Plant Care Preferences',
                      subtitle: 'Favorite categories and experience level',
                      onTap: () => context.push(RouteNames.profilePlantPreferences),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.space20),

                // 4. Support & Info Section
                ProfileSection(
                  title: 'Support & Information',
                  children: [
                    ProfileMenuItem(
                      icon: Icons.help_outline_rounded,
                      title: 'Help & Support',
                      subtitle: 'FAQs and botanical care help',
                      onTap: () => context.push(RouteNames.profileHelp),
                    ),
                    ProfileMenuItem(
                      icon: Icons.shield_outlined,
                      title: 'Privacy Policy',
                      subtitle: 'Data protection and sanctuary terms',
                      onTap: () => context.push(RouteNames.profilePrivacy),
                    ),
                    ProfileMenuItem(
                      icon: Icons.info_outline_rounded,
                      title: 'About Leafora',
                      subtitle: 'App version and botanical mission',
                      onTap: () => _showAboutDialog(context),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.space24),

                // 5. Sign Out Button
                LogoutButton(
                  isLoading: profileState.isSigningOut,
                  onConfirmedSignOut: () async {
                    final success = await notifier.signOut();
                    if (success && context.mounted) {
                      context.go(RouteNames.login);
                    }
                  },
                ),
                const SizedBox(height: AppSpacing.space40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
