import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/entities/item.dart';
import '../../../domain/repositories/item_repository.dart';
import 'items_list_event.dart';
import 'items_list_state.dart';

class ItemsListBloc extends Bloc<ItemsListEvent, ItemsListState> {
  final ItemRepository itemRepository;

  ItemsListBloc({required this.itemRepository})
      : super(const ItemsListState.initial()) {
    on<_Started>(_onStarted);
    on<_ItemsRequested>(_onItemsRequested);
    on<_ItemCreated>(_onItemCreated);
    on<_ItemUpdated>(_onItemUpdated);
    on<_ItemDeleted>(_onItemDeleted);
    on<_FilterApplied>(_onFilterApplied);
    on<_SearchQueryChanged>(_onSearchQueryChanged);
  }

  Future<void> _onStarted(_Started event, Emitter<ItemsListState> emit) async {
    await _loadItems(emit);
  }

  Future<void> _onItemsRequested(
      _ItemsRequested event, Emitter<ItemsListState> emit) async {
    await _loadItems(emit);
  }

  Future<void> _loadItems(Emitter<ItemsListState> emit) async {
    emit(const ItemsListState.loading());
    try {
      final items = await itemRepository.getAllItems();
      emit(ItemsListState.success(
        items: items,
        filteredItems: items,
      ));
    } catch (e) {
      emit(ItemsListState.failure(message: e.toString()));
    }
  }

  FutureOr<void> _onItemCreated(
      _ItemCreated event, Emitter<ItemsListState> emit) async {
    if (state is ItemsListStateSuccess) {
      final currentState = state as ItemsListStateSuccess;
      final updatedItems = [...currentState.items];
      // Reload to get the created item
      await _loadItems(emit);
    }
  }

  FutureOr<void> _onItemUpdated(
      _ItemUpdated event, Emitter<ItemsListState> emit) async {
    await _loadItems(emit);
  }

  FutureOr<void> _onItemDeleted(
      _ItemDeleted event, Emitter<ItemsListState> emit) async {
    await _loadItems(emit);
  }

  FutureOr<void> _onFilterApplied(
      _FilterApplied event, Emitter<ItemsListState> emit) async {
    if (state is ItemsListStateSuccess) {
      final currentState = state as ItemsListStateSuccess;
      List<Item> filteredItems = currentState.items;

      switch (event.filter) {
        case 'Low Stock':
          filteredItems = currentState.items.where((item) => item.isLowStock).toList();
          break;
        default:
          filteredItems = currentState.items;
      }

      emit(currentState.copyWith(
        filter: event.filter,
        filteredItems: filteredItems,
      ));
    }
  }

  FutureOr<void> _onSearchQueryChanged(
      _SearchQueryChanged event, Emitter<ItemsListState> emit) async {
    if (state is ItemsListStateSuccess) {
      final currentState = state as ItemsListStateSuccess;
      final query = event.query.toLowerCase();
      
      List<Item> filteredItems = currentState.items;
      if (query.isNotEmpty) {
        filteredItems = currentState.items.where((item) {
          return item.name.toLowerCase().contains(query) ||
              (item.itemCode?.toLowerCase().contains(query) ?? false) ||
              (item.barcode?.toLowerCase().contains(query) ?? false);
        }).toList();
      }

      emit(currentState.copyWith(
        searchQuery: event.query,
        filteredItems: filteredItems,
      ));
    }
  }
}
