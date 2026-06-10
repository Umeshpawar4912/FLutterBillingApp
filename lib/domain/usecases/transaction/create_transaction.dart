import '../../../domain/entities/transaction.dart';
import '../../../domain/repositories/transaction_repository.dart';

class CreateTransactionUseCase {
  final TransactionRepository repository;
  
  CreateTransactionUseCase(this.repository);
  
  Future<void> execute(Transaction transaction) async {
    await repository.createTransaction(transaction);
    
    // Update party balance if needed
    if (transaction.type == TransactionType.sale || 
        transaction.type == TransactionType.purchase) {
      await repository.updatePartyBalance(
        transaction.partyId,
        transaction.balanceAmount,
        transaction.type == TransactionType.sale,
      );
    }
    
    // Update item stock if needed
    if (transaction.type == TransactionType.sale || 
        transaction.type == TransactionType.purchase) {
      for (var item in transaction.items) {
        await repository.updateItemStock(
          item.itemId,
          item.quantity,
          transaction.type == TransactionType.sale,
        );
      }
    }
  }
}
