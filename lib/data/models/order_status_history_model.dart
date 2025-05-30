// // class OrderStatusHistory {
// //   final String status;
// //   final DateTime startDate;
// //   final DateTime endDate;
// //
// //   OrderStatusHistory({
// //     required this.status,
// //     required this.startDate,
// //     required this.endDate,
// //   });
// // }
//
//
// import '../../utils/constants/enum.dart';
//
// class OrderStatusHistory {
//   final NewOrderStatus status;
//   final DateTime startDate;
//   final DateTime? endDate;
//   final String? reason;
//
//   OrderStatusHistory({
//     required this.status,
//     required this.startDate,
//     this.endDate,
//     this.reason,
//   });
//
//   // to json
//   Map<String, dynamic> toJson() {
//     return {
//       'status': status.toString().split('.').last,
//       'startDate': startDate,
//       'endDate': endDate,
//       'reason': reason,
//     };
//   }
//
//   // fromJson
//   factory OrderStatusHistory.fromJson(Map<String, dynamic> data) {
//     return OrderStatusHistory(
//       status: NewOrderStatus.values.firstWhere(
//               (e) => e.toString() == 'NewOrderStatus.${data['status']}'),
//       startDate: data['startDate'].toDate(),
//       endDate: data['endDate']?.toDate(),
//       reason: data['reason'],
//     );
//   }
//
//   // toString
//   @override
//   String toString() {
//     return 'OrderStatusHistory(status: $status, startDate: $startDate, endDate: $endDate, reason: $reason)';
//   }
// }
import 'package:cloud_firestore/cloud_firestore.dart';

import '../../utils/constant/enum.dart';


class OrderStatusHistory {
  final NewOrderStatus status;
  final DateTime startDate;
  final DateTime? endDate;
  final String? reason;

  OrderStatusHistory({
    required this.status,
    required this.startDate,
    this.endDate,
    this.reason,
  });

  // to json
  Map<String, dynamic> toJson() {
    return {
      'status': status.toString().split('.').last, // Clean up enum string
      'startDate': Timestamp.fromDate(startDate), // Convert DateTime to Timestamp
      'endDate': endDate != null ? Timestamp.fromDate(endDate!) : null, // Convert DateTime to Timestamp (if not null)
      'reason': reason,
    };
  }

  // fromJson
  factory OrderStatusHistory.fromJson(Map<String, dynamic> data) {
    return OrderStatusHistory(
      status: NewOrderStatus.values.firstWhere(
              (e) => e.toString() == 'NewOrderStatus.${data['status']}'),
      startDate: (data['startDate'] as Timestamp).toDate(), // Convert Timestamp back to DateTime
      endDate: data['endDate'] != null ? (data['endDate'] as Timestamp).toDate() : null, // Convert Timestamp to DateTime
      reason: data['reason'],
    );
  }

  // toString
  @override
  String toString() {
    return 'OrderStatusHistory(status: $status, startDate: $startDate, endDate: $endDate, reason: $reason)';
  }
}
