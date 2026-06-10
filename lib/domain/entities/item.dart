enum ItemType { product, service }

class Item {
  final String id;
  final String name;
  final ItemType type;
  final String unit;
  final double salesPrice;
  final double purchasePrice;
  final double mrp;
  final double wholesalePrice;
  final int minWholesaleQty;
  final double openingStock;
  final double currentStock;
  final String gstRate;
  final String hsnCode;
  final double discountOnSales;
  final bool lowStockAlert;
  final int? lowStockThreshold;
  final String? itemCode;
  final String? barcode;
  final DateTime createdAt;
  final DateTime updatedAt;

  Item({
    required this.id,
    required this.name,
    required this.type,
    required this.unit,
    required this.salesPrice,
    required this.purchasePrice,
    this.mrp = 0.0,
    this.wholesalePrice = 0.0,
    this.minWholesaleQty = 0,
    this.openingStock = 0.0,
    this.currentStock = 0.0,
    this.gstRate = 'None',
    this.hsnCode = '',
    this.discountOnSales = 0.0,
    this.lowStockAlert = false,
    this.lowStockThreshold,
    this.itemCode,
    this.barcode,
    required this.createdAt,
    required this.updatedAt,
  });

  bool get isLowStock => lowStockAlert && currentStock <= (lowStockThreshold ?? 0);

  Item copyWith({
    String? id,
    String? name,
    ItemType? type,
    String? unit,
    double? salesPrice,
    double? purchasePrice,
    double? mrp,
    double? wholesalePrice,
    int? minWholesaleQty,
    double? openingStock,
    double? currentStock,
    String? gstRate,
    String? hsnCode,
    double? discountOnSales,
    bool? lowStockAlert,
    int? lowStockThreshold,
    String? itemCode,
    String? barcode,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Item(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      unit: unit ?? this.unit,
      salesPrice: salesPrice ?? this.salesPrice,
      purchasePrice: purchasePrice ?? this.purchasePrice,
      mrp: mrp ?? this.mrp,
      wholesalePrice: wholesalePrice ?? this.wholesalePrice,
      minWholesaleQty: minWholesaleQty ?? this.minWholesaleQty,
      openingStock: openingStock ?? this.openingStock,
      currentStock: currentStock ?? this.currentStock,
      gstRate: gstRate ?? this.gstRate,
      hsnCode: hsnCode ?? this.hsnCode,
      discountOnSales: discountOnSales ?? this.discountOnSales,
      lowStockAlert: lowStockAlert ?? this.lowStockAlert,
      lowStockThreshold: lowStockThreshold ?? this.lowStockThreshold,
      itemCode: itemCode ?? this.itemCode,
      barcode: barcode ?? this.barcode,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
