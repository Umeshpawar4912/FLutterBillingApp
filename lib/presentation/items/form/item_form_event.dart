import 'package:freezed_annotation/freezed_annotation.dart';

part 'item_form_event.freezed.dart';

@freezed
class ItemFormEvent with _$ItemFormEvent {
  const factory ItemFormEvent.started() = _Started;
  const factory ItemFormEvent.itemTypeChanged(int index) = _ItemTypeChanged;
  const factory ItemFormEvent.nameChanged(String name) = _NameChanged;
  const factory ItemFormEvent.unitChanged(String unit) = _UnitChanged;
  const factory ItemFormEvent.salesPriceChanged(String price) = _SalesPriceChanged;
  const factory ItemFormEvent.purchasePriceChanged(String price) = _PurchasePriceChanged;
  const factory ItemFormEvent.mrpChanged(String price) = _MrpChanged;
  const factory ItemFormEvent.wholesalePriceChanged(String price) = _WholesalePriceChanged;
  const factory ItemFormEvent.minWholesaleQtyChanged(String qty) = _MinWholesaleQtyChanged;
  const factory ItemFormEvent.openingStockChanged(String stock) = _OpeningStockChanged;
  const factory ItemFormEvent.gstRateChanged(String rate) = _GstRateChanged;
  const factory ItemFormEvent.hsnCodeChanged(String code) = _HsnCodeChanged;
  const factory ItemFormEvent.discountOnSalesChanged(String discount) = _DiscountOnSalesChanged;
  const factory ItemFormEvent.lowStockAlertToggled(bool enabled) = _LowStockAlertToggled;
  const factory ItemFormEvent.lowStockThresholdChanged(String threshold) = _LowStockThresholdChanged;
  const factory ItemFormEvent.barcodeScanned(String barcode) = _BarcodeScanned;
  const factory ItemFormEvent.saveItemRequested() = _SaveItemRequested;
  const factory ItemFormEvent.deleteItemRequested(String itemId) = _DeleteItemRequested;
}
