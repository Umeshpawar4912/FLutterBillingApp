import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/amount_text.dart';
import '../../../domain/entities/party.dart';

class PartyCard extends StatelessWidget {
  final Party party;
  final VoidCallback onTap;
  final VoidCallback onSendReminder;

  const PartyCard({
    super.key,
    required this.party,
    required this.onTap,
    required this.onSendReminder,
  });

  @override
  Widget build(BuildContext context) {
    // Generate consistent color based on party name
    final colorIndex = party.name.hashCode % AppColors.avatarColors.length;

    return Container(
      margin: const EdgeInsets.only(bottom: AppTheme.spacingSM),
      decoration: BoxDecoration(
        color: AppColors.surfaceColor,
        borderRadius: BorderRadius.circular(AppTheme.radiusMD),
        border: Border.all(color: AppColors.borderColor, width: 1),
        boxShadow: AppTheme.cardShadow,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(AppTheme.radiusMD),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(AppTheme.spacingMD),
            child: Row(
              children: [
                // Avatar with optional shared ledger badge
                Stack(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppColors.avatarColors[colorIndex],
                        borderRadius: BorderRadius.circular(AppTheme.radiusSM),
                      ),
                      child: Center(
                        child: Text(
                          party.name[0].toUpperCase(),
                          style: const TextStyle(
                            color: AppColors.surfaceColor,
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                    if (party.isSharedLedger)
                      Positioned(
                        bottom: -4,
                        right: -4,
                        child: Container(
                          padding: const EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            color: AppColors.warningOrange,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.send,
                            size: 10,
                            color: AppColors.surfaceColor,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(width: AppTheme.spacingMD),
                // Party Details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        party.name,
                        style: AppTextStyles.titleMedium,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: AppTheme.spacingXS),
                      Text(
                        party.type == PartyType.customer ? 'Customer' : 'Supplier',
                        style: AppTextStyles.labelSmall,
                      ),
                    ],
                  ),
                ),
                // Balance & Actions
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AmountText(
                          amount: party.currentBalance,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        if (party.currentBalance > 0)
                          const Icon(Icons.arrow_downward, size: 16, color: AppColors.successColor),
                      ],
                    ),
                    if (party.currentBalance > 0) ...[
                      const SizedBox(height: AppTheme.spacingXS),
                      GestureDetector(
                        onTap: onSendReminder,
                        child: Row(
                          children: [
                            Text(
                              'Send Reminder',
                              style: TextStyle(
                                color: AppColors.whatsappGreen,
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(width: 4),
                            const Icon(
                              Icons.whatsapp,
                              size: 14,
                              color: AppColors.whatsappGreen,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
