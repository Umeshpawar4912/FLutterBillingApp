import '../entities/transaction.dart';

abstract class TransactionRepository {
  Future<List<Transaction>> getTransactions();
  Future<Transaction?> getTransactionById(String transactionId);
  Future<Transaction> createTransaction(Transaction transaction);
  Future<Transaction> updateTransaction(Transaction transaction);
  Future<void> deleteTransaction(String transactionId);
  Future<List<Transaction>> getTransactionsByParty(String partyId);
  Future<List<Transaction>> getTransactionsByType(TransactionType type);
  Future<double> getTotalReceivable();
  Future<double> getTotalPayable();
}
