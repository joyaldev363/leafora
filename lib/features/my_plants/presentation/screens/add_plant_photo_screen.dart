import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../providers/plant_provider.dart';
import '../widgets/plant_image_preview.dart';
import '../widgets/plant_photo_picker.dart';

/// Step 1 of 3: Add Plant – Photo Screen.
class AddPlantPhotoScreen extends ConsumerStatefulWidget {
  const AddPlantPhotoScreen({super.key});

  @override
  ConsumerState<AddPlantPhotoScreen> createState() =>
      _AddPlantPhotoScreenState();
}

class _AddPlantPhotoScreenState extends ConsumerState<AddPlantPhotoScreen> {
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickPhoto(ImageSource source) async {
    try {
      final picked = await _picker.pickImage(
        source: source,
        maxWidth: 1200,
        maxHeight: 1200,
        imageQuality: 85,
      );
      if (picked != null) {
        ref.read(addPlantWorkflowProvider.notifier).setPhoto(path: picked.path);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to pick photo: $e')),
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
          'Add Plant',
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
                        color: AppColors.primaryGreen.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Container(
                      height: 4,
                      decoration: BoxDecoration(
                        color: AppColors.primaryGreen.withValues(alpha: 0.2),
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
                    'Step 1 of 3: Photo',
                    style: AppTextStyles.caption.copyWith(
                      color: AppColors.primaryGreen,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    'Identification',
                    style: AppTextStyles.caption.copyWith(
                      color: AppColors.secondaryText,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: AppSpacing.space24),

              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    children: [
                      if (!workflowState.hasPhoto)
                        PlantPhotoPicker(
                          onPickCamera: () => _pickPhoto(ImageSource.camera),
                          onPickGallery: () => _pickPhoto(ImageSource.gallery),
                        )
                      else
                        PlantImagePreview(
                          imagePath: workflowState.photoPath!,
                          onRetake: () {
                            ref
                                .read(addPlantWorkflowProvider.notifier)
                                .setPhoto(path: null);
                          },
                        ),
                      const SizedBox(height: AppSpacing.space24),
                      Container(
                        padding: const EdgeInsets.all(AppSpacing.space16),
                        decoration: BoxDecoration(
                          color: AppColors.sageGreen.withValues(alpha: 0.5),
                          borderRadius: BorderRadius.circular(16.0),
                        ),
                        child: const Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.lightbulb_outline_rounded,
                              color: AppColors.primaryGreen,
                              size: 22,
                            ),
                            SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                'Tip: Take the photo in natural light. Capture leaves, flowers, or full stem for higher AI identification accuracy.',
                                style: TextStyle(
                                  color: AppColors.darkGreen,
                                  fontSize: 13,
                                  height: 1.4,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Bottom Actions
              Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: workflowState.hasPhoto
                            ? AppColors.primaryGreen
                            : AppColors.secondaryText.withValues(alpha: 0.3),
                        foregroundColor: Colors.white,
                        elevation: workflowState.hasPhoto ? 2 : 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      onPressed: workflowState.hasPhoto
                          ? () {
                              context.push(RouteNames.addPlantIdentify);
                            }
                          : null,
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Continue to Identify',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(width: 8),
                          Icon(Icons.arrow_forward_rounded, size: 20),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.space8),
                  TextButton(
                    onPressed: () {
                      context.push(RouteNames.addPlantDetails);
                    },
                    child: const Text(
                      'Skip Photo & Enter Details Manually',
                      style: TextStyle(
                        color: AppColors.secondaryText,
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.space12),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
