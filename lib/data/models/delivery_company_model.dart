import 'package:cloud_firestore/cloud_firestore.dart';
import '../../utils/constant/enum.dart';
import 'document_verification_model.dart';

class DeliveryCompanyModel {
  final String id;
  String userName;
  final String email;
  String mobile;
  String profilePicture;
  final Role role;
  final bool status;
  final DateTime createdAt;
  final DateTime updatedAt;
  DocumentInfo? documentInfo;
  bool isVerified;
  bool pushNotifications;
  final List<String> fcmTokens;

  DeliveryCompanyModel({
    required this.id,
    required this.userName,
    required this.email,
    required this.mobile,
    required this.profilePicture,
    this.role = Role.user,
    this.status = true,
    required this.createdAt,
    required this.updatedAt,
    this.documentInfo,
    this.isVerified = false,
    this.pushNotifications = true,
    this.fcmTokens = const [],
  });

  factory DeliveryCompanyModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>?;

    if (data == null) {
      return DeliveryCompanyModel.empty();
    }

    return DeliveryCompanyModel(
      id: doc.id,
      userName: data['userName'] ?? '',
      email: data['email'] ?? '',
      mobile: data['mobile'] ?? '',
      profilePicture: data['profilePicture'] ?? '',
      role: RoleExtension.fromString(data['role'] ?? 'user'),
      status: data['status'] ?? true,
      createdAt:
      (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      updatedAt:
      (data['updatedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),

      /// ✅ Document parsing
      documentInfo: data['documentInfo'] != null
          ? DocumentInfo.fromJson(
          data['documentInfo'] as Map<String, dynamic>)
          : null,

      isVerified: data['isVerified'] ?? false,
      pushNotifications: data['pushNotifications'] ?? true,
      fcmTokens: List<String>.from(data['fcmTokens'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userName': userName,
      'email': email,
      'mobile': mobile,
      'profilePicture': profilePicture,
      'role': role.name,
      'status': status,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.fromDate(updatedAt),

      /// ✅ Document
      'documentInfo': documentInfo?.toJson(),

      'isVerified': isVerified,
      'pushNotifications': pushNotifications,
      'fcmTokens': fcmTokens,
    };
  }

  static DeliveryCompanyModel empty() => DeliveryCompanyModel(
    id: '',
    userName: '',
    email: '',
    mobile: '',
    profilePicture: '',
    role: Role.deliveryCompany,
    status: true,
    createdAt: DateTime.now(),
    updatedAt: DateTime.now(),
    documentInfo: null,
    isVerified: false,
    pushNotifications: true,
    fcmTokens: [],
  );
}

class DocumentInfo {
  List<String> documentUrls;
  DateTime uploadDate;
  DocumentVerificationStatus verificationStatus;
  String? comment; // ✅ renamed

  DocumentInfo({
    required this.documentUrls,
    required this.uploadDate,
    this.verificationStatus = DocumentVerificationStatus.pending,
    this.comment,
  });

  Map<String, dynamic> toJson() {
    return {
      'documentUrls': documentUrls,
      'uploadDate': Timestamp.fromDate(uploadDate),
      'verificationStatus': verificationStatus.name,
      'comment': comment, // ✅ updated
    };
  }

  factory DocumentInfo.fromJson(Map<String, dynamic> data) {
    return DocumentInfo(
      documentUrls: List<String>.from(data['documentUrls'] ?? []),
      uploadDate: data['uploadDate'] != null
          ? (data['uploadDate'] is Timestamp
          ? (data['uploadDate'] as Timestamp).toDate()
          : DateTime.parse(data['uploadDate']))
          : DateTime.now(),
      verificationStatus: DocumentVerificationStatus.values.firstWhere(
            (e) => e.name == (data['verificationStatus'] ?? 'pending'),
        orElse: () => DocumentVerificationStatus.pending,
      ),
      comment: data['comment'], // ✅ updated
    );
  }
}