import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_theme.dart';

class OtherTab extends StatelessWidget {
  const OtherTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: AppTheme.screenPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Party Wise Prices (Placeholder)
          Text('Party Wise Prices', style: AppTextStyles.titleMedium),
          const SizedBox(height: AppTheme.spacingSM),
          Container(
            padding: const EdgeInsets.all(AppTheme.spacingLG),
            decoration: BoxDecoration(
              color: const Color(0xFFF3F4F6),
              borderRadius: BorderRadius.circular(AppTheme.radiusSM),
            ),
            child: Center(
              child: Column(
                children: [
                  Icon(Icons.people_outline, size: 48, color: AppColors.textSecondary),
                  const SizedBox(height: AppTheme.spacingSM),
                  Text(
                    'Set different prices for different parties',
                    style: AppTextStyles.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppTheme.spacingMD),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      'Add Party Wise Prices',
                      style: AppTextStyles.buttonMedium.copyWith(
                        color: AppColors.primaryColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppTheme.spacingLG),
          
          // Additional Options
          Text('Additional Options', style: AppTextStyles.titleMedium),
          const SizedBox(height: AppTheme.spacingMD),
          
          // Track Inventory
          Row(
            children: [
              const Icon(Icons.inventory_2_outlined, color: AppColors.primaryColor),
              const SizedBox(width: AppTheme.spacingSM),
              Text('Track Inventory', style: AppTextStyles.bodyLarge),
              const Spacer(),
              Switch(
                value: true,
                onChanged: (value) {},
                activeColor: AppColors.primaryColor,
              ),
            ],
          ),
          const SizedBox(height: AppTheme.spacingMD),
          
          // Allow Negative Stock
          Row(
            children: [
              const Icon(Icons.remove_shopping_cart, color: AppColors.primaryColor),
              const SizedBox(width: AppTheme.spacingSM),
              Text('Allow Negative Stock', style: AppTextStyles.bodyLarge),
              const Spacer(),
              Switch(
                value: false,
                onChanged: (value) {},
                activeColor: AppColors.primaryColor,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
