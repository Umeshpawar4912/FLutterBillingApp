import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';

class ItemsListTable extends StatelessWidget {
  final List<Map<String, dynamic>> items;
  final Function(int, Map<String, dynamic>) onItemUpdated;
  final Function(int) onItemRemoved;
  
  const ItemsListTable({
    Key? key,
    required this.items,
    required this.onItemUpdated,
    required this.onItemRemoved,
  }) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(AppTheme.spacingLG),
        decoration: BoxDecoration(
          color: AppColors.surfaceColor,
          borderRadius: BorderRadius.circular(AppTheme.radiusSM),
          border: Border.all(color: AppColors.borderColor),
        ),
        child: Center(
          child: Column(
            children: [
              Icon(Icons.inventory_2_outlined, size: 48, color: AppColors.textPlaceholder),
              const SizedBox(height: AppTheme.spacingSM),
              Text('No items added', style: AppTextStyles.bodyMedium),
            ],
          ),
        ),
      );
    }
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Items', style: AppTextStyles.titleMedium),
        const SizedBox(height: AppTheme.spacingSM),
        Container(
          decoration: BoxDecoration(
            color: AppColors.surfaceColor,
            borderRadius: BorderRadius.circular(AppTheme.radiusSM),
            border: Border.all(color: AppColors.borderColor),
          ),
          child: Column(
            children: [
              // Header
              Container(
                padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacingMD, vertical: AppTheme.spacingSM),
                decoration: BoxDecoration(
                  color: AppColors.dividerColor,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(AppTheme.radiusSM),
                    topRight: Radius.circular(AppTheme.radiusSM),
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(flex: 3, child: Text('Item', style: AppTextStyles.labelSmall)),
                    Expanded(child: Text('Qty', style: AppTextStyles.labelSmall)),
                    Expanded(child: Text('Price', style: AppTextStyles.labelSmall)),
                    Expanded(child: Text('Total', style: AppTextStyles.labelSmall)),
                    const SizedBox(width: AppTheme.spacingXS),
                  ],
                ),
              ),
              
              // Items
              ...items.asMap().entries.map((entry) {
                final index = entry.key;
                final item = entry.value;
                return _buildItemRow(index, item);
              }),
            ],
          ),
        ),
      ],
    );
  }
  
  Widget _buildItemRow(int index, Map<String, dynamic> item) {
    return Container(
      padding: const EdgeInsets.all(AppTheme.spacingMD),
      decoration: BoxDecoration(
        border: index < items.length - 1 
            ? Border(bottom: BorderSide(color: AppColors.borderColor))
            : null,
      ),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item['itemName'] as String, style: AppTextStyles.bodyMedium),
                if (item['unit'] != null)
                  Text(item['unit'] as String, style: AppTextStyles.captionSmall),
              ],
            ),
          ),
          Expanded(
            child: InkWell(
              onTap: () => _showQuantityDialog(index, item),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacingSM, vertical: AppTheme.spacingXS),
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.borderColor),
                  borderRadius: BorderRadius.circular(AppTheme.radiusXS),
                ),
                child: Text(
                  (item['quantity'] as double).toStringAsFixed(0),
                  style: AppTextStyles.bodyMedium,
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),
          Expanded(
            child: Text(
              Formatters.formatCurrency(item['unitPrice'] as double),
              style: AppTextStyles.bodyMedium,
            ),
          ),
          Expanded(
            child: Text(
              Formatters.formatCurrency(item['total'] as double),
              style: AppTextStyles.amountMedium,
            ),
          ),
          const SizedBox(width: AppTheme.spacingXS),
          IconButton(
            icon: const Icon(Icons.delete_outline, size: 20),
            color: AppColors.dangerColor,
            onPressed: () => onItemRemoved(index),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
        ],
      ),
    );
  }
  
  void _showQuantityDialog(int index, Map<String, dynamic> item) {
    final controller = TextEditingController(text: (item['quantity'] as double).toStringAsFixed(0));
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Update Quantity'),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          decoration: const InputDecoration(hintText: 'Enter quantity'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final newQty = double.tryParse(controller.text) ?? 0;
              if (newQty > 0) {
                final updatedItem = Map<String, dynamic>.from(item)..['quantity'] = newQty;
                updatedItem['total'] = newQty * (item['unitPrice'] as double);
                onItemUpdated(index, updatedItem);
              }
              Navigator.pop(context);
            },
            child: const Text('Update'),
          ),
        ],
      ),
    );
  }
}
