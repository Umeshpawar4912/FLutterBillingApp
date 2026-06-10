import 'package:freezed_annotation/freezed_annotation.dart';

part 'items_list_event.freezed.dart';

@freezed
class ItemsListEvent with _$ItemsListEvent {
  const factory ItemsListEvent.started() = _Started;
  const factory ItemsListEvent.itemsRequested() = _ItemsRequested;
  const factory ItemsListEvent.itemCreated(String itemId) = _ItemCreated;
  const factory ItemsListEvent.itemUpdated(String itemId) = _ItemUpdated;
  const factory ItemsListEvent.itemDeleted(String itemId) = _ItemDeleted;
  const factory ItemsListEvent.filterApplied(String filter) = _FilterApplied;
  const factory ItemsListEvent.searchQueryChanged(String query) = _SearchQueryChanged;
}
