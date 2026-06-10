import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/custom_text_field.dart';

class StockTab extends StatelessWidget {
  final TextEditingController openingStockController;
  final TextEditingController itemCodeController;
  final bool lowStockAlertEnabled;
  final Function(bool) onLowStockAlertToggled;

  const StockTab({
    super.key,
    required this.openingStockController,
    required this.itemCodeController,
    required this.lowStockAlertEnabled,
    required this.onLowStockAlertToggled,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: AppTheme.screenPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Opening Stock & Date
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Opening Stock', style: AppTextStyles.labelMedium),
                    const SizedBox(height: AppTheme.spacingXS),
                    CustomTextField(
                      hintText: 'Ex: 35',
                      suffixText: '/PCS',
                      controller: openingStockController,
                      keyboardType: TextInputType.number,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppTheme.spacingMD),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('As of Date', style: AppTextStyles.labelMedium),
                    const SizedBox(height: AppTheme.spacingXS),
                    CustomTextField(
                      hintText: '10 Jun 2026',
                      suffixIcon: Icons.calendar_today,
                      readOnly: true,
                      onTap: () async {
                        // Show date picker
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppTheme.spacingMD),
          
          // Item Code
          Text('Item Code', style: AppTextStyles.labelMedium),
          const SizedBox(height: AppTheme.spacingXS),
          CustomTextField(
            hintText: 'Ex: 1189993849345',
            controller: itemCodeController,
          ),
          const SizedBox(height: AppTheme.spacingMD),
          
          // Barcode Buttons
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    // Generate barcode
                  },
                  icon: const Icon(Icons.qr_code, color: AppColors.primaryColor),
                  label: Text(
                    'Generate Barcode',
                    style: AppTextStyles.buttonMedium.copyWith(
                      color: AppColors.primaryColor,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: AppColors.borderColor),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppTheme.radiusSM),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: AppTheme.spacingSM),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    // Scan barcode
                  },
                  icon: const Icon(Icons.qr_code_scanner, color: AppColors.primaryColor),
                  label: Text(
                    'Scan Barcode',
                    style: AppTextStyles.buttonMedium.copyWith(
                      color: AppColors.primaryColor,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: AppColors.borderColor),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppTheme.radiusSM),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppTheme.spacingMD),
          
          // Low Stock Alert
          Row(
            children: [
              const Icon(Icons.notifications_none, color: AppColors.primaryColor),
              const SizedBox(width: AppTheme.spacingSM),
              Text('Low stock alert', style: AppTextStyles.bodyLarge),
              const Spacer(),
              Switch(
                value: lowStockAlertEnabled,
                onChanged: onLowStockAlertToggled,
                activeColor: AppColors.primaryColor,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
