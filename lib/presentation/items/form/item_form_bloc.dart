import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/entities/item.dart';
import '../../../domain/usecases/item/create_item.dart';
import 'item_form_event.dart';
import 'item_form_state.dart';

class ItemFormBloc extends Bloc<ItemFormEvent, ItemFormState> {
  final CreateItemUseCase createItemUseCase;

  ItemFormBloc({required this.createItemUseCase})
      : super(ItemFormState.initial()) {
    on<_Started>(_onStarted);
    on<_NameChanged>(_onNameChanged);
    on<_ItemTypeChanged>(_onItemTypeChanged);
    on<_UnitChanged>(_onUnitChanged);
    on<_SalesPriceChanged>(_onSalesPriceChanged);
    on<_PurchasePriceChanged>(_onPurchasePriceChanged);
    on<_GstRateChanged>(_onGstRateChanged);
    on<_HsnCodeChanged>(_onHsnCodeChanged);
    on<_LowStockAlertToggled>(_onLowStockAlertToggled);
    on<_SaveRequested>(_onSaveRequested);
  }

  void _onStarted(_Started event, Emitter<ItemFormState> emit) {
    // Initialize form
  }

  void _onNameChanged(_NameChanged event, Emitter<ItemFormState> emit) {
    emit(state.copyWith(name: event.name));
  }

  void _onItemTypeChanged(_ItemTypeChanged event, Emitter<ItemFormState> emit) {
    emit(state.copyWith(itemType: event.type));
  }

  void _onUnitChanged(_UnitChanged event, Emitter<ItemFormState> emit) {
    emit(state.copyWith(unit: event.unit));
  }

  void _onSalesPriceChanged(
      _SalesPriceChanged event, Emitter<ItemFormState> emit) {
    emit(state.copyWith(salesPrice: event.price));
  }

  void _onPurchasePriceChanged(
      _PurchasePriceChanged event, Emitter<ItemFormState> emit) {
    emit(state.copyWith(purchasePrice: event.price));
  }

  void _onGstRateChanged(_GstRateChanged event, Emitter<ItemFormState> emit) {
    emit(state.copyWith(gstRate: event.rate));
  }

  void _onHsnCodeChanged(_HsnCodeChanged event, Emitter<ItemFormState> emit) {
    emit(state.copyWith(hsnCode: event.code));
  }

  void _onLowStockAlertToggled(
      _LowStockAlertToggled event, Emitter<ItemFormState> emit) {
    emit(state.copyWith(lowStockAlert: event.enabled));
  }

  Future<void> _onSaveRequested(
      _SaveRequested event, Emitter<ItemFormState> emit) async {
    // Validation
    if (state.name.isEmpty) {
      emit(state.copyWith(
        status: FormStatus.failure,
        errorMessage: 'Item name is required',
      ));
      return;
    }

    if (state.salesPrice < 0 || state.purchasePrice < 0) {
      emit(state.copyWith(
        status: FormStatus.failure,
        errorMessage: 'Prices cannot be negative',
      ));
      return;
    }

    emit(state.copyWith(status: FormStatus.loading));

    try {
      final item = Item(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: state.name,
        type: state.itemType,
        unit: state.unit,
        salesPrice: state.salesPrice,
        purchasePrice: state.purchasePrice,
        gstRate: state.gstRate,
        hsnCode: state.hsnCode ?? '',
        lowStockAlert: state.lowStockAlert,
        lowStockThreshold: state.lowStockThreshold,
        openingStock: state.openingStock ?? 0.0,
        currentStock: state.openingStock ?? 0.0,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      await createItemUseCase.execute(item);
      emit(state.copyWith(status: FormStatus.success));
    } catch (e) {
      emit(state.copyWith(
        status: FormStatus.failure,
        errorMessage: e.toString(),
      ));
    }
  }
}
