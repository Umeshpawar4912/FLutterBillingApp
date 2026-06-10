import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/amount_text.dart';
import '../dashboard_bloc.dart';
import '../dashboard_event.dart';
import '../dashboard_state.dart';
import 'widgets/summary_card.dart';
import 'widgets/transaction_list_item.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DashboardBloc(
        transactionRepository: context.read(),
      )..add(const DashboardEvent.started()),
      child: const _DashboardView(),
    );
  }
}

class _DashboardView extends StatelessWidget {
  const _DashboardView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(context),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(AppTheme.spacingMD),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSummaryGrid(context),
                    const SizedBox(height: AppTheme.spacingLG),
                    _buildTransactionsSection(context),
                  ],
                ),
              ),
            ),
            _buildFABGroup(context),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppTheme.spacingMD,
        vertical: AppTheme.spacingSM,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Text(
                'Janhavi Masala & Enterpr...',
                style: AppTextStyles.titleLarge,
              ),
              const Icon(
                Icons.keyboard_arrow_down,
                size: 16,
                color: AppColors.primaryColor,
              ),
            ],
          ),
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.calculate, color: Color(0xFFFF9800)),
                onPressed: () {},
              ),
              IconButton(
                icon: const Icon(Icons.card_giftcard, color: AppColors.primaryColor),
                onPressed: () {},
              ),
              IconButton(
                icon: const Icon(Icons.desktop_windows, color: AppColors.primaryColor),
                onPressed: () {},
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryGrid(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      childAspectRatio: 1.5,
      mainAxisSpacing: AppTheme.spacingSM,
      crossAxisSpacing: AppTheme.spacingSM,
      children: [
        SummaryCard(
          backgroundColor: AppColors.successBg,
          amount: 252242,
          title: 'To Collect',
          icon: Icons.arrow_downward,
          iconColor: AppColors.successColor,
          onTap: () {},
        ),
        SummaryCard(
          backgroundColor: AppColors.dangerBg,
          amount: 313307,
          title: 'To Pay',
          icon: Icons.arrow_upward,
          iconColor: AppColors.dangerColor,
          onTap: () {},
        ),
        SummaryCard(
          title: 'Stock Value',
          subtitle: 'Value of Items',
          onTap: () {},
        ),
        SummaryCard(
          amount: 80558,
          title: "This week's sale",
          onTap: () {},
        ),
        SummaryCard(
          title: 'Total Balance',
          subtitle: 'Cash + Bank Balance',
          onTap: () {},
        ),
        SummaryCard(
          title: 'Reports',
          subtitle: 'Sales, Party, GST...',
          onTap: () {},
        ),
      ],
    );
  }

  Widget _buildTransactionsSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Transactions', style: AppTextStyles.titleLarge),
            Row(
              children: [
                const Icon(Icons.calendar_today, size: 16, color: AppColors.primaryColor),
                const SizedBox(width: 4),
                Text(
                  'TODAY',
                  style: AppTextStyles.labelSmall.copyWith(
                    color: AppColors.primaryColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: AppTheme.spacingSM),
        BlocBuilder<DashboardBloc, DashboardState>(
          builder: (context, state) {
            if (state is DashboardStateSuccess) {
              if (state.recentTransactions.isEmpty) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(AppTheme.spacingLG),
                    child: Text(
                      'No transactions today',
                      style: AppTextStyles.bodyMedium,
                    ),
                  ),
                );
              }
              return ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: state.recentTransactions.length,
                itemBuilder: (context, index) {
                  return TransactionListItem(
                    transaction: state.recentTransactions[index],
                    onTap: () => context.add(
                      DashboardEvent.transactionTapped(state.recentTransactions[index].id),
                    ),
                  );
                },
              );
            }
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(AppTheme.spacingLG),
                child: Text(
                  'Loading transactions...',
                  style: AppTextStyles.bodyMedium,
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildFABGroup(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppTheme.spacingMD),
      decoration: BoxDecoration(
        color: Colors.transparent,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Container(
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.secondaryDarkColor,
                borderRadius: BorderRadius.circular(AppTheme.radiusFull),
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(AppTheme.radiusFull),
                  onTap: () {
                    // Navigate to received payment
                  },
                  child: const Center(
                    child: Text(
                      'Received Payment',
                      style: TextStyle(
                        color: AppColors.surfaceColor,
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: AppTheme.spacingSM),
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.successColor,
              shape: BoxShape.circle,
              boxShadow: AppTheme.fabShadow,
            ),
            child: IconButton(
              icon: const Icon(Icons.add, color: AppColors.surfaceColor),
              onPressed: () {
                // Show quick actions
              },
            ),
          ),
          const SizedBox(width: AppTheme.spacingSM),
          Expanded(
            child: Container(
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.primaryColor,
                borderRadius: BorderRadius.circular(AppTheme.radiusFull),
                boxShadow: AppTheme.fabShadow,
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(AppTheme.radiusFull),
                  onTap: () {
                    // Navigate to create bill
                  },
                  child: const Center(
                    child: Text(
                      '+ Bill / Invoice',
                      style: TextStyle(
                        color: AppColors.surfaceColor,
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
