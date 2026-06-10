import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';

class TransactionSummary extends StatelessWidget {
  final double subtotal;
  final double taxAmount;
  final double discountAmount;
  final double totalAmount;
  
  const TransactionSummary({
    Key? key,
    required this.subtotal,
    required this.taxAmount,
    required this.discountAmount,
    required this.totalAmount,
  }) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppTheme.spacingMD),
      decoration: BoxDecoration(
        color: AppColors.surfaceColor,
        borderRadius: BorderRadius.circular(AppTheme.radiusSM),
        border: Border.all(color: AppColors.borderColor),
      ),
      child: Column(
        children: [
          _buildSummaryRow('Subtotal', Formatters.formatCurrency(subtotal)),
          const SizedBox(height: AppTheme.spacingXS),
          _buildSummaryRow('Tax', Formatters.formatCurrency(taxAmount), isPositive: true),
          const SizedBox(height: AppTheme.spacingXS),
          if (discountAmount > 0) ...[
            _buildSummaryRow('Discount', '-${Formatters.formatCurrency(discountAmount)}', isNegative: true),
            const SizedBox(height: AppTheme.spacingXS),
          ],
          Divider(color: AppColors.borderColor),
          const SizedBox(height: AppTheme.spacingXS),
          _buildTotalRow('Total Amount', Formatters.formatCurrency(totalAmount)),
        ],
      ),
    );
  }
  
  Widget _buildSummaryRow(String label, String amount, {bool isPositive = false, bool isNegative = false}) {
    Color amountColor = AppColors.textPrimary;
    if (isPositive) amountColor = AppColors.successColor;
    if (isNegative) amountColor = AppColors.dangerColor;
    
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: AppTextStyles.bodyMedium),
        Text(
          amount,
          style: AppTextStyles.bodyMedium.copyWith(
            color: amountColor,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
  
  Widget _buildTotalRow(String label, String amount) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: AppTextStyles.titleMedium),
        Text(
          amount,
          style: AppTextStyles.amountLarge.copyWith(
            color: AppColors.primaryColor,
          ),
        ),
      ],
    );
  }
}
