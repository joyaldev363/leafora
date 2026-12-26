import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';

/// Screen offering botanical guidance, FAQs, and support resources.
class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  static const List<Map<String, String>> faqs = [
    {
      'q': 'How does Leafora calculate watering reminders?',
      'a':
          'Reminders are based on species specifications, room location, and seasonal climate conditions. You can also customize individual plant frequencies in the plant details screen.',
    },
    {
      'q': 'Can I identify plants offline without internet?',
      'a':
          'Leaf photo captures are queued offline and automatically analyzed as soon as network connectivity is restored.',
    },
    {
      'q': 'How do I mark a plant as watered?',
      'a':
          'You can tap "Water" directly on the Today\'s Care dashboard cards on the Home screen or within your individual Plant Details screen.',
    },
    {
      'q': 'Where are my plant photos stored?',
      'a':
          'Photos are securely uploaded to your personal Leafora Supabase storage sanctuary and cached locally on your device for fast offline viewing.',
    },
  ];

  @override
  Widget build(BuildContext context) {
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
          'Help & Support',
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
          physics: const BouncingScrollPhysics(),
          padding: AppSpacing.screenPaddingHorizontal,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: AppSpacing.space16),

              // Search or Quick Support Card
              Container(
                padding: const EdgeInsets.all(AppSpacing.space20),
                decoration: BoxDecoration(
                  color: AppColors.primaryGreen,
                  borderRadius: BorderRadius.circular(16.0),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.support_agent_rounded,
                      color: Colors.white,
                      size: 40,
                    ),
                    const SizedBox(width: AppSpacing.space16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Need botanical advice?',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Explore our plant doctor diagnostics or read frequently asked questions below.',
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.85),
                              fontSize: 12.5,
                              height: 1.3,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppSpacing.space24),

              Text(
                'Frequently Asked Questions',
                style: AppTextStyles.bodyLarge.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.darkGreen,
                ),
              ),
              const SizedBox(height: AppSpacing.space12),

              ...faqs.map((faq) => Container(
                    margin: const EdgeInsets.only(bottom: AppSpacing.space12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14.0),
                      border: Border.all(
                        color: AppColors.secondaryText.withValues(alpha: 0.12),
                        width: 1.0,
                      ),
                    ),
                    child: ExpansionTile(
                      shape: const Border(),
                      iconColor: AppColors.primaryGreen,
                      collapsedIconColor: AppColors.secondaryText,
                      title: Text(
                        faq['q']!,
                        style: AppTextStyles.bodyMedium.copyWith(
                          fontWeight: FontWeight.w700,
                          color: AppColors.darkGreen,
                          fontSize: 14.0,
                        ),
                      ),
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(
                            left: AppSpacing.space16,
                            right: AppSpacing.space16,
                            bottom: AppSpacing.space16,
                          ),
                          child: Text(
                            faq['a']!,
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: AppColors.mainText,
                              height: 1.45,
                              fontSize: 13.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  )),

              const SizedBox(height: AppSpacing.space32),
            ],
          ),
        ),
      ),
    );
  }
}
