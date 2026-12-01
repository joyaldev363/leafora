import 'package:flutter/material.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../domain/entities/plant_guide_entity.dart';
import 'discover_section_header.dart';

/// Horizontal gallery displaying popular houseplant varieties.
class PopularPlantsSection extends StatelessWidget {
  const PopularPlantsSection({
    super.key,
    required this.plants,
    required this.onTapPlant,
    this.onViewAll,
  });

  final List<PlantGuideEntity> plants;
  final ValueChanged<PlantGuideEntity> onTapPlant;
  final VoidCallback? onViewAll;

  @override
  Widget build(BuildContext context) {
    if (plants.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DiscoverSectionHeader(
          title: 'Popular Plants',
          subtitle: 'Beloved houseplants for every home',
          onViewAll: onViewAll,
        ),
        const SizedBox(height: AppSpacing.space12),
        SizedBox(
          height: 220.0,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.screenPadding,
            ),
            itemCount: plants.length,
            itemBuilder: (context, index) {
              final plant = plants[index];

              return Padding(
                padding: const EdgeInsets.only(right: AppSpacing.space16),
                child: InkWell(
                  onTap: () => onTapPlant(plant),
                  borderRadius: BorderRadius.circular(16.0),
                  child: Container(
                    width: 154.0,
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
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Plant Image
                        ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(16.0),
                          ),
                          child: Stack(
                            children: [
                              Image.network(
                                plant.imageUrl,
                                height: 120.0,
                                width: double.infinity,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) =>
                                    Container(
                                  height: 120.0,
                                  color: AppColors.sageGreen.withValues(alpha: 0.5),
                                  child: const Center(
                                    child: Icon(
                                      Icons.eco_rounded,
                                      size: 40,
                                      color: AppColors.primaryGreen,
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                top: 8.0,
                                right: 8.0,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6.0,
                                    vertical: 3.0,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.9),
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                  child: Text(
                                    plant.difficulty,
                                    style: const TextStyle(
                                      fontSize: 10.0,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.primaryGreen,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Title & Category
                        Padding(
                          padding: const EdgeInsets.all(AppSpacing.space12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                plant.plantName,
                                style: AppTextStyles.bodyMedium.copyWith(
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.darkGreen,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 2.0),
                              Text(
                                plant.scientificName ?? plant.category,
                                style: AppTextStyles.caption.copyWith(
                                  color: AppColors.secondaryText,
                                  fontSize: 11.5,
                                  fontStyle: plant.scientificName != null
                                      ? FontStyle.italic
                                      : FontStyle.normal,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: AppSpacing.space6),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.water_drop_outlined,
                                    size: 13,
                                    color: Color(0xFF2B78E4),
                                  ),
                                  const SizedBox(width: 4),
                                  Expanded(
                                    child: Text(
                                      plant.watering,
                                      style: AppTextStyles.caption.copyWith(
                                        fontSize: 11.0,
                                        color: AppColors.secondaryText,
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
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
