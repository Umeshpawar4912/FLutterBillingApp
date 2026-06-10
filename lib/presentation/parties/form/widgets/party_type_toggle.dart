import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../domain/entities/party.dart';

class PartyTypeToggle extends StatelessWidget {
  final PartyType partyType;
  final Function(PartyType) onTypeChanged;

  const PartyTypeToggle({
    super.key,
    required this.partyType,
    required this.onTypeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () => onTypeChanged(PartyType.customer),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                color: partyType == PartyType.customer
                    ? AppColors.surfaceColor
                    : const Color(0xFFF3F4F6),
                borderRadius: BorderRadius.circular(20),
                border: partyType == PartyType.customer
                    ? Border.all(color: AppColors.primaryColor, width: 1.5)
                    : null,
              ),
              child: Center(
                child: Text(
                  'Customer',
                  style: TextStyle(
                    color: partyType == PartyType.customer
                        ? AppColors.primaryColor
                        : AppColors.textSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: GestureDetector(
            onTap: () => onTypeChanged(PartyType.supplier),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                color: partyType == PartyType.supplier
                    ? AppColors.surfaceColor
                    : const Color(0xFFF3F4F6),
                borderRadius: BorderRadius.circular(20),
                border: partyType == PartyType.supplier
                    ? Border.all(color: AppColors.primaryColor, width: 1.5)
                    : null,
              ),
              child: Center(
                child: Text(
                  'Supplier',
                  style: TextStyle(
                    color: partyType == PartyType.supplier
                        ? AppColors.primaryColor
                        : AppColors.textSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
