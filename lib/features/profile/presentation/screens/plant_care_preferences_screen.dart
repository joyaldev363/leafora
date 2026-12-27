import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../providers/profile_provider.dart';

/// Screen allowing users to customize their botanical interests and skill level.
class PlantCarePreferencesScreen extends ConsumerWidget {
  const PlantCarePreferencesScreen({super.key});

  static const List<String> availableCategories = [
    'Indoor Plants',
    'Outdoor Plants',
    'Succulents',
    'Flowering Plants',
    'Low Maintenance',
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final prefs = ref.watch(plantCarePreferencesProvider);
    final notifier = ref.read(plantCarePreferencesProvider.notifier);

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
          'Care Preferences',
          style: TextStyle(
            color: AppColors.darkGreen,
            fontWeight: FontWeight.w700,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: AppSpacing.screenPaddingHorizontal,
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: AppSpacing.space16),

              Text(
                'Plant Varieties of Interest',
                style: AppTextStyles.bodyLarge.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.darkGreen,
                ),
              ),
              const SizedBox(height: AppSpacing.space6),
              Text(
                'Select the botanical categories you grow or want to learn about.',
                style: AppTextStyles.caption.copyWith(
                  color: AppColors.secondaryText,
                ),
              ),
              const SizedBox(height: AppSpacing.space16),

              Wrap(
                spacing: AppSpacing.space8,
                runSpacing: AppSpacing.space8,
                children: availableCategories.map((cat) {
                  final isSelected = prefs.selectedCategories.contains(cat);
                  return FilterChip(
                    label: Text(cat),
                    selected: isSelected,
                    onSelected: (_) => notifier.toggleCategory(cat),
                    selectedColor: AppColors.primaryGreen,
                    backgroundColor: Colors.white,
                    showCheckmark: isSelected,
                    checkmarkColor: Colors.white,
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : AppColors.darkGreen,
                      fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                      fontSize: 13.5,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                      side: BorderSide(
                        color: isSelected
                            ? AppColors.primaryGreen
                            : AppColors.secondaryText.withValues(alpha: 0.2),
                      ),
                    ),
                  );
                }).toList(),
              ),

              const SizedBox(height: AppSpacing.space32),

              Text(
                'Plant Parent Experience Level',
                style: AppTextStyles.bodyLarge.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.darkGreen,
                ),
              ),
              const SizedBox(height: AppSpacing.space6),
              Text(
                'We tailor recommendations and reminder frequencies to your confidence.',
                style: AppTextStyles.caption.copyWith(
                  color: AppColors.secondaryText,
                ),
              ),
              const SizedBox(height: AppSpacing.space16),

              Row(
                children: [
                  Expanded(
                    child: _LevelCard(
                      title: 'Beginner',
                      subtitle: 'New to houseplants & looking for easy guidance',
                      isSelected: prefs.experienceLevel == 'Beginner',
                      icon: Icons.spoke_rounded,
                      onTap: () => notifier.setExperienceLevel('Beginner'),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.space12),
                  Expanded(
                    child: _LevelCard(
                      title: 'Experienced',
                      subtitle: 'Seasoned green thumb managing rare species',
                      isSelected: prefs.experienceLevel == 'Experienced',
                      icon: Icons.psychology_rounded,
                      onTap: () => notifier.setExperienceLevel('Experienced'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LevelCard extends StatelessWidget {
  const _LevelCard({
    required this.title,
    required this.subtitle,
    required this.isSelected,
    required this.icon,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final bool isSelected;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16.0),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(AppSpacing.space16),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primaryGreen.withValues(alpha: 0.08)
              : Colors.white,
          borderRadius: BorderRadius.circular(16.0),
          border: Border.all(
            color: isSelected ? AppColors.primaryGreen : AppColors.secondaryText.withValues(alpha: 0.2),
            width: isSelected ? 2.0 : 1.0,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              icon,
              color: isSelected ? AppColors.primaryGreen : AppColors.secondaryText,
              size: 26,
            ),
            const SizedBox(height: AppSpacing.space12),
            Text(
              title,
              style: AppTextStyles.bodyMedium.copyWith(
                fontWeight: FontWeight.w700,
                color: isSelected ? AppColors.primaryGreen : AppColors.darkGreen,
              ),
            ),
            const SizedBox(height: AppSpacing.space4),
            Text(
              subtitle,
              style: AppTextStyles.caption.copyWith(
                color: AppColors.secondaryText,
                fontSize: 11.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
