import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../../../core/widgets/primary_button.dart';
import '../transaction_form_bloc.dart';
import '../transaction_form_event.dart';
import '../transaction_form_state.dart';
import 'widgets/party_selector.dart';
import 'widgets/item_selector.dart';
import 'widgets/items_list_table.dart';
import 'widgets/payment_details_section.dart';
import 'widgets/transaction_summary.dart';

class CreateTransactionScreen extends StatefulWidget {
  final String? transactionType; // 'sale' or 'purchase'
  
  const CreateTransactionScreen({
    Key? key,
    this.transactionType,
  }) : super(key: key);
  
  @override
  State<CreateTransactionScreen> createState() => _CreateTransactionScreenState();
}

class _CreateTransactionScreenState extends State<CreateTransactionScreen> {
  final _formKey = GlobalKey<FormState>();
  final _notesController = TextEditingController();
  
  @override
  void initState() {
    super.initState();
    context.read<TransactionFormBloc>().add(const TransactionFormEvent.started());
  }
  
  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appBackgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.surfaceColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => context.pop(),
        ),
        title: Text(
          widget.transactionType == 'purchase' ? 'Create Purchase Bill' : 'Create Sale Invoice',
          style: AppTextStyles.headlineMedium,
        ),
        centerTitle: false,
      ),
      body: BlocConsumer<TransactionFormBloc, TransactionFormState>(
        listener: (context, state) {
          if (state is TransactionFormStateSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Transaction saved successfully'),
                backgroundColor: AppColors.successColor,
              ),
            );
            context.pop();
          } else if (state is TransactionFormStateFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppColors.dangerColor,
              ),
            );
          }
        },
        builder: (context, state) {
          if (state is! TransactionFormStateEditing) {
            return const Center(child: CircularProgressIndicator());
          }
          
          return Form(
            key: _formKey,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppTheme.spacingMD),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Party Selector
                  PartySelector(
                    selectedPartyId: state.selectedPartyId,
                    selectedPartyName: state.selectedPartyName,
                    onPartySelected: (partyId, partyName) {
                      context.read<TransactionFormBloc>().add(
                        TransactionFormEvent.partySelected(partyId, partyName),
                      );
                    },
                  ),
                  
                  const SizedBox(height: AppTheme.spacingLG),
                  
                  // Items Section
                  ItemSelector(
                    onItemAdded: (item) {
                      context.read<TransactionFormBloc>().add(
                        TransactionFormEvent.itemAdded(item),
                      );
                    },
                  ),
                  
                  const SizedBox(height: AppTheme.spacingLG),
                  
                  // Items List Table
                  ItemsListTable(
                    items: state.items,
                    onItemUpdated: (index, item) {
                      context.read<TransactionFormBloc>().add(
                        TransactionFormEvent.itemUpdated(index, item),
                      );
                    },
                    onItemRemoved: (index) {
                      context.read<TransactionFormBloc>().add(
                        TransactionFormEvent.itemRemoved(index),
                      );
                    },
                  ),
                  
                  const SizedBox(height: AppTheme.spacingLG),
                  
                  // Transaction Summary
                  TransactionSummary(
                    subtotal: state.subtotal,
                    taxAmount: state.taxAmount,
                    discountAmount: state.discountAmount,
                    totalAmount: state.totalAmount,
                  ),
                  
                  const SizedBox(height: AppTheme.spacingLG),
                  
                  // Payment Details
                  PaymentDetailsSection(
                    paidAmount: state.paidAmount,
                    balanceAmount: state.balanceAmount,
                    paymentMode: state.paymentMode,
                    dueDate: state.dueDate,
                    notesController: _notesController,
                    onPaidAmountChanged: (amount) {
                      context.read<TransactionFormBloc>().add(
                        TransactionFormEvent.paidAmountChanged(amount),
                      );
                    },
                    onPaymentModeChanged: (mode) {
                      context.read<TransactionFormBloc>().add(
                        TransactionFormEvent.paymentModeChanged(mode),
                      );
                    },
                    onDueDateChanged: (date) {
                      context.read<TransactionFormBloc>().add(
                        TransactionFormEvent.dueDateChanged(date),
                      );
                    },
                  ),
                  
                  const SizedBox(height: AppTheme.spacingXL),
                  
                  // Save Button
                  if (state.isSaving)
                    const Center(child: CircularProgressIndicator())
                  else
                    PrimaryButton(
                      text: 'Save Transaction',
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          context.read<TransactionFormBloc>().add(
                            const TransactionFormEvent.saveRequested(),
                          );
                        }
                      },
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
