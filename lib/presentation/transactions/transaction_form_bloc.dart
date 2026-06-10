import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/entities/transaction.dart';
import '../../../domain/usecases/transaction/create_transaction.dart';
import 'transaction_form_event.dart';
import 'transaction_form_state.dart';

class TransactionFormBloc extends Bloc<TransactionFormEvent, TransactionFormState> {
  final CreateTransactionUseCase createTransactionUseCase;
  
  TransactionFormBloc({required this.createTransactionUseCase}) 
    : super(const TransactionFormState.initial()) {
    on<_Started>(_onStarted);
    on<_PartySelected>(_onPartySelected);
    on<_TransactionTypeChanged>(_onTransactionTypeChanged);
    on<_ItemAdded>(_onItemAdded);
    on<_ItemUpdated>(_onItemUpdated);
    on<_ItemRemoved>(_onItemRemoved);
    on<_PaidAmountChanged>(_onPaidAmountChanged);
    on<_PaymentModeChanged>(_onPaymentModeChanged);
    on<_NotesChanged>(_onNotesChanged);
    on<_DueDateChanged>(_onDueDateChanged);
    on<_SaveRequested>(_onSaveRequested);
  }
  
  void _onStarted(_Started event, Emitter<TransactionFormState> emit) {
    emit(const TransactionFormState.editing(
      transactionType: 'sale',
      items: [],
      subtotal: 0.0,
      taxAmount: 0.0,
      discountAmount: 0.0,
      totalAmount: 0.0,
      paidAmount: 0.0,
      balanceAmount: 0.0,
      paymentMode: 'cash',
      isSaving: false,
    ));
  }
  
  void _onPartySelected(_PartySelected event, Emitter<TransactionFormState> emit) {
    if (state is! _Editing) return;
    final currentState = state as _Editing;
    emit(currentState.copyWith(
      selectedPartyId: event.partyId,
      selectedPartyName: event.partyName,
    ));
  }
  
  void _onTransactionTypeChanged(_TransactionTypeChanged event, Emitter<TransactionFormState> emit) {
    if (state is! _Editing) return;
    final currentState = state as _Editing;
    emit(currentState.copyWith(transactionType: event.type));
  }
  
  void _onItemAdded(_ItemAdded event, Emitter<TransactionFormState> emit) {
    if (state is! _Editing) return;
    final currentState = state as _Editing;
    final updatedItems = List<Map<String, dynamic>>.from(currentState.items)..add(event.item);
    final calculations = _calculateTotals(updatedItems);
    
    emit(currentState.copyWith(
      items: updatedItems,
      subtotal: calculations['subtotal']!,
      taxAmount: calculations['taxAmount']!,
      discountAmount: calculations['discountAmount']!,
      totalAmount: calculations['totalAmount']!,
      balanceAmount: calculations['totalAmount']! - currentState.paidAmount,
    ));
  }
  
  void _onItemUpdated(_ItemUpdated event, Emitter<TransactionFormState> emit) {
    if (state is! _Editing) return;
    final currentState = state as _Editing;
    final updatedItems = List<Map<String, dynamic>>.from(currentState.items);
    if (event.index >= 0 && event.index < updatedItems.length) {
      updatedItems[event.index] = event.item;
      final calculations = _calculateTotals(updatedItems);
      
      emit(currentState.copyWith(
        items: updatedItems,
        subtotal: calculations['subtotal']!,
        taxAmount: calculations['taxAmount']!,
        discountAmount: calculations['discountAmount']!,
        totalAmount: calculations['totalAmount']!,
        balanceAmount: calculations['totalAmount']! - currentState.paidAmount,
      ));
    }
  }
  
  void _onItemRemoved(_ItemRemoved event, Emitter<TransactionFormState> emit) {
    if (state is! _Editing) return;
    final currentState = state as _Editing;
    final updatedItems = List<Map<String, dynamic>>.from(currentState.items);
    if (event.index >= 0 && event.index < updatedItems.length) {
      updatedItems.removeAt(event.index);
      final calculations = _calculateTotals(updatedItems);
      
      emit(currentState.copyWith(
        items: updatedItems,
        subtotal: calculations['subtotal']!,
        taxAmount: calculations['taxAmount']!,
        discountAmount: calculations['discountAmount']!,
        totalAmount: calculations['totalAmount']!,
        balanceAmount: calculations['totalAmount']! - currentState.paidAmount,
      ));
    }
  }
  
