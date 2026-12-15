import 'package:flutter/material.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../domain/entities/plant_entity.dart';

/// Card presenting overview specifications, scientific name, and sanctuary location.
class PlantInfoCard extends StatelessWidget {
  const PlantInfoCard({
    super.key,
    required this.plant,
  });

  final PlantEntity plant;

  Widget _buildRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.secondaryText,
            ),
          ),
          Text(
            value,
            style: AppTextStyles.bodyMedium.copyWith(
              fontWeight: FontWeight.w600,
              color: AppColors.darkGreen,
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
            'Plant Overview',
            style: AppTextStyles.sectionTitle.copyWith(
              color: AppColors.darkGreen,
              fontWeight: FontWeight.w700,
              fontSize: 18.0,
            ),
          ),
          const SizedBox(height: AppSpacing.space12),

          if (plant.scientificName != null)
            _buildRow('Scientific Name', plant.scientificName!),
          _buildRow('Location', plant.location),
          _buildRow('Category', plant.category),
          _buildRow('Status', plant.healthStatus),
          if (plant.createdAt != null)
            _buildRow(
              'Date Added',
              '${plant.createdAt!.day}/${plant.createdAt!.month}/${plant.createdAt!.year}',
            ),
        ],
      ),
    );
  }
}
