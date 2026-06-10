import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_theme.dart';

class ItemSelector extends StatelessWidget {
  final Function(Map<String, dynamic>) onItemAdded;
  
  const ItemSelector({
    Key? key,
    required this.onItemAdded,
  }) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Add Items', style: AppTextStyles.titleMedium),
        const SizedBox(height: AppTheme.spacingSM),
        InkWell(
          onTap: () async {
            // Navigate to item selection screen
            final result = await Navigator.pushNamed(context, 'select-item');
            if (result != null && result is Map<String, dynamic>) {
              onItemAdded(result);
            }
          },
          child: Container(
            padding: const EdgeInsets.all(AppTheme.spacingMD),
            decoration: BoxDecoration(
              color: AppColors.surfaceColor,
              borderRadius: BorderRadius.circular(AppTheme.radiusSM),
              border: Border.all(color: AppColors.borderColor, style: BorderStyle.solid),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.add_circle_outline, color: AppColors.primaryColor),
                const SizedBox(width: AppTheme.spacingSM),
                Text('Select Item', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.primaryColor)),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
