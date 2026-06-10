import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../domain/entities/item.dart';

part 'item_form_state.freezed.dart';

enum FormStatus { initial, loading, success, failure }

@freezed
class ItemFormState with _$ItemFormState {
  const factory ItemFormState({
    required String name,
    required ItemType itemType,
    required String unit,
    required double salesPrice,
    required double purchasePrice,
    double? mrp,
    double? wholesalePrice,
    int? minWholesaleQty,
    required String gstRate,
    String? hsnCode,
    double? discountOnSales,
    double? openingStock,
    DateTime? asOfDate,
    String? itemCode,
    String? barcode,
    required bool lowStockAlert,
    int? lowStockThreshold,
    required FormStatus status,
    String? errorMessage,
  }) = _ItemFormState;

  factory ItemFormState.initial() => const ItemFormState(
        name: '',
        itemType: ItemType.product,
        unit: 'PCS',
        salesPrice: 0.0,
        purchasePrice: 0.0,
        gstRate: 'None',
        lowStockAlert: false,
        status: FormStatus.initial,
      );
}
