import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';

class InfoBanner extends StatelessWidget {
  final String message;
  final IconData? icon;
  final Color? backgroundColor;
  final Color? textColor;
  final VoidCallback? onClose;
  final bool showClose;

  const InfoBanner({
    super.key,
    required this.message,
    this.icon,
    this.backgroundColor,
    this.textColor,
    this.onClose,
    this.showClose = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppTheme.spacingMD),
      decoration: BoxDecoration(
        color: backgroundColor ?? AppColors.infoBannerBg,
        borderRadius: BorderRadius.circular(AppTheme.radiusSM),
        border: Border.all(
          color: textColor ?? AppColors.warningOrange,
          width: 1,
        ),
      ),
      child: Row(
        children: [
          if (icon != null) ...[
            Icon(
              icon,
              color: textColor ?? AppColors.warningOrange,
              size: 20,
            ),
            const SizedBox(width: AppTheme.spacingSM),
          ],
          Expanded(
            child: Text(
              message,
              style: AppTextStyles.bodyMedium.copyWith(
                color: textColor ?? AppColors.warningOrange,
              ),
            ),
          ),
          if (showClose) ...[
            const SizedBox(width: AppTheme.spacingSM),
            GestureDetector(
              onTap: onClose,
              child: Icon(
                Icons.close,
                color: textColor ?? AppColors.warningOrange,
                size: 18,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
