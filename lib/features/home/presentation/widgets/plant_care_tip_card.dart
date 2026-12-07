import 'package:flutter/material.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';

/// Promotional card featuring botanical care advice with subtle sage background.
class PlantCareTipCard extends StatelessWidget {
  const PlantCareTipCard({
    super.key,
    this.tipTitle = 'Plant Care Tip',
    this.tipDescription =
        'Keep your plants in bright, indirect sunlight for healthy growth.',
    this.onTap,
  });

  final String tipTitle;
  final String tipDescription;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppSpacing.screenPaddingHorizontal,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.space16),
          decoration: BoxDecoration(
            color: AppColors.sageGreen.withValues(alpha: 0.65),
            borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
            border: Border.all(
              color: AppColors.primaryGreen.withValues(alpha: 0.15),
              width: 1.0,
            ),
          ),
          child: Row(
            children: [
              // Icon Badge
              Container(
                width: 44.0,
                height: 44.0,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.tips_and_updates_rounded,
                  color: AppColors.primaryGreen,
                  size: 24.0,
                ),
              ),
              const SizedBox(width: AppSpacing.space16),

              // Text Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tipTitle,
                      style: AppTextStyles.bodyLarge.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppColors.darkGreen,
                        fontSize: 15.0,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.space4),
                    Text(
                      tipDescription,
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.secondaryText,
                        height: 1.35,
                        fontSize: 13.0,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.space8),

              // Arrow Action
              const Icon(
                Icons.arrow_forward_ios_rounded,
                size: 14.0,
                color: AppColors.darkGreen,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
