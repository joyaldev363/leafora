import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../providers/profile_provider.dart';

/// Screen configuring push reminder preferences for plant care routines.
class NotificationSettingsScreen extends ConsumerWidget {
  const NotificationSettingsScreen({super.key});

  Widget _buildSwitchTile({
    required String title,
    required String subtitle,
    required IconData icon,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.space16,
        vertical: 12.0,
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8.0),
            decoration: BoxDecoration(
              color: AppColors.sageGreen.withValues(alpha: 0.6),
              borderRadius: BorderRadius.circular(10.0),
            ),
            child: Icon(icon, color: AppColors.primaryGreen, size: 22.0),
          ),
          const SizedBox(width: AppSpacing.space16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.bodyMedium.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.darkGreen,
                  ),
                ),
                const SizedBox(height: 2.0),
                Text(
                  subtitle,
                  style: AppTextStyles.caption.copyWith(
                    color: AppColors.secondaryText,
                  ),
                ),
              ],
            ),
          ),
          Switch.adaptive(
            value: value,
            activeTrackColor: AppColors.primaryGreen,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(notificationSettingsProvider);
    final notifier = ref.read(notificationSettingsProvider.notifier);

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
          'Notification Settings',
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
          padding: AppSpacing.screenPaddingHorizontal,
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: AppSpacing.space16),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16.0),
                  border: Border.all(
                    color: AppColors.secondaryText.withValues(alpha: 0.12),
                    width: 1.0,
                  ),
                ),
                child: Column(
                  children: [
                    _buildSwitchTile(
                      title: 'Watering Reminders',
                      subtitle: 'Alerts when your plants are thirsty',
                      icon: Icons.water_drop_rounded,
                      value: settings.wateringReminders,
                      onChanged: notifier.toggleWatering,
                    ),
                    const Divider(height: 1, indent: 56),
                    _buildSwitchTile(
                      title: 'Sunlight Reminders',
                      subtitle: 'Seasonal light adjustment alerts',
                      icon: Icons.wb_sunny_rounded,
                      value: settings.sunlightReminders,
                      onChanged: notifier.toggleSunlight,
                    ),
                    const Divider(height: 1, indent: 56),
                    _buildSwitchTile(
                      title: 'Fertilizer Reminders',
                      subtitle: 'Feeding schedules and seasonal nutrition',
                      icon: Icons.eco_rounded,
                      value: settings.fertilizerReminders,
                      onChanged: notifier.toggleFertilizer,
                    ),
                    const Divider(height: 1, indent: 56),
                    _buildSwitchTile(
                      title: 'General Plant Care',
                      subtitle: 'Pruning, repotting, and cleaning tips',
                      icon: Icons.notifications_active_outlined,
                      value: settings.generalCare,
                      onChanged: notifier.toggleGeneral,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
