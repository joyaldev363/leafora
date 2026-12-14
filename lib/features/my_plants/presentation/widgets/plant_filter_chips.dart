import 'package:flutter/material.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';

/// Horizontally scrollable category filter chips for plant classification.
class PlantFilterChips extends StatelessWidget {
  const PlantFilterChips({
    super.key,
    required this.selectedCategory,
    required this.onSelectCategory,
  });

  final String selectedCategory;
  final ValueChanged<String> onSelectCategory;

  static const List<String> categories = [
    'All',
    'Indoor',
    'Outdoor',
    'Low Maintenance',
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 38.0,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.screenPadding,
        ),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected = selectedCategory.toLowerCase() == category.toLowerCase();

          return Padding(
            padding: const EdgeInsets.only(right: AppSpacing.space8),
            child: ChoiceChip(
              label: Text(category),
              selected: isSelected,
              onSelected: (_) => onSelectCategory(category),
              selectedColor: AppColors.primaryGreen,
              backgroundColor: Colors.white,
              showCheckmark: false,
              labelStyle: AppTextStyles.caption.copyWith(
                color: isSelected ? Colors.white : AppColors.secondaryText,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                fontSize: 13.0,
              ),
              side: BorderSide(
                color: isSelected
                    ? AppColors.primaryGreen
                    : AppColors.secondaryText.withValues(alpha: 0.2),
                width: 1.0,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20.0),
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.space12,
                vertical: AppSpacing.space8,
              ),
            ),
          );
        },
      ),
    );
  }
}
