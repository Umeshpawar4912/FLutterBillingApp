import '../../domain/entities/item.dart';
import '../../domain/repositories/item_repository.dart';

class GetItemsUseCase {
  final ItemRepository repository;

  GetItemsUseCase(this.repository);

  Future<List<Item>> execute() async {
    return await repository.getItems();
  }
}
