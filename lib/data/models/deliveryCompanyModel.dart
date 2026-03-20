import 'package:cloud_firestore/cloud_firestore.dart';
import '../../utils/constant/enum.dart';

class DeliveryCompanyModel {
  final String id;
  String userName;
  final String email;
  String phone;
  String profilePicture;
  final Role role;
  final bool status;
  final DateTime createdAt;
  final DateTime updatedAt;

  /// ✅ FCM Tokens
  final List<String> fcmTokens;

  DeliveryCompanyModel({
    required this.id,
    required this.userName,
    required this.email,
    required this.phone,
    required this.profilePicture,
    this.role = Role.user,
    this.status = true,
    required this.createdAt,
    required this.updatedAt,
    this.fcmTokens = const [],
  });

  static List<String> nameParts(String fullName) => fullName.split(' ');

  static DeliveryCompanyModel empty() => DeliveryCompanyModel(
    id: '',
    userName: '',
    email: '',
    phone: '',
    profilePicture: '',
    role: Role.deliveryCompany,
    status: true,
    createdAt: DateTime.now(),
    updatedAt: DateTime.now(),
    fcmTokens: [],
  );

  factory DeliveryCompanyModel.fromFirestore(DocumentSnapshot doc) {
    final rawData = doc.data();

    if (rawData == null) {
      return DeliveryCompanyModel.empty();
    }

    final data = rawData as Map<String, dynamic>;

    Timestamp? createdTimestamp = data['createdAt'];
    Timestamp? updatedTimestamp = data['updatedAt'];

    return DeliveryCompanyModel(
      id: doc.id,
      userName: data['userName'] ?? '',
      email: data['email'] ?? '',
      phone: data['phone'] ?? '',
      profilePicture: data['profilePicture'] ?? '',
      role: RoleExtension.fromString(data['role'] ?? 'user'),
      status: data['status'] ?? true,
      createdAt: createdTimestamp?.toDate() ?? DateTime.now(),
      updatedAt: updatedTimestamp?.toDate() ?? DateTime.now(),
      fcmTokens: List<String>.from(data['fcmTokens'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userName': userName,
      'email': email,
      'phone': phone,
      'profilePicture': profilePicture,
      'role': role.name,
      'status': status,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.fromDate(updatedAt),
      'fcmTokens': fcmTokens,
    };
  }

  factory DeliveryCompanyModel.fromJson(Map<String, dynamic> data) {
    return DeliveryCompanyModel(
      id: data['id'] ?? '',
      userName: data['userName'] ?? '',
      email: data['email'] ?? '',
      phone: data['phone'] ?? '',
      profilePicture: data['profilePicture'] ?? '',
      role: RoleExtension.fromString(data['role'] ?? 'user'),
      status: data['status'] ?? true,
      createdAt: data['createdAt'] != null
          ? (data['createdAt'] is Timestamp
          ? (data['createdAt'] as Timestamp).toDate()
          : DateTime.tryParse(data['createdAt'].toString()) ??
          DateTime.now())
          : DateTime.now(),
      updatedAt: data['updatedAt'] != null
          ? (data['updatedAt'] is Timestamp
          ? (data['updatedAt'] as Timestamp).toDate()
          : DateTime.tryParse(data['updatedAt'].toString()) ??
          DateTime.now())
          : DateTime.now(),
      fcmTokens: List<String>.from(data['fcmTokens'] ?? []),
    );
  }

  @override
  String toString() {
    return 'DeliveryCompanyModel('
        'id: $id, '
        'userName: $userName, '
        'email: $email, '
        'phone: $phone, '
        'profilePicture: $profilePicture, '
        'role: $role, '
        'status: $status, '
        'createdAt: $createdAt, '
        'updatedAt: $updatedAt, '
        'fcmTokens: $fcmTokens'
        ')';
  }
}