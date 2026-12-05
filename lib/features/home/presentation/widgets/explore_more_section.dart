import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';

/// Section providing quick launch shortcuts for plant identification and AI health diagnostics.
class ExploreMoreSection extends StatelessWidget {
  const ExploreMoreSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppSpacing.screenPaddingHorizontal,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Explore More',
            style: AppTextStyles.sectionTitle.copyWith(
              color: AppColors.darkGreen,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppSpacing.space16),

          Row(
            children: [
              // 1. Identify Plant Card
              Expanded(
                child: _FeatureCard(
                  title: 'Identify Plant',
                  subtitle: 'Take a photo',
                  icon: Icons.camera_alt_outlined,
                  iconBackgroundColor: const Color(0xFFE8F4EC),
                  iconColor: AppColors.primaryGreen,
                  onTap: () => context.go(RouteNames.aiDoctor),
                ),
              ),
              const SizedBox(width: AppSpacing.space16),

              // 2. AI Doctor Card
              Expanded(
                child: _FeatureCard(
                  title: 'AI Doctor',
                  subtitle: 'Check health',
                  icon: Icons.health_and_safety_outlined,
                  iconBackgroundColor: const Color(0xFFE5EFF9),
                  iconColor: const Color(0xFF1E6AC4),
                  onTap: () => context.go(RouteNames.aiDoctor),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  const _FeatureCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.iconBackgroundColor,
    required this.iconColor,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconBackgroundColor;
  final Color iconColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
      child: Container(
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
            Container(
              width: 44.0,
              height: 44.0,
              decoration: BoxDecoration(
                color: iconBackgroundColor,
                borderRadius: BorderRadius.circular(12.0),
              ),
              child: Icon(
                icon,
                color: iconColor,
                size: 24.0,
              ),
            ),
            const SizedBox(height: AppSpacing.space16),
            Text(
              title,
              style: AppTextStyles.bodyLarge.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.darkGreen,
                fontSize: 15.0,
              ),
            ),
            const SizedBox(height: AppSpacing.space4),
            Text(
              subtitle,
              style: AppTextStyles.caption.copyWith(
                color: AppColors.secondaryText,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
