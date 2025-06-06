import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:tb_company/data/models/rating_review_model.dart';
import 'package:tb_company/data/models/sub_order_model.dart';

import 'order_status_history_model.dart';

class OrderModel {
  final String id;
  final String userId;
  final List<SubOrderModel> subOrders;
  final DateTime placedAt;
  final List<OrderStatusHistory> statusHistory;

  OrderModel({
    required this.id,
    required this.userId,
    required this.subOrders,
    required this.placedAt,
    required this.statusHistory,
  });

  static OrderModel empty() => OrderModel(
    id: '',
    userId: '',
    subOrders: [],
    placedAt: DateTime.now(),
    statusHistory: [],
  );

  // fromSnapshot factory method
  OrderModel copyWith({
    String? id,
    String? userId,
    List<SubOrderModel>? subOrders,
    DateTime? placedAt,
    List<OrderStatusHistory>? statusHistory,
    RatingReviewModel? driverReview,
  }) {
    return OrderModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      subOrders: subOrders ?? this.subOrders,
      placedAt: placedAt ?? this.placedAt,
      statusHistory: statusHistory ?? this.statusHistory,

    );
  }
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'subOrders': subOrders.map((e) => e.toJson()).toList(),
      'placedAt': placedAt.toIso8601String(),
      'statusHistory': statusHistory.map((e) => e.toJson()).toList(),
    };
  }
  factory OrderModel.fromSnapshot(DocumentSnapshot<Map<String, dynamic>> snapshot) {
    final data = snapshot.data();
    if (data == null) return OrderModel.empty();

    DateTime parsePlacedAt;
    final placedAtData = data['placedAt'];

    if (placedAtData is Timestamp) {
      parsePlacedAt = placedAtData.toDate();
    } else if (placedAtData is String) {
      parsePlacedAt = DateTime.tryParse(placedAtData) ?? DateTime.now();
    } else {
      parsePlacedAt = DateTime.now();
    }

    return OrderModel(
      id: snapshot.id,
      userId: data['userId'] ?? '',
      subOrders: (data['subOrders'] as List<dynamic>? ?? [])
          .map((e) => SubOrderModel.fromJson(Map<String, dynamic>.from(e)))
          .toList(),
      placedAt: parsePlacedAt,
      statusHistory: (data['statusHistory'] as List<dynamic>? ?? [])
          .map((e) => OrderStatusHistory.fromJson(Map<String, dynamic>.from(e)))
          .toList(),
    );
  }

}