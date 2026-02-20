class AddressModel {
  final String streetAddress;
  final String city;
  final String state;
  final String zipCode;

  AddressModel({
    required this.streetAddress,
    required this.city,
    required this.state,
    required this.zipCode,
  });

  factory AddressModel.fromJson(Map<String, dynamic> json) {
    return AddressModel(
      streetAddress: json['streetAddress'] as String? ?? '',
      city: json['city'] as String? ?? '',
      state: json['state'] as String? ?? '',
      zipCode: json['zipCode'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'streetAddress': streetAddress,
      'city': city,
      'state': state,
      'zipCode': zipCode,
    };
  }

  static AddressModel empty() {
    return AddressModel(
      streetAddress: '',
      city: '',
      state: '',
      zipCode: '',
    );
  }
}
