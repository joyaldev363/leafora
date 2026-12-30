import 'package:flutter/material.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../domain/entities/profile_entity.dart';

/// Card displaying three equally spaced user botanical statistics.
class ProfileStatsCard extends StatelessWidget {
  const ProfileStatsCard({
    super.key,
    required this.stats,
  });

  final ProfileStatsEntity stats;

  Widget _buildStatItem({
    required String value,
    required String label,
    required IconData icon,
    required Color iconColor,
  }) {
    return Expanded(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 16.0, color: iconColor),
              const SizedBox(width: 4.0),
              Text(
                value,
                style: AppTextStyles.headingMedium.copyWith(
                  fontWeight: FontWeight.w800,
                  color: AppColors.darkGreen,
                  fontSize: 20.0,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.space4),
          Text(
            label,
            style: AppTextStyles.caption.copyWith(
              color: AppColors.secondaryText,
              fontWeight: FontWeight.w500,
              fontSize: 12.0,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.space16,
        vertical: AppSpacing.space20,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(
          color: AppColors.secondaryText.withValues(alpha: 0.12),
          width: 1.0,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          _buildStatItem(
            value: '${stats.plantsCount}',
            label: 'Plants',
            icon: Icons.local_florist_rounded,
            iconColor: AppColors.primaryGreen,
          ),
          Container(
            height: 36.0,
            width: 1.0,
            color: AppColors.secondaryText.withValues(alpha: 0.15),
          ),
          _buildStatItem(
            value: '${stats.careLogsCount}',
            label: 'Care Logs',
            icon: Icons.water_drop_rounded,
            iconColor: const Color(0xFF2B78E4),
          ),
          Container(
            height: 36.0,
            width: 1.0,
            color: AppColors.secondaryText.withValues(alpha: 0.15),
          ),
          _buildStatItem(
            value: '${stats.streakDays}',
            label: 'Days Streak',
            icon: Icons.local_fire_department_rounded,
            iconColor: const Color(0xFFED6C02),
          ),
        ],
      ),
    );
  }
}
