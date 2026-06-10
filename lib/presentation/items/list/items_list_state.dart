import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../domain/entities/item.dart';

part 'items_list_state.freezed.dart';

@freezed
class ItemsListState with _$ItemsListState {
  const factory ItemsListState.initial() = _Initial;
  const factory ItemsListState.loading() = _Loading;
  const factory ItemsListState.success({
    required List<Item> items,
    required List<Item> filteredItems,
    String? filter,
    String? searchQuery,
  }) = _Success;
  const factory ItemsListState.failure({required String message}) = _Failure;
}
