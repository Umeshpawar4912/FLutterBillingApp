import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/custom_text_field.dart';

class PricingTab extends StatelessWidget {
  final TextEditingController unitController;
  final TextEditingController salesPriceController;
  final TextEditingController purchasePriceController;
  final TextEditingController mrpController;
  final TextEditingController wholesalePriceController;
  final TextEditingController minWholesaleQtyController;
  final TextEditingController hsnController;
  final TextEditingController discountController;
  final String gstRate;
  final Function(String) onGstRateChanged;

  const PricingTab({
    super.key,
    required this.unitController,
    required this.salesPriceController,
    required this.purchasePriceController,
    required this.mrpController,
    required this.wholesalePriceController,
    required this.minWholesaleQtyController,
    required this.hsnController,
    required this.discountController,
    required this.gstRate,
    required this.onGstRateChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: AppTheme.screenPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Unit
          Text('Unit', style: AppTextStyles.labelMedium),
          const SizedBox(height: AppTheme.spacingXS),
          CustomTextField(
            hintText: 'PCS',
            controller: unitController,
          ),
          const SizedBox(height: AppTheme.spacingMD),
          
          // Sales Price
          Text('Sales Price', style: AppTextStyles.labelMedium),
          const SizedBox(height: AppTheme.spacingXS),
          Row(
            children: [
              Expanded(
                flex: 2,
                child: CustomTextField(
                  hintText: '130',
                  prefix: '₹',
                  controller: salesPriceController,
                  keyboardType: TextInputType.number,
                ),
              ),
              const SizedBox(width: AppTheme.spacingMD),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppTheme.spacingMD,
                    vertical: AppTheme.spacingSM,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF3F4F6),
                    borderRadius: BorderRadius.circular(AppTheme.radiusSM),
                  ),
                  child: Row(
                    children: [
                      Text('Without Tax', style: AppTextStyles.bodyMedium),
                      const Spacer(),
                      const Icon(Icons.keyboard_arrow_down, size: 20),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppTheme.spacingMD),
          
          // Purchase Price
          Text('Purchase Price', style: AppTextStyles.labelMedium),
          const SizedBox(height: AppTheme.spacingXS),
          Row(
            children: [
              Expanded(
                flex: 2,
                child: CustomTextField(
                  hintText: '115',
                  prefix: '₹',
                  controller: purchasePriceController,
                  keyboardType: TextInputType.number,
                ),
              ),
              const SizedBox(width: AppTheme.spacingMD),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppTheme.spacingMD,
                    vertical: AppTheme.spacingSM,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF3F4F6),
                    borderRadius: BorderRadius.circular(AppTheme.radiusSM),
                  ),
                  child: Row(
                    children: [
                      Text('Without Tax', style: AppTextStyles.bodyMedium),
                      const Spacer(),
                      const Icon(Icons.keyboard_arrow_down, size: 20),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppTheme.spacingMD),
          
          // MRP
          Text('MRP', style: AppTextStyles.labelMedium),
          const SizedBox(height: AppTheme.spacingXS),
          CustomTextField(
            hintText: '149',
            prefix: '₹',
            suffix: '/PCS',
            controller: mrpController,
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: AppTheme.spacingMD),
          
          // Wholesale Price & Min Qty
          Row(
            children: [
              Expanded(
                child: CustomTextField(
                  hintText: '120',
                  prefix: '₹',
                  suffix: '/PCS',
                  controller: wholesalePriceController,
                  keyboardType: TextInputType.number,
                ),
              ),
              const SizedBox(width: AppTheme.spacingSM),
              const Icon(Icons.swap_horiz, color: AppColors.textSecondary),
              const SizedBox(width: AppTheme.spacingSM),
              Expanded(
                child: CustomTextField(
                  hintText: 'None',
                  controller: minWholesaleQtyController,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppTheme.spacingMD),
          
          // Info Box
          Container(
            padding: const EdgeInsets.all(AppTheme.spacingMD),
            decoration: BoxDecoration(
              color: const Color(0xFFF3F4F6),
              borderRadius: BorderRadius.circular(AppTheme.radiusSM),
            ),
            child: Row(
              children: [
                const Icon(Icons.info_outline, size: 20, color: AppColors.textSecondary),
                const SizedBox(width: AppTheme.spacingSM),
                Expanded(
                  child: Text(
                    'Items will be billed at wholesale price if it is greater than or equal to 0 units.',
                    style: AppTextStyles.bodyMedium,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppTheme.spacingMD),
          
          // GST
          Text('GST', style: AppTextStyles.labelMedium),
          const SizedBox(height: AppTheme.spacingXS),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppTheme.spacingMD,
              vertical: AppTheme.spacingSM,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFFF3F4F6),
              borderRadius: BorderRadius.circular(AppTheme.radiusSM),
            ),
            child: DropdownButton<String>(
              value: gstRate,
              isExpanded: true,
              underline: const SizedBox(),
              items: ['None', '0%', '5%', '12%', '18%', '28%']
                  .map((rate) => DropdownMenuItem(
                        value: rate,
                        child: Text(rate),
                      ))
                  .toList(),
              onChanged: (value) {
                if (value != null) onGstRateChanged(value);
              },
            ),
          ),
          const SizedBox(height: AppTheme.spacingMD),
          
          // HSN
          Text('HSN', style: AppTextStyles.labelMedium),
          const SizedBox(height: AppTheme.spacingXS),
          CustomTextField(
            hintText: 'Ex: 6704',
            controller: hsnController,
            suffixIcon: Icons.search,
          ),
          const SizedBox(height: AppTheme.spacingMD),
          
          // Discount
          Text('Discount on Sales Price', style: AppTextStyles.labelMedium),
          const SizedBox(height: AppTheme.spacingXS),
          CustomTextField(
            hintText: '10',
            suffix: '%',
            controller: discountController,
            keyboardType: TextInputType.number,
          ),
        ],
      ),
    );
  }
}
