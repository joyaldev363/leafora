import 'package:flutter/material.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../domain/entities/plant_entity.dart';
import 'plant_card.dart';

/// 2-column responsive GridView presenting plant collection cards.
class PlantGridView extends StatelessWidget {
  const PlantGridView({
    super.key,
    required this.plants,
    required this.onTapPlant,
  });

  final List<PlantEntity> plants;
  final ValueChanged<PlantEntity> onTapPlant;

  @override
  Widget build(BuildContext context) {
    if (plants.isEmpty) {
      return Center(
        child: Padding(
          padding: AppSpacing.screenPaddingAll,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.yard_outlined,
                size: 64.0,
                color: AppColors.secondaryText,
              ),
              const SizedBox(height: AppSpacing.space16),
              Text(
                'No Plants Found',
                style: AppTextStyles.headingMedium.copyWith(
                  color: AppColors.darkGreen,
                ),
              ),
              const SizedBox(height: AppSpacing.space8),
              const Text(
                'Try choosing another category or add your first green companion.',
                style: AppTextStyles.bodyMedium,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.screenPadding,
        vertical: AppSpacing.space16,
      ),
      physics: const BouncingScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: AppSpacing.space16,
        mainAxisSpacing: AppSpacing.space16,
        childAspectRatio: 0.72,
      ),
      itemCount: plants.length,
      itemBuilder: (context, index) {
        final plant = plants[index];
        return PlantGridCard(
          plant: plant,
          onTap: () => onTapPlant(plant),
        );
      },
    );
  }
}
