import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/custom_text_field.dart';

class OtherDetailsTab extends StatelessWidget {
  final TextEditingController contactPersonNameController;
  final TextEditingController contactPersonPhoneController;
  final TextEditingController contactPersonEmailController;

  const OtherDetailsTab({
    super.key,
    required this.contactPersonNameController,
    required this.contactPersonPhoneController,
    required this.contactPersonEmailController,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: AppTheme.screenPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Party Category
          Text('Party Category', style: AppTextStyles.labelMedium),
          const SizedBox(height: AppTheme.spacingSM),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppTheme.spacingMD,
              vertical: AppTheme.spacingSM,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFFF3F4F6),
              borderRadius: BorderRadius.circular(AppTheme.radiusFull),
            ),
            child: Row(
              children: [
                Text('Select Category', style: AppTextStyles.bodyMedium),
                const Spacer(),
                const Icon(Icons.keyboard_arrow_down, size: 20),
              ],
            ),
          ),
          const SizedBox(height: AppTheme.spacingMD),
          
          // Custom Fields
          Text('Custom Fields', style: AppTextStyles.labelMedium),
          const SizedBox(height: AppTheme.spacingSM),
          OutlinedButton(
            onPressed: () {},
            child: const Text(
              'Add Fields to Party',
              style: TextStyle(color: AppColors.primaryColor),
            ),
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: AppColors.borderColor),
              padding: const EdgeInsets.symmetric(
                horizontal: AppTheme.spacingMD,
                vertical: AppTheme.spacingSM,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppTheme.radiusSM),
              ),
            ),
          ),
          const SizedBox(height: AppTheme.spacingLG),
          
          // Contact Person Details Section
          Text('Contact Person Details', style: AppTextStyles.titleMedium),
          const SizedBox(height: AppTheme.spacingMD),
          
          // Contact Person Name
          Text('Contact Person Name', style: AppTextStyles.labelMedium),
          const SizedBox(height: AppTheme.spacingXS),
          CustomTextField(
            hintText: 'Ex: Ankit Mishra',
            controller: contactPersonNameController,
          ),
          const SizedBox(height: AppTheme.spacingMD),
          
          // Contact Person Phone
          Text('Contact Person Phone', style: AppTextStyles.labelMedium),
          const SizedBox(height: AppTheme.spacingXS),
          CustomTextField(
            hintText: 'Ex: 9876543210',
            controller: contactPersonPhoneController,
            keyboardType: TextInputType.phone,
          ),
          const SizedBox(height: AppTheme.spacingMD),
          
          // Contact Person Email
          Text('Contact Person Email', style: AppTextStyles.labelMedium),
          const SizedBox(height: AppTheme.spacingXS),
          CustomTextField(
            hintText: 'Ex: ankit@example.com',
            controller: contactPersonEmailController,
            keyboardType: TextInputType.emailAddress,
          ),
        ],
      ),
    );
  }
}
