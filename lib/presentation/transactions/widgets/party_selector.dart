import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_theme.dart';

class PartySelector extends StatelessWidget {
  final String? selectedPartyId;
  final String? selectedPartyName;
  final Function(String, String) onPartySelected;
  
  const PartySelector({
    Key? key,
    this.selectedPartyId,
    this.selectedPartyName,
    required this.onPartySelected,
  }) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Party*', style: AppTextStyles.labelMedium.copyWith(color: AppColors.textPrimary)),
        const SizedBox(height: AppTheme.spacingXS),
        InkWell(
          onTap: () async {
            // Navigate to party selection screen
            final result = await context.pushNamed<String>('select-party');
            if (result != null && result.contains('|')) {
              final parts = result.split('|');
              onPartySelected(parts[0], parts[1]);
            }
          },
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
                Expanded(
                  child: Text(
                    selectedPartyName ?? 'Select Party',
                    style: selectedPartyName != null 
                        ? AppTextStyles.bodyLarge 
                        : AppTextStyles.bodyMedium.copyWith(color: AppColors.textPlaceholder),
                  ),
                ),
                const Icon(Icons.chevron_right, color: AppColors.primaryColor),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
