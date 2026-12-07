import 'package:flutter/material.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../domain/entities/care_task_entity.dart';
import 'care_task_card.dart';

/// Section rendering scheduled tasks due for today's care checklist.
class TodaysCareSection extends StatelessWidget {
  const TodaysCareSection({
    super.key,
    required this.tasks,
    required this.onToggleTask,
  });

  final List<CareTaskEntity> tasks;
  final ValueChanged<String> onToggleTask;

  @override
  Widget build(BuildContext context) {
    final pendingCount = tasks.where((t) => !t.isCompleted).length;

    return Padding(
      padding: AppSpacing.screenPaddingHorizontal,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "Today's Care",
                style: AppTextStyles.sectionTitle.copyWith(
                  color: AppColors.darkGreen,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10.0,
                  vertical: 4.0,
                ),
                decoration: BoxDecoration(
                  color: pendingCount > 0
                      ? AppColors.primaryGreen.withValues(alpha: 0.12)
                      : AppColors.sageGreen,
                  borderRadius: BorderRadius.circular(12.0),
                ),
                child: Text(
                  pendingCount > 0
                      ? '$pendingCount pending'
                      : 'All done',
                  style: AppTextStyles.caption.copyWith(
                    color: AppColors.primaryGreen,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.space16),

          if (tasks.isEmpty)
            Container(
              padding: const EdgeInsets.all(AppSpacing.space16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: AppSpacing.cardBorderRadius,
              ),
              child: const Center(
                child: Text(
                  'No care tasks scheduled for today!',
                  style: AppTextStyles.bodyMedium,
                ),
              ),
            )
          else
            ...tasks.map(
              (task) => CareTaskCard(
                task: task,
                onToggleDone: () => onToggleTask(task.id),
              ),
            ),
        ],
      ),
    );
  }
}
