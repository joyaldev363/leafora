import 'package:flutter/material.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';

/// Interactive discovery search bar with search and clear icons.
class DiscoverSearchBar extends StatefulWidget {
  const DiscoverSearchBar({
    super.key,
    required this.onChanged,
    required this.onClear,
    this.initialQuery = '',
  });

  final ValueChanged<String> onChanged;
  final VoidCallback onClear;
  final String initialQuery;

  @override
  State<DiscoverSearchBar> createState() => _DiscoverSearchBarState();
}

class _DiscoverSearchBarState extends State<DiscoverSearchBar> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialQuery);
  }

  @override
  void didUpdateWidget(covariant DiscoverSearchBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialQuery != oldWidget.initialQuery &&
        widget.initialQuery != _controller.text) {
      _controller.text = widget.initialQuery;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppSpacing.screenPaddingHorizontal,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.0),
          border: Border.all(
            color: AppColors.secondaryText.withValues(alpha: 0.15),
            width: 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: TextField(
          controller: _controller,
          onChanged: (val) {
            setState(() {});
            widget.onChanged(val);
          },
          style: AppTextStyles.bodyMedium.copyWith(
            color: AppColors.mainText,
          ),
          decoration: InputDecoration(
            hintText: 'Search plants, guides and tips...',
            hintStyle: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.secondaryText.withValues(alpha: 0.8),
              fontSize: 14.0,
            ),
            prefixIcon: const Icon(
              Icons.search_rounded,
              color: AppColors.primaryGreen,
              size: 22.0,
            ),
            suffixIcon: _controller.text.isNotEmpty
                ? IconButton(
                    icon: const Icon(
                      Icons.cancel_rounded,
                      color: AppColors.secondaryText,
                      size: 20.0,
                    ),
                    onPressed: () {
                      _controller.clear();
                      setState(() {});
                      widget.onClear();
                    },
                  )
                : null,
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.space16,
              vertical: 14.0,
            ),
          ),
        ),
      ),
    );
  }
}
