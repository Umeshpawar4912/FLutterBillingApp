import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';

class PartyFilterBar extends StatelessWidget {
  const PartyFilterBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      padding: const EdgeInsets.symmetric(
        horizontal: AppTheme.spacingMD,
        vertical: AppTheme.spacingSM,
      ),
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _FilterChip(
            label: 'To Pay',
            onTap: () {
              // Apply To Pay filter
            },
          ),
          const SizedBox(width: AppTheme.spacingSM),
          _FilterChip(
            label: 'To Collect',
            onTap: () {
              // Apply To Collect filter
            },
          ),
          const SizedBox(width: AppTheme.spacingSM),
          _FilterChip(
            label: 'Category',
            showDropdown: true,
            onTap: () {
              // Show category dropdown
            },
          ),
          const SizedBox(width: AppTheme.spacingSM),
          _FilterChip(
            label: 'Filter By',
            icon: Icons.filter_list,
            onTap: () {
              // Show filter options
            },
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool showDropdown;
  final IconData? icon;
  final VoidCallback? onTap;

  const _FilterChip({
    required this.label,
    this.showDropdown = false,
    this.icon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 32,
        padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacingMD),
        decoration: BoxDecoration(
          color: AppColors.surfaceColor,
          borderRadius: BorderRadius.circular(AppTheme.radiusFull),
          border: Border.all(color: AppColors.borderColor, width: 1),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 16, color: AppColors.textSecondary),
              const SizedBox(width: AppTheme.spacingXS),
            ],
            Text(
              label,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w400,
                color: AppColors.textSecondary,
              ),
            ),
            if (showDropdown) ...[
              const SizedBox(width: AppTheme.spacingXS),
              const Icon(
                Icons.keyboard_arrow_down,
                size: 16,
                color: AppColors.textSecondary,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