  void _onPaidAmountChanged(_PaidAmountChanged event, Emitter<TransactionFormState> emit) {
    if (state is! _Editing) return;
    final currentState = state as _Editing;
    emit(currentState.copyWith(
      paidAmount: event.amount,
      balanceAmount: currentState.totalAmount - event.amount,
    ));
  }
  
  void _onPaymentModeChanged(_PaymentModeChanged event, Emitter<TransactionFormState> emit) {
    if (state is! _Editing) return;
    final currentState = state as _Editing;
    emit(currentState.copyWith(paymentMode: event.mode));
  }
  
  void _onNotesChanged(_NotesChanged event, Emitter<TransactionFormState> emit) {
    if (state is! _Editing) return;
    final currentState = state as _Editing;
    emit(currentState.copyWith(notes: event.notes));
  }
  
  void _onDueDateChanged(_DueDateChanged event, Emitter<TransactionFormState> emit) {
    if (state is! _Editing) return;
    final currentState = state as _Editing;
    emit(currentState.copyWith(dueDate: event.date));
  }
  
  Future<void> _onSaveRequested(_SaveRequested event, Emitter<TransactionFormState> emit) async {
    if (state is! _Editing) return;
    final currentState = state as _Editing;
    
    if (currentState.selectedPartyId == null) {
      emit(const TransactionFormState.failure(message: 'Please select a party'));
      return;
    }
    
    if (currentState.items.isEmpty) {
      emit(const TransactionFormState.failure(message: 'Please add at least one item'));
      return;
    }
    
    emit(currentState.copyWith(isSaving: true));
    
    try {
      final transaction = Transaction(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        transactionNumber: 'INV-${DateTime.now().millisecondsSinceEpoch}',
        type: currentState.transactionType == 'sale' ? TransactionType.sale : TransactionType.purchase,
        partyId: currentState.selectedPartyId!,
        partyName: currentState.selectedPartyName!,
        date: DateTime.now(),
        dueDate: currentState.dueDate,
        items: currentState.items.map((item) => TransactionItem(
          itemId: item['itemId'] as String,
          itemName: item['itemName'] as String,
          quantity: item['quantity'] as double,
          unitPrice: item['unitPrice'] as double,
          discount: item['discount'] as double? ?? 0.0,
          taxRate: item['taxRate'] as double? ?? 0.0,
          total: item['total'] as double,
        )).toList(),
        subtotal: currentState.subtotal,
        taxAmount: currentState.taxAmount,
        discountAmount: currentState.discountAmount,
        totalAmount: currentState.totalAmount,
        paidAmount: currentState.paidAmount,
        balanceAmount: currentState.balanceAmount,
        paymentMode: _parsePaymentMode(currentState.paymentMode),
        notes: currentState.notes,
        isPaid: currentState.balanceAmount <= 0,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
      
      await createTransactionUseCase.execute(transaction);
      
      emit(TransactionFormState.success(transactionId: transaction.id));
    } catch (e) {
      emit(TransactionFormState.failure(message: e.toString()));
    }
  }
  
  Map<String, double?> _calculateTotals(List<Map<String, dynamic>> items) {
    double subtotal = 0.0;
    double taxAmount = 0.0;
    double discountAmount = 0.0;
    
    for (var item in items) {
      final quantity = item['quantity'] as double;
      final unitPrice = item['unitPrice'] as double;
      final discount = item['discount'] as double? ?? 0.0;
      final taxRate = item['taxRate'] as double? ?? 0.0;
      
      final itemTotal = quantity * unitPrice;
      final itemDiscount = itemTotal * (discount / 100);
      final itemTax = (itemTotal - itemDiscount) * (taxRate / 100);
      
      subtotal += itemTotal;
      discountAmount += itemDiscount;
      taxAmount += itemTax;
    }
    
    final totalAmount = subtotal - discountAmount + taxAmount;
    
    return {
      'subtotal': subtotal,
      'taxAmount': taxAmount,
      'discountAmount': discountAmount,
      'totalAmount': totalAmount,
    };
  }
  
  PaymentMode _parsePaymentMode(String mode) {
    switch (mode.toLowerCase()) {
      case 'bank':
        return PaymentMode.bank;
      case 'upi':
        return PaymentMode.upi;
      case 'cheque':
        return PaymentMode.cheque;
      default:
        return PaymentMode.cash;
    }
  }
}
