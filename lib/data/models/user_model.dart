import 'package:cloud_firestore/cloud_firestore.dart';
import '../../utils/constant/enum.dart';

class DeliveryCompanyModel {
  final String id;
  final String userName;
  final String email;
  final String phone;
  final String profilePicture;
  final Role role; // Using Role enum for role field
  final bool status; // New status field
  final DateTime createdAt; // New createdAt field
  final DateTime updatedAt; // New updatedAt field

  DeliveryCompanyModel({
    required this.id,
    required this.userName,
    required this.email,
    required this.phone,
    required this.profilePicture,
    this.role = Role.user, // Default to 'user' role
    this.status = true, // Default to active (true)
    required this.createdAt, // Required createdAt
    required this.updatedAt, // Required updatedAt
  });

  // Static function to split full name into first and last name.
  static List<String> nameParts(fullName) => fullName.split(' ');

  // Static function to create an empty delivery model
  static DeliveryCompanyModel empty() => DeliveryCompanyModel(
    id: '',
    userName: '',
    email: '',
    phone: '',
    profilePicture: '',
    role: Role.user, // Default empty role as 'user'
    status: true, // Default empty status as true
    createdAt: DateTime.now(), // Default current DateTime
    updatedAt: DateTime.now(), // Default current DateTime
  );

  // Factory to create DeliveryCompanyModel from Firestore DocumentSnapshot
  factory DeliveryCompanyModel.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

    return DeliveryCompanyModel(
      id: doc.id,
      userName: data['userName'] ?? '',
      email: data['email'] ?? '',
      phone: data['phone'] ?? '',
      profilePicture: data['profilePicture'] ?? '',
      role: RoleExtension.fromString(data['role'] ?? 'user'), // Convert string to Role enum
      status: data['status'] ?? true, // Default to true if status is missing
      createdAt: (data['createdAt'] as Timestamp).toDate(), // Convert Firestore Timestamp to DateTime
      updatedAt: (data['updatedAt'] as Timestamp).toDate(), // Convert Firestore Timestamp to DateTime
    );
  }

// Convert DeliveryCompanyModel to JSON for Firestore storage
  Map<String, dynamic> toJson() {
    return {
      'id': id,  // Add 'id' to the JSON map
      'userName': userName,
      'email': email,
      'phone': phone,
      'profilePicture': profilePicture,
      'role': role.name, // Convert Role enum to string
      'status': status, // Include status in JSON
      'createdAt': Timestamp.fromDate(createdAt), // Convert DateTime to Firestore Timestamp
      'updatedAt': Timestamp.fromDate(updatedAt), // Convert DateTime to Firestore Timestamp
    };
  }

}
