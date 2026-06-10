import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../../../core/widgets/segmented_toggle.dart';
import '../../../domain/entities/party.dart';

class CreditInfoTab extends StatelessWidget {
  final TextEditingController openingBalanceController;
  final TextEditingController creditLimitController;
  final BalanceType balanceType;
  final Function(BalanceType) onBalanceTypeChanged;

  const CreditInfoTab({
    super.key,
    required this.openingBalanceController,
    required this.creditLimitController,
    required this.balanceType,
    required this.onBalanceTypeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: AppTheme.screenPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Opening Balance
          Row(
            children: [
              Text('Opening Balance', style: AppTextStyles.labelMedium),
              const SizedBox(width: AppTheme.spacingXS),
              const Icon(Icons.info_outline, size: 14, color: AppColors.textSecondary),
            ],
          ),
          const SizedBox(height: AppTheme.spacingXS),
          Row(
            children: [
              Expanded(
                flex: 2,
                child: CustomTextField(
                  hintText: '0.0',
                  prefix: '₹',
                  controller: openingBalanceController,
                  keyboardType: TextInputType.number,
                ),
              ),
              const SizedBox(width: AppTheme.spacingMD),
              Expanded(
                child: Row(
                  children: [
                    Expanded(
                      child: SegmentedToggle(
                        label: 'I receive',
                        isSelected: balanceType == BalanceType.iReceive,
                        onTap: () => onBalanceTypeChanged(BalanceType.iReceive),
                      ),
                    ),
                    const SizedBox(width: AppTheme.spacingSM),
                    Expanded(
                      child: SegmentedToggle(
                        label: 'I pay',
                        isSelected: balanceType == BalanceType.iPay,
                        onTap: () => onBalanceTypeChanged(BalanceType.iPay),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppTheme.spacingMD),
          
          // Credit Period
          Row(
            children: [
              Text('Credit Period(Days)', style: AppTextStyles.labelMedium),
              const SizedBox(width: AppTheme.spacingXS),
              const Icon(Icons.info_outline, size: 14, color: AppColors.textSecondary),
            ],
          ),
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
            child: Row(
              children: [
                Text('7 Days', style: AppTextStyles.bodyMedium),
                const Spacer(),
                const Icon(Icons.keyboard_arrow_down, size: 20),
              ],
            ),
          ),
          const SizedBox(height: AppTheme.spacingMD),
          
          // Credit Limit
          Row(
            children: [
              Text('Credit Limit', style: AppTextStyles.labelMedium),
              const SizedBox(width: AppTheme.spacingXS),
              const Icon(Icons.info_outline, size: 14, color: AppColors.textSecondary),
            ],
          ),
          const SizedBox(height: AppTheme.spacingXS),
          CustomTextField(
            hintText: '500.0',
            prefix: '₹',
            controller: creditLimitController,
            keyboardType: TextInputType.number,
          ),
        ],
      ),
    );
  }
}
