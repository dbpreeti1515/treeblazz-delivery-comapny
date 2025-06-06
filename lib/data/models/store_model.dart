// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:tb_patner/data/models/document_verification_model.dart';
//
// import 'address_model.dart';
//
// class StoreModel {
//   final String id;
//   String storeName;
//   String userName;
//   final String email;
//   List<AddressModel> address;
//   final String mobile;
//   String description;
//   String profilePicture;
//   List<String> storeImages;
//   List<DocumentStatus> storeDocuments; // Update to store DocumentStatus objects
//   double averageRating;
//   final String paySwifterAccount;
//   bool openOrClose;
//   bool isVerified;
//   bool pushNotifications;
//
//   StoreModel({
//     required this.id,
//     required this.storeName,
//     required this.userName,
//     required this.email,
//     required this.mobile,
//     required this.address,
//     this.description = "",
//     required this.profilePicture,
//     required this.storeImages,
//     required this.storeDocuments, // Update parameter
//     this.paySwifterAccount = "",
//     this.openOrClose = true,
//     this.isVerified = false,
//     this.averageRating = 5.0,
//     this.pushNotifications = true,
//   });
//
//   static StoreModel empty() => StoreModel(
//         id: "",
//         storeName: "",
//         userName: "",
//         email: "",
//         mobile: "",
//         profilePicture: "",
//         address: [],
//         storeImages: [],
//         storeDocuments: [], // Initialize with empty list
//       );
//
//   factory StoreModel.fromFirestore(DocumentSnapshot doc) {
//     Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
//
//     return StoreModel(
//       id: doc.id,
//       storeName: data['storeName'] ?? '',
//       userName: data['userName'] ?? '',
//       email: data['email'] ?? '',
//       mobile: data['mobile'] ?? '',
//       address: (data['address'] as List)
//           .map((item) => AddressModel.fromJson(item))
//           .toList(),
//       description: data['description'] ?? '',
//       profilePicture: data['profilePicture'] ?? '',
//       storeImages: List<String>.from(data['storeImages'] ?? []),
//       storeDocuments: (data['storeDocuments'] as List)
//           .map((item) => DocumentStatus.fromJson(item))
//           .toList(), // Deserialize DocumentStatus objects
//       paySwifterAccount: data['paySwifterAccount'] ?? '',
//       openOrClose: data['openOrClose'] ?? true,
//       isVerified: data['isVerified'] ?? false,
//       averageRating: (data['averageRating'] ?? 5.0).toDouble(),
//       pushNotifications: data['pushNotifications'] ?? true,
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       'storeName': storeName,
//       'userName': userName,
//       'email': email,
//       'mobile': mobile,
//       'address': address.map((a) => a.toJson()).toList(),
//       'description': description,
//       'profilePicture': profilePicture,
//       'storeImages': storeImages,
//       'storeDocuments': storeDocuments
//           .map((d) => d.toJson())
//           .toList(), // Serialize DocumentStatus objects
//       'paySwifterAccount': paySwifterAccount,
//       'openOrClose': openOrClose,
//       'isVerified': isVerified,
//       'averageRating': averageRating,
//       'pushNotifications': pushNotifications,
//     };
//   }
//
//   @override
//   String toString() {
//     return 'StoreModel(id: $id, storeName: $storeName, userName: $userName, email: $email, mobile: $mobile, address: ${address.map((a) => a.toString()).join(', ')}, description: $description, profilePicture: $profilePicture, storeImages: ${storeImages.join(', ')}, storeDocuments: ${storeDocuments.map((d) => d.toString()).join(', ')}, averageRating: $averageRating, paySwifterAccount: $paySwifterAccount, openOrClose: ${openOrClose ? 'Open' : 'Close'}, isVerified: $isVerified, pushNotifications: $pushNotifications)';
//   }
// }
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../utils/constant/enum.dart';

import 'address_model.dart';
import 'document_verification_model.dart';

