import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/custom_text_field.dart';

class GstAutofillBanner extends StatelessWidget {
  final VoidCallback onAddPressed;
  final VoidCallback onDismiss;

  const GstAutofillBanner({
    super.key,
    required this.onAddPressed,
    required this.onDismiss,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppTheme.spacingMD),
      decoration: BoxDecoration(
        color: AppColors.infoBannerBg,
        borderRadius: BorderRadius.zero,
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              'Autofill party details with GST number',
              style: AppTextStyles.bodyMedium,
            ),
          ),
          OutlinedButton(
            onPressed: onAddPressed,
            child: const Text('Add', style: TextStyle(color: AppColors.primaryColor)),
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: AppColors.borderColor),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppTheme.radiusSM),
              ),
            ),
          ),
          const SizedBox(width: AppTheme.spacingSM),
          IconButton(
            icon: const Icon(Icons.close, size: 20),
            onPressed: onDismiss,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
        ],
      ),
    );
  }
}
