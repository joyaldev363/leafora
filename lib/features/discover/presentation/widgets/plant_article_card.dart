import 'package:flutter/material.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../domain/entities/plant_article_entity.dart';
import 'bookmark_button.dart';

/// Card widget presenting a botanical education article.
class PlantArticleCard extends StatelessWidget {
  const PlantArticleCard({
    super.key,
    required this.article,
    required this.onTap,
    required this.onToggleBookmark,
  });

  final PlantArticleEntity article;
  final VoidCallback onTap;
  final VoidCallback onToggleBookmark;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16.0),
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.space12),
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
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Article Cover Image
            ClipRRect(
              borderRadius: BorderRadius.circular(12.0),
              child: Image.network(
                article.coverImageUrl,
                width: 96.0,
                height: 96.0,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  width: 96.0,
                  height: 96.0,
                  color: AppColors.sageGreen,
                  child: const Center(
                    child: Icon(
                      Icons.article_outlined,
                      color: AppColors.primaryGreen,
                      size: 32,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.space12),

            // Content Column
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8.0,
                          vertical: 3.0,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.sageGreen.withValues(alpha: 0.6),
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        child: Text(
                          article.category,
                          style: const TextStyle(
                            fontSize: 11.0,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primaryGreen,
                          ),
                        ),
                      ),
                      BookmarkButton(
                        isBookmarked: article.isBookmarked,
                        onTap: onToggleBookmark,
                        size: 18.0,
                        padding: 5.0,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.space6),

                  Text(
                    article.title,
                    style: AppTextStyles.bodyMedium.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.darkGreen,
                      height: 1.25,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: AppSpacing.space8),

                  Row(
                    children: [
                      const Icon(
                        Icons.access_time_rounded,
                        size: 13.0,
                        color: AppColors.secondaryText,
                      ),
                      const SizedBox(width: 4.0),
                      Text(
                        article.readingTime,
                        style: AppTextStyles.caption.copyWith(
                          color: AppColors.secondaryText,
                          fontSize: 11.5,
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
    );
  }
}
