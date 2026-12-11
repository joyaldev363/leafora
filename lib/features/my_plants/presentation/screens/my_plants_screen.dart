import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../providers/plant_provider.dart';
import '../widgets/add_plant_button.dart';
import '../widgets/my_plants_header.dart';
import '../widgets/plant_filter_chips.dart';
import '../widgets/plant_grid_view.dart';

/// Screen representing the user's complete botanical sanctuary.
class MyPlantsScreen extends ConsumerStatefulWidget {
  const MyPlantsScreen({super.key});

  @override
  ConsumerState<MyPlantsScreen> createState() => _MyPlantsScreenState();
}

class _MyPlantsScreenState extends ConsumerState<MyPlantsScreen> {
  bool _isSearchActive = false;

  @override
  Widget build(BuildContext context) {
    final plantState = ref.watch(plantListProvider);

    return Scaffold(
      backgroundColor: AppColors.warmIvory,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: AppSpacing.space16),
            MyPlantsHeader(
              isSearchActive: _isSearchActive,
              onToggleSearch: () {
                setState(() {
                  _isSearchActive = !_isSearchActive;
                  if (!_isSearchActive) {
                    ref.read(plantListProvider.notifier).updateSearch('');
                  }
                });
              },
              onSearchChanged: (query) {
                ref.read(plantListProvider.notifier).updateSearch(query);
              },
            ),
            const SizedBox(height: AppSpacing.space16),
            PlantFilterChips(
              selectedCategory: plantState.selectedCategory,
              onSelectCategory: (category) {
                ref.read(plantListProvider.notifier).selectCategory(category);
              },
            ),
            const SizedBox(height: AppSpacing.space8),
            Expanded(
              child: RefreshIndicator(
                color: AppColors.primaryGreen,
                onRefresh: () => ref.read(plantListProvider.notifier).refresh(),
                child: plantState.isLoading && plantState.plants.isEmpty
                    ? const Center(
                        child: CircularProgressIndicator(
                          valueColor: AlwaysStoppedAnimation<Color>(
                            AppColors.primaryGreen,
                          ),
                        ),
                      )
                    : PlantGridView(
                        plants: plantState.visiblePlants,
                        onTapPlant: (plant) {
                          context.push(RouteNames.plantDetailsPath(plant.id));
                        },
                      ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: AddPlantFloatingButton(
        onPressed: () {
          // Reset workflow before starting
          ref.read(addPlantWorkflowProvider.notifier).reset();
          context.push(RouteNames.addPlantPhoto);
        },
      ),
    );
  }
}
