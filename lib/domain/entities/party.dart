enum PartyType { customer, supplier }

enum BalanceType { iReceive, iPay }

class Address {
  final String street;
  final String city;
  final String state;
  final String pincode;
  final String? landmark;

  Address({
    required this.street,
    required this.city,
    required this.state,
    required this.pincode,
    this.landmark,
  });

  String get fullAddress => [
        street,
        landmark,
        city,
        state,
        pincode,
      ].where((e) => e != null && e.isNotEmpty).join(', ');

  Address copyWith({
    String? street,
    String? city,
    String? state,
    String? pincode,
    String? landmark,
  }) {
    return Address(
      street: street ?? this.street,
      city: city ?? this.city,
      state: state ?? this.state,
      pincode: pincode ?? this.pincode,
      landmark: landmark ?? this.landmark,
    );
  }
}

class Party {
  final String id;
  final String name;
  final String contactNumber;
  final PartyType type;
  final String? gstNumber;
  final String? panNumber;
  final Address? billingAddress;
  final double openingBalance;
  final BalanceType balanceType;
  final int creditPeriodDays;
  final double creditLimit;
  final double currentBalance;
  final String? partyCategory;
  final Map<String, dynamic>? customFields;
  final String? contactPersonName;
  final String? contactPersonPhone;
  final String? contactPersonEmail;
  final bool isSharedLedger;
  final DateTime createdAt;
  final DateTime updatedAt;

  Party({
    required this.id,
    required this.name,
    required this.contactNumber,
    required this.type,
    this.gstNumber,
    this.panNumber,
    this.billingAddress,
    this.openingBalance = 0.0,
    this.balanceType = BalanceType.iReceive,
    this.creditPeriodDays = 0,
    this.creditLimit = 0.0,
    this.currentBalance = 0.0,
    this.partyCategory,
    this.customFields,
    this.contactPersonName,
    this.contactPersonPhone,
    this.contactPersonEmail,
    this.isSharedLedger = false,
    required this.createdAt,
    required this.updatedAt,
  });

  bool get hasOutstanding => currentBalance > 0;
  bool get isCreditLimitExceeded => currentBalance > creditLimit && creditLimit > 0;

  Party copyWith({
    String? id,
    String? name,
    String? contactNumber,
    PartyType? type,
    String? gstNumber,
    String? panNumber,
    Address? billingAddress,
    double? openingBalance,
    BalanceType? balanceType,
    int? creditPeriodDays,
    double? creditLimit,
    double? currentBalance,
    String? partyCategory,
    Map<String, dynamic>? customFields,
    String? contactPersonName,
    String? contactPersonPhone,
    String? contactPersonEmail,
    bool? isSharedLedger,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Party(
      id: id ?? this.id,
      name: name ?? this.name,
      contactNumber: contactNumber ?? this.contactNumber,
      type: type ?? this.type,
      gstNumber: gstNumber ?? this.gstNumber,
      panNumber: panNumber ?? this.panNumber,
      billingAddress: billingAddress ?? this.billingAddress,
      openingBalance: openingBalance ?? this.openingBalance,
      balanceType: balanceType ?? this.balanceType,
      creditPeriodDays: creditPeriodDays ?? this.creditPeriodDays,
      creditLimit: creditLimit ?? this.creditLimit,
      currentBalance: currentBalance ?? this.currentBalance,
      partyCategory: partyCategory ?? this.partyCategory,
      customFields: customFields ?? this.customFields,
      contactPersonName: contactPersonName ?? this.contactPersonName,
      contactPersonPhone: contactPersonPhone ?? this.contactPersonPhone,
      contactPersonEmail: contactPersonEmail ?? this.contactPersonEmail,
      isSharedLedger: isSharedLedger ?? this.isSharedLedger,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