class StoreModel {
  final String id;
  String storeName;
  String userName;
  final String email;
  List<AddressModel> address;
  final String mobile;
  String description;
  String profilePicture;
  List<String> storeImages;
  List<DocumentStatus> storeDocuments; // Update to store DocumentStatus objects
  double averageRating;
  final String paySwifterAccount;
  bool openOrClose;
  bool isVerified;
  bool pushNotifications;
  Role role; // Updated field to Role enum
  DateTime? createdAt; // New field
  DateTime? updatedAt; // New field

  StoreModel({
    required this.id,
    required this.storeName,
    required this.userName,
    required this.email,
    required this.mobile,
    required this.address,
    this.description = "",
    required this.profilePicture,
    required this.storeImages,
    required this.storeDocuments, // Update parameter
    this.paySwifterAccount = "",
    this.openOrClose = true,
    this.isVerified = false,
    this.averageRating = 5.0,
    this.pushNotifications = true,
    this.role = Role.user, // Default to 'user' role
    this.createdAt,
    this.updatedAt,
  });

  static StoreModel empty() => StoreModel(
    id: "",
    storeName: "",
    userName: "",
    email: "",
    mobile: "",
    profilePicture: "",
    address: [],
    storeImages: [],
    storeDocuments: [], // Initialize with empty list
    role: Role.user, // Default role as 'user'
  );

  factory StoreModel.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

    Timestamp? createdTimestamp = data['createdAt'] as Timestamp?;
    Timestamp? updatedTimestamp = data['updatedAt'] as Timestamp?;

    return StoreModel(
      id: doc.id,
      storeName: data['storeName'] ?? '',
      userName: data['userName'] ?? '',
      email: data['email'] ?? '',
      mobile: data['mobile'] ?? '',
      address: (data['address'] as List)
          .map((item) => AddressModel.fromJson(item))
          .toList(),
      description: data['description'] ?? '',
      profilePicture: data['profilePicture'] ?? '',
      storeImages: List<String>.from(data['storeImages'] ?? []),
      storeDocuments: (data['storeDocuments'] as List)
          .map((item) => DocumentStatus.fromJson(item))
          .toList(),
      paySwifterAccount: data['paySwifterAccount'] ?? '',
      openOrClose: data['openOrClose'] ?? true,
      isVerified: data['isVerified'] ?? false,
      averageRating: (data['averageRating'] ?? 5.0).toDouble(),
      pushNotifications: data['pushNotifications'] ?? true,
      role: RoleExtension.fromString(data['role'] ?? 'user'),
      createdAt: createdTimestamp?.toDate(),
      updatedAt: updatedTimestamp?.toDate(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'storeName': storeName,
      'userName': userName,
      'email': email,
      'mobile': mobile,
      'address': address.map((a) => a.toJson()).toList(),
      'description': description,
      'profilePicture': profilePicture,
      'storeImages': storeImages,
      'storeDocuments': storeDocuments.map((d) => d.toJson()).toList(),
      'paySwifterAccount': paySwifterAccount,
      'openOrClose': openOrClose,
      'isVerified': isVerified,
      'averageRating': averageRating,
      'pushNotifications': pushNotifications,
      'role': role.name,
      'createdAt': createdAt != null ? createdAt!.toUtc() : null,
      'updatedAt': updatedAt != null ? updatedAt!.toUtc() : null,
    };
  }

  @override
  String toString() {
    return 'StoreModel(id: $id, storeName: $storeName, userName: $userName, email: $email, mobile: $mobile, address: ${address.map((a) => a.toString()).join(', ')}, description: $description, profilePicture: $profilePicture, storeImages: ${storeImages.join(', ')}, storeDocuments: ${storeDocuments.map((d) => d.toString()).join(', ')}, averageRating: $averageRating, paySwifterAccount: $paySwifterAccount, openOrClose: ${openOrClose ? 'Open' : 'Close'}, isVerified: $isVerified, pushNotifications: $pushNotifications, role: $role, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

