import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/app_loader.dart';
import '../providers/home_provider.dart';
import '../widgets/explore_more_section.dart';
import '../widgets/home_header.dart';
import '../widgets/my_plants_section.dart';
import '../widgets/plant_care_tip_card.dart';
import '../widgets/todays_care_section.dart';

/// Production Home Dashboard screen for Leafora.
///
/// Features a compact header (without greeting text), today's care actions,
/// horizontal garden gallery, care tip, and feature shortcuts.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final homeState = ref.watch(homeNotifierProvider);
    final homeNotifier = ref.read(homeNotifierProvider.notifier);

    return Scaffold(
      backgroundColor: AppColors.warmIvory,
      body: SafeArea(
        child: homeState.isLoading
            ? const Center(
                child: AppLoader(
                  message: 'Gathering your plants...',
                ),
              )
            : RefreshIndicator(
                color: AppColors.primaryGreen,
                backgroundColor: Colors.white,
                onRefresh: () => homeNotifier.refresh(),
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(
                    parent: BouncingScrollPhysics(),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 1. Compact Brand Header
                      const HomeHeader(),
                      const SizedBox(height: AppSpacing.space16),

                      // 2. Today's Care Section
                      TodaysCareSection(
                        tasks: homeState.careTasks,
                        onToggleTask: (taskId) =>
                            homeNotifier.toggleTaskCompletion(taskId),
                      ),
                      const SizedBox(height: AppSpacing.space24),

                      // 3. My Plants Section
                      MyPlantsSection(
                        plants: homeState.plants,
                      ),
                      const SizedBox(height: AppSpacing.space24),

                      // 4. Plant Care Tip Card
                      const PlantCareTipCard(),
                      const SizedBox(height: AppSpacing.space24),

                      // 5. Explore More Feature Shortcuts
                      const ExploreMoreSection(),
                      const SizedBox(height: AppSpacing.space32),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}
