import 'package:flutter/material.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../core/widgets/app_text_field.dart';

/// Form inputs and care schedule configuration for Step 3 of adding a plant.
class PlantDetailsForm extends StatelessWidget {
  const PlantDetailsForm({
    super.key,
    required this.nameController,
    required this.nicknameController,
    required this.selectedLocation,
    required this.selectedCategory,
    required this.wateringFrequency,
    required this.sunlightPreference,
    required this.fertilizerFrequency,
    required this.onLocationChanged,
    required this.onCategoryChanged,
    required this.onWateringChanged,
    required this.onSunlightChanged,
    required this.onFertilizerChanged,
  });

  final TextEditingController nameController;
  final TextEditingController nicknameController;
  final String selectedLocation;
  final String selectedCategory;
  final String wateringFrequency;
  final String sunlightPreference;
  final String fertilizerFrequency;

  final ValueChanged<String> onLocationChanged;
  final ValueChanged<String> onCategoryChanged;
  final ValueChanged<String> onWateringChanged;
  final ValueChanged<String> onSunlightChanged;
  final ValueChanged<String> onFertilizerChanged;

  static const List<String> locations = [
    'Living Room',
    'Bedroom',
    'Balcony',
    'Office',
    'Kitchen',
    'Garden',
  ];

  static const List<String> categories = [
    'Indoor',
    'Outdoor',
    'Low Maintenance',
  ];

  static const List<String> wateringOptions = [
    'Every 3 days',
    'Every 5 days',
    'Every 7 days',
    'Every 10 days',
    'Every 14 days',
  ];

  static const List<String> sunlightOptions = [
    'Direct sunlight',
    'Bright, indirect',
    'Low to medium',
    'Any light',
  ];

  static const List<String> fertilizerOptions = [
    'Every 14 days',
    'Every 30 days',
    'Every 45 days',
    'Every 60 days',
  ];

  Widget _buildDropdown({
    required String label,
    required String value,
    required List<String> items,
    required ValueChanged<String> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.bodyMedium.copyWith(
            fontWeight: FontWeight.w600,
            color: AppColors.mainText,
          ),
        ),
        const SizedBox(height: AppSpacing.space8),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12.0),
            border: Border.all(
              color: AppColors.secondaryText.withValues(alpha: 0.25),
            ),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: items.contains(value) ? value : items.first,
              isExpanded: true,
              items: items.map((opt) {
                return DropdownMenuItem(
                  value: opt,
                  child: Text(
                    opt,
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.mainText,
                    ),
                  ),
                );
              }).toList(),
              onChanged: (val) {
                if (val != null) onChanged(val);
              },
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppTextField(
          controller: nameController,
          label: 'Plant Name *',
          hintText: 'e.g. Monstera',
          prefixIcon: const Icon(
            Icons.local_florist_outlined,
            color: AppColors.secondaryText,
          ),
        ),
        const SizedBox(height: AppSpacing.space16),

        AppTextField(
          controller: nicknameController,
          label: 'Nickname (Optional)',
          hintText: 'e.g. My Monstera',
          prefixIcon: const Icon(
            Icons.favorite_outline_rounded,
            color: AppColors.secondaryText,
          ),
        ),
        const SizedBox(height: AppSpacing.space16),

        _buildDropdown(
          label: 'Location',
          value: selectedLocation,
          items: locations,
          onChanged: onLocationChanged,
        ),
        const SizedBox(height: AppSpacing.space16),

        _buildDropdown(
          label: 'Category',
          value: selectedCategory,
          items: categories,
          onChanged: onCategoryChanged,
        ),
        const SizedBox(height: AppSpacing.space24),

        // Care Schedule Divider & Title
        Text(
          'Care Schedule Settings',
          style: AppTextStyles.sectionTitle.copyWith(
            color: AppColors.darkGreen,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: AppSpacing.space12),

        _buildDropdown(
          label: 'Watering Frequency',
          value: wateringFrequency,
          items: wateringOptions,
          onChanged: onWateringChanged,
        ),
        const SizedBox(height: AppSpacing.space12),

        _buildDropdown(
          label: 'Sunlight Preference',
          value: sunlightPreference,
          items: sunlightOptions,
          onChanged: onSunlightChanged,
        ),
        const SizedBox(height: AppSpacing.space12),

        _buildDropdown(
          label: 'Fertilizer Frequency',
          value: fertilizerFrequency,
          items: fertilizerOptions,
          onChanged: onFertilizerChanged,
        ),
      ],
    );
  }
}
