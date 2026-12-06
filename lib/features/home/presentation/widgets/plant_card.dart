import 'package:flutter/material.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../domain/entities/home_plant_entity.dart';

/// Card displaying an individual plant item in the horizontal garden carousel.
class PlantCard extends StatelessWidget {
  const PlantCard({
    super.key,
    required this.plant,
    this.onTap,
  });

  final HomePlantEntity plant;
  final VoidCallback? onTap;

  Color _resolveStatusColor(String status) {
    final lower = status.toLowerCase();
    if (lower.contains('healthy') || lower.contains('thriving')) {
      return const Color(0xFF2E7D32); // Deep Green
    }
    if (lower.contains('water')) {
      return const Color(0xFF1976D2); // Blue
    }
    return const Color(0xFFED6C02); // Amber
  }

  @override
  Widget build(BuildContext context) {
    final statusColor = _resolveStatusColor(plant.healthStatus);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 148.0,
        margin: const EdgeInsets.only(right: AppSpacing.space16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: AppSpacing.cardBorderRadius,
          border: Border.all(
            color: AppColors.secondaryText.withValues(alpha: 0.12),
            width: 1.0,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Plant Graphic Container
            Container(
              height: 110.0,
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.sageGreen.withValues(alpha: 0.4),
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(AppSpacing.cardRadius),
                ),
              ),
              child: Center(
                child: plant.imageUrl != null
                    ? ClipRRect(
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(AppSpacing.cardRadius),
                        ),
                        child: Image.network(
                          plant.imageUrl!,
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: 110.0,
                          errorBuilder: (context, error, stackTrace) => const Icon(
                            Icons.eco_rounded,
                            size: 48.0,
                            color: AppColors.primaryGreen,
                          ),
                        ),
                      )
                    : const Icon(
                        Icons.eco_rounded,
                        size: 48.0,
                        color: AppColors.primaryGreen,
                      ),
              ),
            ),

            // Plant Details
            Padding(
              padding: const EdgeInsets.all(AppSpacing.space12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    plant.name,
                    style: AppTextStyles.bodyLarge.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppColors.darkGreen,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: AppSpacing.space4),
                  Text(
                    plant.species,
                    style: AppTextStyles.caption.copyWith(
                      color: AppColors.secondaryText,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: AppSpacing.space8),

                  // Health Status Tag
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 7.0,
                        height: 7.0,
                        decoration: BoxDecoration(
                          color: statusColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.space4),
                      Flexible(
                        child: Text(
                          plant.healthStatus,
                          style: AppTextStyles.caption.copyWith(
                            color: statusColor,
                            fontWeight: FontWeight.w600,
                            fontSize: 11.0,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
