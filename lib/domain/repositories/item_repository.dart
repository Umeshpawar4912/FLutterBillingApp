import '../entities/item.dart';

abstract class ItemRepository {
  Future<List<Item>> getItems();
  Future<Item?> getItemById(String itemId);
  Future<Item> createItem(Item item);
  Future<Item> updateItem(Item item);
  Future<void> deleteItem(String itemId);
  Future<List<Item>> getItemsByType(ItemType type);
  Future<List<Item>> searchItems(String query);
}
