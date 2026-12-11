import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../domain/entities/plant_entity.dart';
import '../providers/plant_provider.dart';
import '../widgets/plant_action_menu.dart';
import '../widgets/plant_care_schedule_card.dart';
import '../widgets/plant_health_badge.dart';
import '../widgets/plant_info_card.dart';

/// Screen for viewing detailed specifications, routine, and status of a saved plant.
class PlantDetailsScreen extends ConsumerWidget {
  const PlantDetailsScreen({
    super.key,
    required this.plantId,
  });

  final String plantId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Check first in list provider for immediate offline hit
    final plantList = ref.watch(plantListProvider).plants;
    final cachedPlant = plantList.where((p) => p.id == plantId).firstOrNull;

    if (cachedPlant != null) {
      return _PlantDetailsView(plant: cachedPlant);
    }

    // Otherwise fetch via family provider
    final asyncPlant = ref.watch(plantDetailsProvider(plantId));

    return asyncPlant.when(
      data: (plant) {
        if (plant == null) {
          return Scaffold(
            appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
            body: const Center(
              child: Text('Plant not found in your collection.'),
            ),
          );
        }
        return _PlantDetailsView(plant: plant);
      },
      loading: () => const Scaffold(
        backgroundColor: AppColors.warmIvory,
        body: Center(
          child: CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(AppColors.primaryGreen),
          ),
        ),
      ),
      error: (err, _) => Scaffold(
        appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
        body: Center(child: Text('Error loading plant: $err')),
      ),
    );
  }
}

class _PlantDetailsView extends ConsumerWidget {
  const _PlantDetailsView({required this.plant});

  final PlantEntity plant;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppColors.warmIvory,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // Collapsible Image Header
          SliverAppBar(
            expandedHeight: 320.0,
            pinned: true,
            backgroundColor: AppColors.darkGreen,
            elevation: 0,
            leading: Padding(
              padding: const EdgeInsets.all(8.0),
              child: CircleAvatar(
                backgroundColor: Colors.black.withValues(alpha: 0.35),
                child: IconButton(
                  icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
                  onPressed: () => context.pop(),
                ),
              ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: PlantActionMenu(
                  plant: plant,
                  onWater: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${plant.plantName} has been watered!'),
                        backgroundColor: AppColors.primaryGreen,
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  },
                  onEdit: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Edit plant details coming soon.')),
                    );
                  },
                  onDelete: () async {
                    await ref.read(plantListProvider.notifier).deletePlant(plant.id);
                    if (context.mounted) {
                      context.pop();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('${plant.plantName} removed from your sanctuary.'),
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    }
                  },
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  _PlantImageLoader(imageUrl: plant.imageUrl),
                  // Gradient shadow at bottom of image
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withValues(alpha: 0.3),
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.6),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Plant Details Body
          SliverToBoxAdapter(
            child: Padding(
              padding: AppSpacing.screenPaddingHorizontal,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: AppSpacing.space20),

                  // Title, Nickname, and Badge
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              plant.plantName,
                              style: AppTextStyles.headingLarge.copyWith(
                                color: AppColors.darkGreen,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            if (plant.nickname != null && plant.nickname!.isNotEmpty) ...[
                              const SizedBox(height: 2),
                              Text(
                                '"${plant.nickname}"',
                                style: AppTextStyles.bodyMedium.copyWith(
                                  color: AppColors.primaryGreen,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                            if (plant.scientificName != null) ...[
                              const SizedBox(height: 2),
                              Text(
                                plant.scientificName!,
                                style: AppTextStyles.caption.copyWith(
                                  color: AppColors.secondaryText,
                                  fontStyle: FontStyle.italic,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                      PlantHealthBadge(status: plant.healthStatus),
                    ],
                  ),

                  const SizedBox(height: AppSpacing.space20),

                  // Quick Action Water Banner
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.space16,
                      vertical: AppSpacing.space12,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.sageGreen.withValues(alpha: 0.7),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: AppColors.primaryGreen.withValues(alpha: 0.2),
                      ),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.water_drop_rounded,
                          color: Color(0xFF2B78E4),
                          size: 26,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Watering Routine',
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 14,
                                  color: AppColors.darkGreen,
                                ),
                              ),
                              Text(
                                plant.wateringFrequency,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: AppColors.secondaryText,
                                ),
                              ),
                            ],
                          ),
                        ),
                        ElevatedButton.icon(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('${plant.plantName} watered! Next watering logged.'),
                                backgroundColor: AppColors.primaryGreen,
                                behavior: SnackBarBehavior.floating,
                              ),
                            );
                          },
                          icon: const Icon(Icons.check, size: 16),
                          label: const Text('Watered'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primaryGreen,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: AppSpacing.space20),

                  // Care Schedule Card
                  PlantCareScheduleCard(plant: plant),

                  const SizedBox(height: AppSpacing.space16),

                  // Plant Overview & Spec Card
                  PlantInfoCard(plant: plant),

                  const SizedBox(height: AppSpacing.space40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PlantImageLoader extends StatelessWidget {
  const _PlantImageLoader({required this.imageUrl});
  final String? imageUrl;

  @override
  Widget build(BuildContext context) {
    if (imageUrl == null || imageUrl!.isEmpty) {
      return Container(
        color: AppColors.sageGreen,
        child: const Center(
          child: Icon(Icons.local_florist_rounded, size: 80, color: AppColors.primaryGreen),
        ),
      );
    }

    if (imageUrl!.startsWith('http://') || imageUrl!.startsWith('https://')) {
      return Image.network(
        imageUrl!,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => Container(
          color: AppColors.sageGreen,
          child: const Center(
            child: Icon(Icons.broken_image_rounded, color: AppColors.primaryGreen, size: 60),
          ),
        ),
      );
    }

    final file = File(imageUrl!);
    if (file.existsSync()) {
      return Image.file(file, fit: BoxFit.cover);
    }

    return Container(
      color: AppColors.sageGreen,
      child: const Center(
        child: Icon(Icons.eco_rounded, size: 80, color: AppColors.primaryGreen),
      ),
    );
  }
}
