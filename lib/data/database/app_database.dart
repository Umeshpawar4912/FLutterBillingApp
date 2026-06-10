import 'package:isar/isar.dart';
import '../models/item_model.dart';
import '../models/party_model.dart';
import '../models/transaction_model.dart';
import '../models/business_model.dart';

part 'app_database.g.dart';

@IsarCollection()
class IsarItem extends ItemModel {
  @Id()
  int id = 0;
  
  IsarItem({
    required String itemId,
    required String name,
    required String type,
    required String unit,
    required double salesPrice,
    required double purchasePrice,
    double mrp = 0.0,
    double wholesalePrice = 0.0,
    int minWholesaleQty = 0,
    double openingStock = 0.0,
    double currentStock = 0.0,
    String gstRate = 'None',
    String hsnCode = '',
    double discountOnSales = 0.0,
    bool lowStockAlert = false,
    int? lowStockThreshold,
    String? itemCode,
    String? barcode,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super(
          itemId: itemId,
          name: name,
          type: type,
          unit: unit,
          salesPrice: salesPrice,
          purchasePrice: purchasePrice,
          mrp: mrp,
          wholesalePrice: wholesalePrice,
          minWholesaleQty: minWholesaleQty,
          openingStock: openingStock,
          currentStock: currentStock,
          gstRate: gstRate,
          hsnCode: hsnCode,
          discountOnSales: discountOnSales,
          lowStockAlert: lowStockAlert,
          lowStockThreshold: lowStockThreshold,
          itemCode: itemCode,
          barcode: barcode,
          createdAt: createdAt,
          updatedAt: updatedAt,
        );
}

@IsarCollection()
class IsarParty extends PartyModel {
  @Id()
  int id = 0;
  
  IsarParty({
    required String partyId,
    required String name,
    required String contactNumber,
    required String type,
    String? gstNumber,
    String? panNumber,
    Map<String, dynamic>? billingAddress,
    double openingBalance = 0.0,
    String balanceType = 'iReceive',
    int creditPeriodDays = 0,
    double creditLimit = 0.0,
    double currentBalance = 0.0,
    String? partyCategory,
    Map<String, dynamic>? customFields,
    String? contactPersonName,
    String? contactPersonPhone,
    String? contactPersonEmail,
    bool isSharedLedger = false,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super(
          partyId: partyId,
          name: name,
          contactNumber: contactNumber,
          type: type,
          gstNumber: gstNumber,
          panNumber: panNumber,
          billingAddress: billingAddress,
          openingBalance: openingBalance,
          balanceType: balanceType,
          creditPeriodDays: creditPeriodDays,
          creditLimit: creditLimit,
          currentBalance: currentBalance,
          partyCategory: partyCategory,
          customFields: customFields,
          contactPersonName: contactPersonName,
          contactPersonPhone: contactPersonPhone,
          contactPersonEmail: contactPersonEmail,
          isSharedLedger: isSharedLedger,
          createdAt: createdAt,
          updatedAt: updatedAt,
        );
}

@IsarCollection()
class IsarTransaction extends TransactionModel {
  @Id()
  int id = 0;
  
  IsarTransaction({
    required String transactionId,
    required String transactionNumber,
    required String type,
    required String partyId,
    required String partyName,
    required DateTime date,
    DateTime? dueDate,
    required List<Map<String, dynamic>> items,
    required double subtotal,
    double taxAmount = 0.0,
    double discountAmount = 0.0,
    required double totalAmount,
    double paidAmount = 0.0,
    required double balanceAmount,
    String paymentMode = 'cash',
    String? notes,
    bool isPaid = false,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super(
          transactionId: transactionId,
          transactionNumber: transactionNumber,
          type: type,
          partyId: partyId,
          partyName: partyName,
          date: date,
          dueDate: dueDate,
          items: items,
          subtotal: subtotal,
          taxAmount: taxAmount,
          discountAmount: discountAmount,
          totalAmount: totalAmount,
          paidAmount: paidAmount,
          balanceAmount: balanceAmount,
          paymentMode: paymentMode,
          notes: notes,
          isPaid: isPaid,
          createdAt: createdAt,
          updatedAt: updatedAt,
        );
}

@IsarCollection()
class IsarBusiness extends BusinessModel {
  @Id()
  int id = 0;
  
  IsarBusiness({
    required String businessId,
    required String name,
    String? gstNumber,
    String? panNumber,
    required Map<String, dynamic> address,
    required String contactNumber,
    String? email,
    String? logoPath,
    required DateTime createdAt,
  }) : super(
          businessId: businessId,
          name: name,
          gstNumber: gstNumber,
          panNumber: panNumber,
          address: address,
          contactNumber: contactNumber,
          email: email,
          logoPath: logoPath,
          createdAt: createdAt,
        );
}
