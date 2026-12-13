import 'package:flutter/material.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../domain/entities/plant_entity.dart';

/// Card presenting watering, sunlight, and fertilizing routine for a saved plant.
class PlantCareScheduleCard extends StatelessWidget {
  const PlantCareScheduleCard({
    super.key,
    required this.plant,
  });

  final PlantEntity plant;

  Widget _buildItem({
    required IconData icon,
    required Color iconColor,
    required Color bgColor,
    required String title,
    required String value,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.space12),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(14.0),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: iconColor, size: 24.0),
            const SizedBox(height: AppSpacing.space8),
            Text(
              title,
              style: AppTextStyles.caption.copyWith(
                color: AppColors.secondaryText,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 2.0),
            Text(
              value,
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.darkGreen,
                fontWeight: FontWeight.w700,
                fontSize: 13.0,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.space16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
        border: Border.all(
          color: AppColors.secondaryText.withValues(alpha: 0.12),
          width: 1.0,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Care Schedule',
            style: AppTextStyles.sectionTitle.copyWith(
              color: AppColors.darkGreen,
              fontWeight: FontWeight.w700,
              fontSize: 18.0,
            ),
          ),
          const SizedBox(height: AppSpacing.space16),

          Row(
            children: [
              _buildItem(
                icon: Icons.water_drop_rounded,
                iconColor: const Color(0xFF2B78E4),
                bgColor: const Color(0xFFEBF3FC),
                title: 'Watering',
                value: plant.wateringFrequency,
              ),
              const SizedBox(width: AppSpacing.space8),
              _buildItem(
                icon: Icons.wb_sunny_rounded,
                iconColor: const Color(0xFFE59419),
                bgColor: const Color(0xFFFEF6E9),
                title: 'Sunlight',
                value: plant.sunlightPreference,
              ),
              const SizedBox(width: AppSpacing.space8),
              _buildItem(
                icon: Icons.grass_rounded,
                iconColor: AppColors.primaryGreen,
                bgColor: AppColors.sageGreen.withValues(alpha: 0.5),
                title: 'Fertilizer',
                value: plant.fertilizerFrequency,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
