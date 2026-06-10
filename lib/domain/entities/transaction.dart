enum TransactionType { sale, purchase, paymentReceived, paymentMade, expense }

enum PaymentMode { cash, bank, upi, cheque, other }

class TransactionItem {
  final String itemId;
  final String itemName;
  final double quantity;
  final double unitPrice;
  final double discount;
  final double taxRate;
  final double total;

  TransactionItem({
    required this.itemId,
    required this.itemName,
    required this.quantity,
    required this.unitPrice,
    this.discount = 0.0,
    this.taxRate = 0.0,
    required this.total,
  });

  TransactionItem copyWith({
    String? itemId,
    String? itemName,
    double? quantity,
    double? unitPrice,
    double? discount,
    double? taxRate,
    double? total,
  }) {
    return TransactionItem(
      itemId: itemId ?? this.itemId,
      itemName: itemName ?? this.itemName,
      quantity: quantity ?? this.quantity,
      unitPrice: unitPrice ?? this.unitPrice,
      discount: discount ?? this.discount,
      taxRate: taxRate ?? this.taxRate,
      total: total ?? this.total,
    );
  }
}

class Transaction {
  final String id;
  final String transactionNumber;
  final TransactionType type;
  final String partyId;
  final String partyName;
  final DateTime date;
  final DateTime? dueDate;
  final List<TransactionItem> items;
  final double subtotal;
  final double taxAmount;
  final double discountAmount;
  final double totalAmount;
  final double paidAmount;
  final double balanceAmount;
  final PaymentMode paymentMode;
  final String? notes;
  final bool isPaid;
  final DateTime createdAt;
  final DateTime updatedAt;

  Transaction({
    required this.id,
    required this.transactionNumber,
    required this.type,
    required this.partyId,
    required this.partyName,
    required this.date,
    this.dueDate,
    required this.items,
    required this.subtotal,
    this.taxAmount = 0.0,
    this.discountAmount = 0.0,
    required this.totalAmount,
    this.paidAmount = 0.0,
    required this.balanceAmount,
    this.paymentMode = PaymentMode.cash,
    this.notes,
    this.isPaid = false,
    required this.createdAt,
    required this.updatedAt,
  });

  Transaction copyWith({
    String? id,
    String? transactionNumber,
    TransactionType? type,
    String? partyId,
    String? partyName,
    DateTime? date,
    DateTime? dueDate,
    List<TransactionItem>? items,
    double? subtotal,
    double? taxAmount,
    double? discountAmount,
    double? totalAmount,
    double? paidAmount,
    double? balanceAmount,
    PaymentMode? paymentMode,
    String? notes,
    bool? isPaid,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Transaction(
      id: id ?? this.id,
      transactionNumber: transactionNumber ?? this.transactionNumber,
      type: type ?? this.type,
      partyId: partyId ?? this.partyId,
      partyName: partyName ?? this.partyName,
      date: date ?? this.date,
      dueDate: dueDate ?? this.dueDate,
      items: items ?? this.items,
      subtotal: subtotal ?? this.subtotal,
      taxAmount: taxAmount ?? this.taxAmount,
      discountAmount: discountAmount ?? this.discountAmount,
      totalAmount: totalAmount ?? this.totalAmount,
      paidAmount: paidAmount ?? this.paidAmount,
      balanceAmount: balanceAmount ?? this.balanceAmount,
      paymentMode: paymentMode ?? this.paymentMode,
      notes: notes ?? this.notes,
      isPaid: isPaid ?? this.isPaid,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
