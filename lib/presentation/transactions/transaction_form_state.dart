import 'package:freezed_annotation/freezed_annotation.dart';

part 'transaction_form_state.freezed.dart';

@freezed
class TransactionFormState with _$TransactionFormState {
  const factory TransactionFormState.initial() = _Initial;
  const factory TransactionFormState.editing({
    required String transactionType,
    String? selectedPartyId,
    String? selectedPartyName,
    required List<Map<String, dynamic>> items,
    required double subtotal,
    required double taxAmount,
    required double discountAmount,
    required double totalAmount,
    required double paidAmount,
    required double balanceAmount,
    required String paymentMode,
    String? notes,
    DateTime? dueDate,
    required bool isSaving,
    String? errorMessage,
  }) = _Editing;
  const factory TransactionFormState.success({required String transactionId}) = _Success;
  const factory TransactionFormState.failure({required String message}) = _Failure;
}
