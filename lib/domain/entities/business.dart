class Business {
  final String id;
  final String name;
  final String? gstNumber;
  final String? panNumber;
  final Address address;
  final String contactNumber;
  final String? email;
  final String? logoPath;
  final DateTime createdAt;

  Business({
    required this.id,
    required this.name,
    this.gstNumber,
    this.panNumber,
    required this.address,
    required this.contactNumber,
    this.email,
    this.logoPath,
    required this.createdAt,
  });

  Business copyWith({
    String? id,
    String? name,
    String? gstNumber,
    String? panNumber,
    Address? address,
    String? contactNumber,
    String? email,
    String? logoPath,
    DateTime? createdAt,
  }) {
    return Business(
      id: id ?? this.id,
      name: name ?? this.name,
      gstNumber: gstNumber ?? this.gstNumber,
      panNumber: panNumber ?? this.panNumber,
      address: address ?? this.address,
      contactNumber: contactNumber ?? this.contactNumber,
      email: email ?? this.email,
      logoPath: logoPath ?? this.logoPath,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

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
