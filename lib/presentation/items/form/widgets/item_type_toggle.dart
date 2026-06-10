import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../domain/entities/item.dart';

class ItemTypeToggle extends StatelessWidget {
  final ItemType itemType;
  final Function(ItemType) onTypeChanged;

  const ItemTypeToggle({
    super.key,
    required this.itemType,
    required this.onTypeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () => onTypeChanged(ItemType.product),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                color: itemType == ItemType.product
                    ? AppColors.surfaceColor
                    : const Color(0xFFF3F4F6),
                borderRadius: BorderRadius.circular(20),
                border: itemType == ItemType.product
                    ? Border.all(color: AppColors.primaryColor, width: 1.5)
                    : null,
              ),
              child: Center(
                child: Text(
                  'Product',
                  style: TextStyle(
                    color: itemType == ItemType.product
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
            onTap: () => onTypeChanged(ItemType.service),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                color: itemType == ItemType.service
                    ? AppColors.surfaceColor
                    : const Color(0xFFF3F4F6),
                borderRadius: BorderRadius.circular(20),
                border: itemType == ItemType.service
                    ? Border.all(color: AppColors.primaryColor, width: 1.5)
                    : null,
              ),
              child: Center(
                child: Text(
                  'Service',
                  style: TextStyle(
                    color: itemType == ItemType.service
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
