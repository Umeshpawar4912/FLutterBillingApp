import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/custom_text_field.dart';

class BusinessInfoTab extends StatelessWidget {
  final TextEditingController gstController;
  final TextEditingController panController;
  final VoidCallback onBillingAddressTap;

  const BusinessInfoTab({
    super.key,
    required this.gstController,
    required this.panController,
    required this.onBillingAddressTap,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: AppTheme.screenPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // GST Number
          Text('GST Number', style: AppTextStyles.labelMedium),
          const SizedBox(height: AppTheme.spacingXS),
          CustomTextField(
            hintText: 'Ex: 24AAACC1206D1ZM',
            controller: gstController,
            onChanged: (value) {
              // Validate GST format
            },
          ),
          const SizedBox(height: AppTheme.spacingMD),
          
          // PAN Number
          Text('PAN Number', style: AppTextStyles.labelMedium),
          const SizedBox(height: AppTheme.spacingXS),
          CustomTextField(
            hintText: 'Ex: AAACC1206D',
            controller: panController,
          ),
          const SizedBox(height: AppTheme.spacingMD),
          
          // Billing Address
          ListTile(
            leading: const Icon(Icons.business, color: AppColors.primaryColor),
            title: Text('Billing Address', style: AppTextStyles.bodyLarge),
            trailing: const Icon(Icons.chevron_right, color: AppColors.primaryColor),
            onTap: onBillingAddressTap,
            contentPadding: EdgeInsets.zero,
          ),
        ],
      ),
    );
  }
}
