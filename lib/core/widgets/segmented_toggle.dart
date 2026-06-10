import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';

class SegmentedToggle extends StatelessWidget {
  final List<String> options;
  final int selectedIndex;
  final ValueChanged<int> onSelectionChanged;

  const SegmentedToggle({
    super.key,
    required this.options,
    required this.selectedIndex,
    required this.onSelectionChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.dividerColor,
        borderRadius: BorderRadius.circular(AppTheme.radiusFull),
      ),
      padding: const EdgeInsets.all(2),
      child: Row(
        children: List.generate(options.length, (index) {
          final isSelected = index == selectedIndex;
          return Expanded(
            child: GestureDetector(
              onTap: () => onSelectionChanged(index),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppTheme.spacingMD,
                  vertical: AppTheme.spacingSM,
                ),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.surfaceColor : Colors.transparent,
                  borderRadius: BorderRadius.circular(AppTheme.radiusFull),
                  border: isSelected
                      ? Border.all(color: AppColors.primaryColor, width: 1.5)
                      : null,
                  boxShadow: isSelected ? AppTheme.cardShadow : null,
                ),
                child: Center(
                  child: Text(
                    options[index],
                    style: AppTextStyles.buttonMedium.copyWith(
                      color: isSelected
                          ? AppColors.primaryColor
                          : AppColors.textSecondary,
                    ),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
