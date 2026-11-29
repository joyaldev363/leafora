import 'package:flutter/material.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../domain/entities/discover_category_entity.dart';
import 'discover_category_card.dart';

/// Horizontally scrollable category selector row.
class DiscoverCategoryList extends StatelessWidget {
  const DiscoverCategoryList({
    super.key,
    required this.categories,
    required this.selectedCategory,
    required this.onSelectCategory,
  });

  final List<DiscoverCategoryEntity> categories;
  final String selectedCategory;
  final ValueChanged<String> onSelectCategory;

  @override
  Widget build(BuildContext context) {
    if (categories.isEmpty) return const SizedBox.shrink();

    return SizedBox(
      height: 44.0,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.screenPadding,
        ),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final cat = categories[index];
          final isSelected =
              selectedCategory.toLowerCase() == cat.name.toLowerCase();

          return Padding(
            padding: const EdgeInsets.only(right: AppSpacing.space8),
            child: DiscoverCategoryCard(
              category: cat,
              isSelected: isSelected,
              onTap: () => onSelectCategory(cat.name),
            ),
          );
        },
      ),
    );
  }
}
