import 'package:flutter/material.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';

/// Dropdown selector for standardized IANA timezones.
class TimezoneDropdown extends StatelessWidget {
  const TimezoneDropdown({
    super.key,
    required this.selectedTimezone,
    required this.onChanged,
  });

  final String selectedTimezone;
  final ValueChanged<String> onChanged;

  static const List<String> timezones = [
    'Asia/Kolkata',
    'Asia/Dubai',
    'Asia/Singapore',
    'Asia/Tokyo',
    'Europe/London',
    'Europe/Paris',
    'Europe/Berlin',
    'America/New_York',
    'America/Chicago',
    'America/Denver',
    'America/Los_Angeles',
    'Australia/Sydney',
    'UTC',
  ];

  @override
  Widget build(BuildContext context) {
    final effectiveValue =
        timezones.contains(selectedTimezone) ? selectedTimezone : timezones.first;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Time Zone',
          style: AppTextStyles.bodyMedium.copyWith(
            fontWeight: FontWeight.w700,
            color: AppColors.darkGreen,
            fontSize: 13.5,
          ),
        ),
        const SizedBox(height: AppSpacing.space8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.space16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12.0),
            border: Border.all(
              color: AppColors.secondaryText.withValues(alpha: 0.2),
              width: 1.0,
            ),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: effectiveValue,
              isExpanded: true,
              icon: const Icon(
                Icons.keyboard_arrow_down_rounded,
                color: AppColors.primaryGreen,
              ),
              items: timezones.map((tz) {
                return DropdownMenuItem(
                  value: tz,
                  child: Text(
                    tz,
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.mainText,
                    ),
                  ),
                );
              }).toList(),
              onChanged: (val) {
                if (val != null) {
                  onChanged(val);
                }
              },
            ),
          ),
        ),
      ],
    );
  }
}
