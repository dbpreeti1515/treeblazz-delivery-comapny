import 'package:cloud_firestore/cloud_firestore.dart';
import '../../utils/constant/enum.dart';
import 'address_model.dart';
import 'driver_delivery_history_model.dart';
import 'vechicle_info_model.dart';

// Define the Role enum

class DriverModel {
  final String? driverId;
  final String? userName;
  String? name;
  final String? email;
  String? phoneNumber;
  String? profilePicture;
  final AddressModel? address;
  final double? latitude;
  final double? longitude;
  final List<VehicleInfoModel>? vehicleInfoModel;
  final List<DriverDeliveryHistory>? deliveryHistory;
  final double? averageRating;
  final bool? assignedOrders;
  final bool? status;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? companyId;
  String? document;
  final Role? role;

  DriverModel({
    this.driverId,
    this.userName,
    this.name,
    this.email,
    this.phoneNumber,
    this.profilePicture,
    this.address,
    this.latitude,
    this.longitude,
    this.vehicleInfoModel,
    this.deliveryHistory,
    this.averageRating,
    this.assignedOrders,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.companyId,
    this.document,
    this.role,
  });

  DriverModel copyWith({
    String? driverId,
    String? userName,
    String? name,
    String? email,
    String? phoneNumber,
    String? profilePicture,
    AddressModel? address,
    double? latitude,
    double? longitude,
    List<VehicleInfoModel>? vehicleInfoModel,
    List<DriverDeliveryHistory>? deliveryHistory,
    double? averageRating,
    bool? assignedOrders,
    bool? status,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? companyId,
    String? document,
    Role? role,
  }) {
    return DriverModel(
      driverId: driverId ?? this.driverId,
      userName: userName ?? this.userName,
      name: name ?? this.name,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      profilePicture: profilePicture ?? this.profilePicture,
      address: address ?? this.address,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      vehicleInfoModel: vehicleInfoModel ?? this.vehicleInfoModel,
      deliveryHistory: deliveryHistory ?? this.deliveryHistory,
      averageRating: averageRating ?? this.averageRating,
      assignedOrders: assignedOrders ?? this.assignedOrders,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      companyId: companyId ?? this.companyId,
      document: document ?? this.document,
      role: role ?? this.role,
    );
  }

  factory DriverModel.fromJson(Map<String, dynamic> json) {
    return DriverModel(
      driverId: json['driverId'] as String?,
      userName: json['userName'] as String?,
      name: json['name'] as String?,
      email: json['email'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      profilePicture: json['profilePicture'] as String?,
      address: json['address'] != null
          ? AddressModel.fromJson(json['address'] as Map<String, dynamic>)
          : null,
      latitude: json['latitude'] != null
          ? (json['latitude'] as num).toDouble()
          : null,
      longitude: json['longitude'] != null
          ? (json['longitude'] as num).toDouble()
          : null,
      vehicleInfoModel: json['vehicleInfoModel'] != null
          ? (json['vehicleInfoModel'] as List)
              .map((e) => VehicleInfoModel.fromJson(e as Map<String, dynamic>))
              .toList()
          : null,
      deliveryHistory: json['deliveryHistory'] != null
          ? (json['deliveryHistory'] as List)
              .map((e) => DriverDeliveryHistory.fromJson(e))
              .toList()
          : null,
      averageRating: json['averageRating'] != null
          ? (json['averageRating'] as num).toDouble()
          : null,
      assignedOrders: json['assignedOrders'] as bool?,
      status: json['status'] as bool?,
      createdAt: json['createdAt'] != null
          ? (json['createdAt'] is Timestamp
              ? (json['createdAt'] as Timestamp).toDate()
              : DateTime.tryParse(json['createdAt'].toString()))
          : null,
      updatedAt: json['updatedAt'] != null
          ? (json['updatedAt'] is Timestamp
              ? (json['updatedAt'] as Timestamp).toDate()
              : DateTime.tryParse(json['updatedAt'].toString()))
          : null,
      companyId: json['companyId'] as String?,
      document: json['document'] as String?,
      role: json['role'] != null
          ? Role.values.firstWhere(
              (e) => e.toString() == 'Role.${json['role'] as String}')
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'driverId': driverId,
      'userName': userName,
      'name': name,
      'email': email,
      'phoneNumber': phoneNumber,
      'profilePicture': profilePicture,
      'address': address?.toJson(),
      'latitude': latitude,
      'longitude': longitude,
      'vehicleInfoModel': vehicleInfoModel?.map((e) => e.toJson()).toList(),
      'deliveryHistory': deliveryHistory?.map((e) => e.toJson()).toList(),
      'averageRating': averageRating,
      'assignedOrders': assignedOrders,
      'status': status,
      'createdAt': createdAt != null ? Timestamp.fromDate(createdAt!) : null,
      'updatedAt': updatedAt != null ? Timestamp.fromDate(updatedAt!) : null,
      'companyId': companyId,
      'document': document,
      'role': role?.toString().split('.').last,
    };
  }

  static DriverModel empty() {
    return DriverModel(
      driverId: '',
      userName: '',
      name: '',
      email: '',
      phoneNumber: '',
      profilePicture: '',
      address: AddressModel.empty(),
      latitude: 0.0,
      longitude: 0.0,
      vehicleInfoModel: [],
      deliveryHistory: [],
      averageRating: 0.0,
      assignedOrders: false,
      status: true,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      companyId: '',
      document: '',
      role: Role.driver,
    );
  }

  factory DriverModel.fromSnapshot(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;

    return DriverModel(
      driverId: data['driverId'] ??
          doc.id, // ✅ get from document field, or fallback to doc.id
      userName: data['userName'],
      name: data['name'],
      email: data['email'],
      phoneNumber: data['phoneNumber'],
      profilePicture: data['profilePicture'],
      address: data['address'] != null
          ? AddressModel.fromJson(data['address'])
          : null,
      latitude: data['latitude'] != null
          ? (data['latitude'] as num).toDouble()
          : null,
      longitude: data['longitude'] != null
          ? (data['longitude'] as num).toDouble()
          : null,
      vehicleInfoModel: data['vehicleInfoModel'] != null
          ? (data['vehicleInfoModel'] as List)
              .map((e) => VehicleInfoModel.fromJson(e))
              .toList()
          : null,
      deliveryHistory: data['deliveryHistory'] != null
          ? (data['deliveryHistory'] as List)
              .map((e) => DriverDeliveryHistory.fromJson(e))
              .toList()
          : null,
      averageRating: data['averageRating'] != null
          ? (data['averageRating'] as num).toDouble()
          : null,
      assignedOrders: data['assignedOrders'] as bool?,
      status: data['status'] as bool?,
      createdAt: data['createdAt'] != null
          ? (data['createdAt'] is Timestamp
              ? (data['createdAt'] as Timestamp).toDate()
              : DateTime.tryParse(data['createdAt'].toString()))
          : null,
      updatedAt: data['updatedAt'] != null
          ? (data['updatedAt'] is Timestamp
              ? (data['updatedAt'] as Timestamp).toDate()
              : DateTime.tryParse(data['updatedAt'].toString()))
          : null,
      companyId: data['companyId'] as String?,
      document: data['document'] as String?,
      role: data['role'] != null
          ? Role.values.firstWhere(
              (e) => e.toString() == 'Role.${data['role'] as String}')
          : null,
    );
  }
}
