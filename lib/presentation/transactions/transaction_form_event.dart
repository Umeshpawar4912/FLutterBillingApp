import 'package:freezed_annotation/freezed_annotation.dart';

part 'transaction_form_event.freezed.dart';

@freezed
class TransactionFormEvent with _$TransactionFormEvent {
  const factory TransactionFormEvent.started() = _Started;
  const factory TransactionFormEvent.partySelected(String partyId, String partyName) = _PartySelected;
  const factory TransactionFormEvent.transactionTypeChanged(String type) = _TransactionTypeChanged;
  const factory TransactionFormEvent.itemAdded(Map<String, dynamic> item) = _ItemAdded;
  const factory TransactionFormEvent.itemUpdated(int index, Map<String, dynamic> item) = _ItemUpdated;
  const factory TransactionFormEvent.itemRemoved(int index) = _ItemRemoved;
  const factory TransactionFormEvent.paidAmountChanged(double amount) = _PaidAmountChanged;
  const factory TransactionFormEvent.paymentModeChanged(String mode) = _PaymentModeChanged;
  const factory TransactionFormEvent.notesChanged(String notes) = _NotesChanged;
  const factory TransactionFormEvent.dueDateChanged(DateTime date) = _DueDateChanged;
  const factory TransactionFormEvent.saveRequested() = _SaveRequested;
}
