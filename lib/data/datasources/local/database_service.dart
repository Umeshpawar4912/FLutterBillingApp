import 'package:flutter/foundation.dart';
import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import '../database/app_database.dart';

class DatabaseService {
  static late Isar _isar;
  
  static Future<void> initialize() async {
    final dir = await getApplicationDocumentsDirectory();
    
    debugPrint('Initializing Isar database in: ${dir.path}');
    
    _isar = await Isar.open(
      [
        IsarItemSchema(),
        IsarPartySchema(),
        IsarTransactionSchema(),
        IsarBusinessSchema(),
      ],
      directory: dir.path,
      maxSizeMiB: 1024, // 1GB max size
    );
    
    debugPrint('Isar database initialized successfully');
  }
  
  static Isar get instance {
    if (!_isar.isOpen) {
      throw Exception('Database not initialized. Call initialize() first.');
    }
    return _isar;
  }
  
  static Future<void> close() async {
    if (_isar.isOpen) {
      await _isar.close();
    }
  }
  
  // Item operations
  static Future<List<IsarItem>> getAllItems() async {
    return instance.isarItems.where().sortByCreatedAtDesc().findAll();
  }
  
  static Future<IsarItem?> getItemById(String itemId) async {
    return instance.isarItems.filter().itemIdEqualTo(itemId).findFirst();
  }
  
  static Future<void> saveItem(IsarItem item) async {
    await instance.writeTxn(() => instance.isarItems.put(item));
  }
  
  static Future<void> deleteItem(String itemId) async {
    await instance.writeTxn(() => instance.isarItems.deleteByItemId(itemId));
  }
  
  // Party operations
  static Future<List<IsarParty>> getAllParties() async {
    return instance.isarParties.where().sortByCreatedAtDesc().findAll();
  }
  
  static Future<IsarParty?> getPartyById(String partyId) async {
    return instance.isarParties.filter().partyIdEqualTo(partyId).findFirst();
  }
  
  static Future<void> saveParty(IsarParty party) async {
    await instance.writeTxn(() => instance.isarParties.put(party));
  }
  
  static Future<void> deleteParty(String partyId) async {
    await instance.writeTxn(() => instance.isarParties.deleteByPartyId(partyId));
  }
  
  static Future<void> updatePartyBalance(String partyId, double amount, bool isSale) async {
    final party = await getPartyById(partyId);
    if (party != null) {
      final updatedParty = IsarParty(
        partyId: party.partyId,
        name: party.name,
        contactNumber: party.contactNumber,
        type: party.type,
        gstNumber: party.gstNumber,
        panNumber: party.panNumber,
        billingAddress: party.billingAddress,
        openingBalance: party.openingBalance,
        balanceType: party.balanceType,
        creditPeriodDays: party.creditPeriodDays,
        creditLimit: party.creditLimit,
        currentBalance: isSale 
            ? party.currentBalance + amount 
            : party.currentBalance - amount,
        partyCategory: party.partyCategory,
        customFields: party.customFields,
        contactPersonName: party.contactPersonName,
        contactPersonPhone: party.contactPersonPhone,
        contactPersonEmail: party.contactPersonEmail,
        isSharedLedger: party.isSharedLedger,
        createdAt: party.createdAt,
        updatedAt: DateTime.now(),
      );
      await saveParty(updatedParty);
    }
  }
  
  // Transaction operations
  static Future<List<IsarTransaction>> getAllTransactions() async {
    return instance.isarTransactions.where().sortByDateDesc().findAll();
  }
  
  static Future<List<IsarTransaction>> getTransactionsByDate(DateTime date) async {
    final start = DateTime(date.year, date.month, date.day);
    final end = start.add(const Duration(days: 1));
    return instance.isarTransactions
        .filter()
        .dateBetween(start, end)
        .sortByDateDesc()
        .findAll();
  }
  
  static Future<IsarTransaction?> getTransactionById(String transactionId) async {
    return instance.isarTransactions.filter().transactionIdEqualTo(transactionId).findFirst();
  }
  
  static Future<void> saveTransaction(IsarTransaction transaction) async {
    await instance.writeTxn(() => instance.isarTransactions.put(transaction));
  }
  
  static Future<void> deleteTransaction(String transactionId) async {
    await instance.writeTxn(() => instance.isarTransactions.deleteByTransactionId(transactionId));
  }
  
  // Business operations
  static Future<IsarBusiness?> getBusiness() async {
    return instance.isarBusinesses.where().findFirst();
  }
  
  static Future<void> saveBusiness(IsarBusiness business) async {
    await instance.writeTxn(() => instance.isarBusinesses.put(business));
  }
  
  static Future<bool> hasBusiness() async {
    final business = await getBusiness();
    return business != null;
  }
  
  // Stock update operation
  static Future<void> updateItemStock(String itemId, double quantity, bool isSale) async {
    final item = await getItemById(itemId);
    if (item != null) {
      final updatedItem = IsarItem(
        itemId: item.itemId,
        name: item.name,
        type: item.type,
        unit: item.unit,
        salesPrice: item.salesPrice,
        purchasePrice: item.purchasePrice,
        mrp: item.mrp,
        wholesalePrice: item.wholesalePrice,
        minWholesaleQty: item.minWholesaleQty,
        openingStock: item.openingStock,
        currentStock: isSale 
            ? item.currentStock - quantity 
            : item.currentStock + quantity,
        gstRate: item.gstRate,
        hsnCode: item.hsnCode,
        discountOnSales: item.discountOnSales,
        lowStockAlert: item.lowStockAlert,
        lowStockThreshold: item.lowStockThreshold,
        itemCode: item.itemCode,
        barcode: item.barcode,
        createdAt: item.createdAt,
        updatedAt: DateTime.now(),
      );
      await saveItem(updatedItem);
    }
  }
}
