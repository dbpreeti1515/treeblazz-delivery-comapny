import 'package:tb_company/utils/constant/enum.dart';

class OrderAddressModel {
  String? addressId;
  String? userName;
  String? phoneNumber;
  String address;
  String city;
  String state;
  String country;
  num latitude;
  num longitude;
  AddressType addressType;
  bool isDefault;

  OrderAddressModel({
    this.addressId,
    this.userName,
    this.phoneNumber,
    required this.address,
    this.city = '',
    this.state = '',
    this.country = '',
    this.latitude = 0.0,
    this.longitude = 0.0,
    this.addressType = AddressType.home,
    this.isDefault = false,
  });

  OrderAddressModel copyWith({
    String? addressId,
    String? userName,
    String? phoneNumber,
    String? address,
    String? city,
    String? state,
    String? country,
    num? latitude,
    num? longitude,
    AddressType? addressType,
    bool? isDefault,
  }) {
    return OrderAddressModel(
      addressId: addressId ?? this.addressId,
      userName: userName ?? this.userName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      address: address ?? this.address,
      city: city ?? this.city,
      state: state ?? this.state,
      country: country ?? this.country,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      addressType: addressType ?? this.addressType,
      isDefault: isDefault ?? this.isDefault,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'addressId': addressId,
      'userName': userName,
      'phoneNumber': phoneNumber,
      'address': address,
      'city': city,
      'state': state,
      'country': country,
      'latitude': latitude,
      'longitude': longitude,
      'addressType': addressType.toString().split('.').last,
      'isDefault': isDefault,
    };
  }

  static OrderAddressModel fromJson(Map<String, dynamic> json) =>
      OrderAddressModel(
        addressId: json['addressId'] ?? '',
        userName: json['userName'] ?? '',
        phoneNumber: json['phoneNumber'] ?? '',
        address: json['address'] ?? '',
        city: json['city'] ?? '',
        state: json['state'] ?? '',
        country: json['country'] ?? '',
        latitude: json['latitude'] ?? 0.0,
        longitude: json['longitude'] ?? 0.0,
        addressType: AddressType.values.firstWhere(
          (element) =>
              element.toString() == 'AddressType.${json['addressType']}',
          orElse: () => AddressType.home,
        ),
        isDefault: json['isDefault'] ?? false,
      );

  static OrderAddressModel empty() {
    return OrderAddressModel(
      addressId: '',
      userName: '',
      phoneNumber: '',
      address: '',
      city: '',
      state: '',
      country: '',
      latitude: 0.0,
      longitude: 0.0,
      addressType: AddressType.home,
      isDefault: false,
    );
  }
}
