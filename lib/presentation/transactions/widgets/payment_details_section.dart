import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/custom_text_field.dart';

class PaymentDetailsSection extends StatelessWidget {
  final double paidAmount;
  final double balanceAmount;
  final String paymentMode;
  final DateTime? dueDate;
  final TextEditingController notesController;
  final Function(double) onPaidAmountChanged;
  final Function(String) onPaymentModeChanged;
  final Function(DateTime) onDueDateChanged;
  
  const PaymentDetailsSection({
    Key? key,
    required this.paidAmount,
    required this.balanceAmount,
    required this.paymentMode,
    required this.dueDate,
    required this.notesController,
    required this.onPaidAmountChanged,
    required this.onPaymentModeChanged,
    required this.onDueDateChanged,
  }) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Payment Details', style: AppTextStyles.titleMedium),
        const SizedBox(height: AppTheme.spacingMD),
        
        // Paid Amount
        Text('Paid Amount', style: AppTextStyles.labelMedium),
        const SizedBox(height: AppTheme.spacingXS),
        CustomTextField(
          hintText: '0.0',
          prefix: '₹',
          keyboardType: TextInputType.number,
          onChanged: (value) {
            final amount = double.tryParse(value ?? '') ?? 0.0;
            onPaidAmountChanged(amount);
          },
        ),
        const SizedBox(height: AppTheme.spacingMD),
        
        // Balance Amount Display
        Container(
          padding: const EdgeInsets.all(AppTheme.spacingMD),
          decoration: BoxDecoration(
            color: balanceAmount > 0 ? AppColors.dangerBg : AppColors.successBg,
            borderRadius: BorderRadius.circular(AppTheme.radiusSM),
            border: Border.all(
              color: balanceAmount > 0 ? AppColors.dangerColor : AppColors.successColor,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                balanceAmount > 0 ? 'Balance to Collect' : 'Fully Paid',
                style: AppTextStyles.bodyMedium.copyWith(
                  color: balanceAmount > 0 ? AppColors.dangerColor : AppColors.successColor,
                ),
              ),
              Text(
                Formatters.formatCurrency(balanceAmount.abs()),
                style: AppTextStyles.amountLarge.copyWith(
                  color: balanceAmount > 0 ? AppColors.dangerColor : AppColors.successColor,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppTheme.spacingMD),
        
        // Payment Mode
        Text('Payment Mode', style: AppTextStyles.labelMedium),
        const SizedBox(height: AppTheme.spacingSM),
        Wrap(
          spacing: AppTheme.spacingSM,
          runSpacing: AppTheme.spacingSM,
          children: [
            _buildPaymentModeChip('Cash'),
            _buildPaymentModeChip('Bank'),
            _buildPaymentModeChip('UPI'),
            _buildPaymentModeChip('Cheque'),
          ],
        ),
        const SizedBox(height: AppTheme.spacingMD),
        
        // Due Date (if credit)
        if (balanceAmount > 0) ...[
          Text('Due Date', style: AppTextStyles.labelMedium),
          const SizedBox(height: AppTheme.spacingXS),
          InkWell(
            onTap: () => _selectDueDate(context),
            child: Container(
              padding: const EdgeInsets.all(AppTheme.spacingMD),
              decoration: BoxDecoration(
                color: AppColors.surfaceColor,
                borderRadius: BorderRadius.circular(AppTheme.radiusSM),
                border: Border.all(color: AppColors.borderColor),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    dueDate != null 
                        ? Formatters.formatDate(dueDate!) 
                        : 'Select Due Date',
                    style: dueDate != null 
                        ? AppTextStyles.bodyLarge 
                        : AppTextStyles.bodyMedium.copyWith(color: AppColors.textPlaceholder),
                  ),
                  Icon(Icons.calendar_today, size: 20, color: AppColors.primaryColor),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppTheme.spacingMD),
        ],
        
        // Notes
        Text('Notes (Optional)', style: AppTextStyles.labelMedium),
        const SizedBox(height: AppTheme.spacingXS),
        CustomTextField(
          controller: notesController,
          hintText: 'Add any additional notes',
          maxLines: 3,
        ),
      ],
    );
  }
  
  Widget _buildPaymentModeChip(String mode) {
    final isSelected = paymentMode.toLowerCase() == mode.toLowerCase();
    return GestureDetector(
      onTap: () => onPaymentModeChanged(mode),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacingMD, vertical: AppTheme.spacingSM),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryColor : AppColors.dividerColor,
          borderRadius: BorderRadius.circular(AppTheme.radiusFull),
          border: Border.all(
            color: isSelected ? AppColors.primaryColor : AppColors.borderColor,
          ),
        ),
        child: Text(
          mode,
          style: AppTextStyles.bodyMedium.copyWith(
            color: isSelected ? AppColors.surfaceColor : AppColors.textSecondary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
  
  Future<void> _selectDueDate(BuildContext context) async {
    final date = await showDatePicker(
      context: context,
      initialDate: dueDate ?? DateTime.now().add(const Duration(days: 7)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    
    if (date != null) {
      onDueDateChanged(date);
    }
  }
}
