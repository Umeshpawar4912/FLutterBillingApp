import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../utils/formatters.dart';

class AmountText extends StatelessWidget {
  final double amount;
  final TextStyle? style;
  final Color? color;
  final bool showSymbol;
  final int decimalDigits;

  const AmountText({
    super.key,
    required this.amount,
    this.style,
    this.color,
    this.showSymbol = true,
    this.decimalDigits = 2,
  });

  @override
  Widget build(BuildContext context) {
    final formattedAmount = Formatters.formatCurrency(amount);

    return Text(
      formattedAmount,
      style: style ??
          AppTextStyles.amountMedium.copyWith(
            color: color ?? AppColors.textPrimary,
          ),
    );
  }
}

class AmountWithBadge extends StatelessWidget {
  final double amount;
  final bool isPositive;
  final String? label;

  const AmountWithBadge({
    super.key,
    required this.amount,
    required this.isPositive,
    this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        AmountText(
          amount: amount,
          style: AppTextStyles.amountMedium.copyWith(
            color: isPositive ? AppColors.successColor : AppColors.dangerColor,
          ),
        ),
        if (label != null) ...[
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: isPositive ? AppColors.successBg : AppColors.dangerBg,
              borderRadius: BorderRadius.circular(AppTheme.radiusXS),
              border: Border.all(
                color: isPositive ? AppColors.successColor : AppColors.dangerColor,
                width: 1,
              ),
            ),
            child: Text(
              label!,
              style: TextStyle(
                color: isPositive ? AppColors.successColor : AppColors.dangerColor,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ],
    );
  }
}
