import 'dart:io';
import 'package:flutter/material.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../domain/entities/plant_entity.dart';
import 'plant_health_badge.dart';

/// Grid card rendering a plant in the My Plants collection.
class PlantGridCard extends StatelessWidget {
  const PlantGridCard({
    super.key,
    required this.plant,
    required this.onTap,
    this.onDelete,
  });

  final PlantEntity plant;
  final VoidCallback onTap;
  final VoidCallback? onDelete;

  Widget _buildImage() {
    if (plant.imageUrl != null && plant.imageUrl!.isNotEmpty) {
      if (plant.imageUrl!.startsWith('http')) {
        return Image.network(
          plant.imageUrl!,
          fit: BoxFit.cover,
          width: double.infinity,
          height: 130.0,
          errorBuilder: (context, error, stackTrace) => _buildPlaceholder(),
        );
      } else {
        final file = File(plant.imageUrl!);
        if (file.existsSync()) {
          return Image.file(
            file,
            fit: BoxFit.cover,
            width: double.infinity,
            height: 130.0,
            errorBuilder: (context, error, stackTrace) => _buildPlaceholder(),
          );
        }
      }
    }
    return _buildPlaceholder();
  }

  Widget _buildPlaceholder() {
    return Container(
      height: 130.0,
      width: double.infinity,
      color: AppColors.sageGreen.withValues(alpha: 0.5),
      child: const Center(
        child: Icon(
          Icons.eco_rounded,
          size: 48.0,
          color: AppColors.primaryGreen,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
          border: Border.all(
            color: AppColors.secondaryText.withValues(alpha: 0.12),
            width: 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Image Container with ClipRRect
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(AppSpacing.cardRadius),
              ),
              child: _buildImage(),
            ),

            // Plant Details
            Padding(
              padding: const EdgeInsets.all(AppSpacing.space12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    plant.plantName,
                    style: AppTextStyles.bodyLarge.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.darkGreen,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2.0),
                  Text(
                    plant.nickname ?? plant.scientificName ?? plant.location,
                    style: AppTextStyles.caption.copyWith(
                      color: AppColors.secondaryText,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: AppSpacing.space8),

                  // Health Status Tag
                  PlantHealthBadge(status: plant.healthStatus),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
