import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../providers/plant_provider.dart';
import '../widgets/plant_details_form.dart';

/// Step 3 of 3: Add Plant – Details Screen.
class AddPlantDetailsScreen extends ConsumerStatefulWidget {
  const AddPlantDetailsScreen({super.key});

  @override
  ConsumerState<AddPlantDetailsScreen> createState() =>
      _AddPlantDetailsScreenState();
}

class _AddPlantDetailsScreenState
    extends ConsumerState<AddPlantDetailsScreen> {
  late final TextEditingController _nameController;
  late final TextEditingController _nicknameController;

  @override
  void initState() {
    super.initState();
    final state = ref.read(addPlantWorkflowProvider);
    _nameController = TextEditingController(text: state.plantName);
    _nicknameController = TextEditingController(text: state.nickname);

    _nameController.addListener(() {
      ref
          .read(addPlantWorkflowProvider.notifier)
          .updateForm(plantName: _nameController.text);
    });
    _nicknameController.addListener(() {
      ref
          .read(addPlantWorkflowProvider.notifier)
          .updateForm(nickname: _nicknameController.text);
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _nicknameController.dispose();
    super.dispose();
  }

  Future<void> _handleSave() async {
    final plant =
        await ref.read(addPlantWorkflowProvider.notifier).savePlant();
    if (plant != null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${plant.plantName} added to your botanical sanctuary!'),
          backgroundColor: AppColors.primaryGreen,
          behavior: SnackBarBehavior.floating,
        ),
      );
      // Navigate back to My Plants
      context.go(RouteNames.myPlants);
    } else if (mounted) {
      final error = ref.read(addPlantWorkflowProvider).errorMessage;
      if (error != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(error),
            backgroundColor: Colors.redAccent,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final workflowState = ref.watch(addPlantWorkflowProvider);

    return Scaffold(
      backgroundColor: AppColors.warmIvory,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: AppColors.darkGreen),
          onPressed: () => context.pop(),
        ),
        title: const Text(
          'Plant Details',
          style: TextStyle(
            color: AppColors.darkGreen,
            fontWeight: FontWeight.w700,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: AppSpacing.screenPaddingHorizontal,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: AppSpacing.space12),

              // Step indicator
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 4,
                      decoration: BoxDecoration(
                        color: AppColors.primaryGreen,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Container(
                      height: 4,
                      decoration: BoxDecoration(
                        color: AppColors.primaryGreen,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Container(
                      height: 4,
                      decoration: BoxDecoration(
                        color: AppColors.primaryGreen,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.space8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Step 3 of 3: Details & Schedule',
                    style: AppTextStyles.caption.copyWith(
                      color: AppColors.primaryGreen,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    'Final Step',
                    style: AppTextStyles.caption.copyWith(
                      color: AppColors.secondaryText,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: AppSpacing.space16),

              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    children: [
                      // Photo thumbnail with change button
                      if (workflowState.photoPath != null)
                        Center(
                          child: Stack(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(20),
                                child: Image.file(
                                  File(workflowState.photoPath!),
                                  width: 110,
                                  height: 110,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              Positioned(
                                right: 0,
                                bottom: 0,
                                child: InkWell(
                                  onTap: () => context.pop(),
                                  child: Container(
                                    padding: const EdgeInsets.all(6),
                                    decoration: const BoxDecoration(
                                      color: AppColors.primaryGreen,
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                      Icons.edit,
                                      color: Colors.white,
                                      size: 16,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                      const SizedBox(height: AppSpacing.space20),

                      PlantDetailsForm(
                        nameController: _nameController,
                        nicknameController: _nicknameController,
                        selectedLocation: workflowState.location,
                        selectedCategory: workflowState.category,
                        wateringFrequency: workflowState.wateringFrequency,
                        sunlightPreference: workflowState.sunlightPreference,
                        fertilizerFrequency: workflowState.fertilizerFrequency,
                        onLocationChanged: (val) {
                          ref
                              .read(addPlantWorkflowProvider.notifier)
                              .updateForm(location: val);
                        },
                        onCategoryChanged: (val) {
                          ref
                              .read(addPlantWorkflowProvider.notifier)
                              .updateForm(category: val);
                        },
                        onWateringChanged: (val) {
                          ref
                              .read(addPlantWorkflowProvider.notifier)
                              .updateForm(wateringFrequency: val);
                        },
                        onSunlightChanged: (val) {
                          ref
                              .read(addPlantWorkflowProvider.notifier)
                              .updateForm(sunlightPreference: val);
                        },
                        onFertilizerChanged: (val) {
                          ref
                              .read(addPlantWorkflowProvider.notifier)
                              .updateForm(fertilizerFrequency: val);
                        },
                      ),

                      const SizedBox(height: AppSpacing.space32),
                    ],
                  ),
                ),
              ),

              // Bottom Save Button
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.space16),
                child: SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryGreen,
                      foregroundColor: Colors.white,
                      elevation: 3,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed:
                        workflowState.isSaving ? null : _handleSave,
                    child: workflowState.isSaving
                        ? const SizedBox(
                            width: 24,
                            height: 24,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.5,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                Colors.white,
                              ),
                            ),
                          )
                        : const Text(
                            'Save to My Plants',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
