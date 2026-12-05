import 'package:flutter/material.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../domain/entities/care_task_entity.dart';

/// Card rendering an individual daily plant care action with completion toggle.
class CareTaskCard extends StatelessWidget {
  const CareTaskCard({
    super.key,
    required this.task,
    required this.onToggleDone,
  });

  final CareTaskEntity task;
  final VoidCallback onToggleDone;

  IconData _resolveTaskIcon(String taskType) {
    switch (taskType.toLowerCase()) {
      case 'watering':
        return Icons.water_drop_rounded;
      case 'sunlight':
        return Icons.wb_sunny_rounded;
      case 'fertilizing':
        return Icons.grass_rounded;
      case 'misting':
        return Icons.cloud_queue_rounded;
      default:
        return Icons.eco_rounded;
    }
  }

  Color _resolveTaskIconColor(String taskType) {
    switch (taskType.toLowerCase()) {
      case 'watering':
        return const Color(0xFF2B78E4);
      case 'sunlight':
        return const Color(0xFFE59419);
      case 'fertilizing':
        return AppColors.primaryGreen;
      default:
        return AppColors.primaryGreen;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDone = task.isCompleted;

    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.space12),
      padding: const EdgeInsets.all(AppSpacing.space16),
      decoration: BoxDecoration(
        color: isDone ? AppColors.sageGreen.withValues(alpha: 0.35) : Colors.white,
        borderRadius: AppSpacing.cardBorderRadius,
        border: Border.all(
          color: isDone
              ? AppColors.primaryGreen.withValues(alpha: 0.2)
              : AppColors.secondaryText.withValues(alpha: 0.12),
          width: 1.0,
        ),
      ),
      child: Row(
        children: [
          // Plant / Care Icon Circle
          Container(
            width: 46.0,
            height: 46.0,
            decoration: BoxDecoration(
              color: isDone
                  ? AppColors.sageGreen
                  : _resolveTaskIconColor(task.taskType).withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12.0),
            ),
            child: Icon(
              isDone ? Icons.check_circle_rounded : _resolveTaskIcon(task.taskType),
              color: isDone
                  ? AppColors.primaryGreen
                  : _resolveTaskIconColor(task.taskType),
              size: 24.0,
            ),
          ),
          const SizedBox(width: AppSpacing.space16),

          // Plant Name and Task Description
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task.plantName,
                  style: AppTextStyles.bodyLarge.copyWith(
                    fontWeight: FontWeight.w600,
                    color: isDone ? AppColors.secondaryText : AppColors.mainText,
                    decoration: isDone ? TextDecoration.lineThrough : null,
                  ),
                ),
                const SizedBox(height: AppSpacing.space4),
                Text(
                  task.description,
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: isDone
                        ? AppColors.secondaryText.withValues(alpha: 0.7)
                        : AppColors.secondaryText,
                  ),
                ),
              ],
            ),
          ),

          // Mark Done Button
          OutlinedButton(
            onPressed: onToggleDone,
            style: OutlinedButton.styleFrom(
              backgroundColor: isDone ? AppColors.sageGreen : AppColors.primaryGreen,
              foregroundColor: isDone ? AppColors.primaryGreen : Colors.white,
              side: BorderSide(
                color: isDone ? AppColors.primaryGreen : Colors.transparent,
                width: 1.0,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 8.0),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.0),
              ),
              minimumSize: const Size(0, 36.0),
            ),
            child: Text(
              isDone ? 'Completed' : 'Mark Done',
              style: AppTextStyles.caption.copyWith(
                color: isDone ? AppColors.primaryGreen : Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
