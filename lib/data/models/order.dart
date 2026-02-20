import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:tb_company/data/models/order_address_model.dart';
import 'package:tb_company/data/models/rating_review_model.dart';
import 'package:tb_company/data/models/sub_order_model.dart';
import 'package:tb_company/data/models/user_model.dart';

import '../../utils/constant/enum.dart';
import 'order_item_model.dart';
import 'order_status_history_model.dart';

// class Order {
//   final String id;
//   final String price;
//   final String date;
//   final String time;
//   final String img;

//   Order({
//     required this.id,
//     required this.price,
//     required this.date,
//     required this.time,
//     required this.img,
//   });
// }

class Orders {
  final String id;
  final String headOrderId;
  final String date;
  final String time;
  final PaymentMode paymentMode;
  final List<SubOrderModel> subOrders;
  final List<OrderItemModel> products;
  final OrderStatus status;
  final double subTotal;
  final double tax;
  final double deliveryCharges;
  final double discount;
  final double total;
  final OrderAddressModel deliveryAddress;
  final OrderAddressModel pickupAddress;
  final String storeId;
  final String assignedDriver;

  // New field
  final String userId; // New field

  Orders({
    required this.id,
    required this.headOrderId,
    required this.assignedDriver,
    required this.date,
    required this.time,
    required this.paymentMode,
    required this.subOrders,
    required this.status,
    required this.subTotal,
    required this.tax,
    required this.deliveryCharges,
    required this.discount,
    required this.total,
    required this.deliveryAddress,
    required this.products,
    required this.storeId,
    required this.pickupAddress,
    // Added to constructor
    required this.userId, // Added to constructor
  });
}

class NewOrderModel {
  final String id;
  final DateTime orderDateTime;
  final List<CartItemModel> items;
  final String status;
  final List<OrderStatusHistory> statusHistory;
  final String storeId; // Help to get Store
  final String storeName;
  final String paymentId;
  final String cupon;
  final double subTotal;
  final double tax;
  final double deliveryCharges;
  final double discount;
  final double total;
  final String deliveryAddress;
  final UserModel user;
  final RatingReviewModel review;

  NewOrderModel({
    required this.id,
    required this.orderDateTime,
    required this.items,
    required this.status,
    required this.statusHistory,
    required this.storeId,
    required this.storeName,
    required this.paymentId,
    required this.cupon,
    required this.subTotal,
    required this.tax,
    required this.deliveryCharges,
    required this.discount,
    required this.total,
    required this.deliveryAddress,
    required this.user,
    required this.review,
  });
}

class CartModel {
  final String userId;
  final List<String> storeId;
  final List<CartItemModel> items;
  final String? promoCode;
  final dynamic subTotal;
  final dynamic tax;
  final dynamic discount;
  final dynamic shipping;
  final dynamic total;

  CartModel({
    required this.userId,
    required this.storeId,
    required this.items,
    this.promoCode,
    required this.subTotal,
    required this.tax,
    required this.discount,
    required this.shipping,
    required this.total,
  });

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'storeId': storeId,
      'items': items.map((item) => item.toJson()).toList(),
      'promoCode': promoCode,
      'subTotal': subTotal,
      'tax': tax,
      'discount': discount,
      'shipping': shipping,
      'total': total,
    };
  }

  static CartModel empty() => CartModel(
        userId: '',
        storeId: [],
        items: [],
        promoCode: '',
        subTotal: 0,
        tax: 0,
        discount: 0,
        shipping: 0,
        total: 0,
      );

  factory CartModel.fromJson(Map<String, dynamic> data) {
    return CartModel(
      userId: data['userId'],
      storeId: List<String>.from(data['storeId']),
      items: (data['items'] as List)
          .map((item) => CartItemModel.fromJson(item))
          .toList(),
      promoCode: data['promoCode'],
      subTotal: data['subTotal'],
      tax: data['tax'],
      discount: data['discount'],
      shipping: data['shipping'],
      total: data['total'],
    );
  }

  @override
  String toString() {
    return 'CartModel{userId: $userId, storeId: $storeId, items: $items, promoCode: $promoCode, subTotal: $subTotal, tax: $tax, discount: $discount, shipping: $shipping, total: $total}';
  }
}
// class CartModel {
//   final String userId;
//   final String storeId;
//   final List<CartItemModel> items;
//   final String? promoCode;
//   final dynamic subTotal;
//   final dynamic tax;
//   final dynamic discount;
//   final dynamic shipping;
//   final dynamic total;
//
//   CartModel({
//     required this.userId,
//     required this.storeId,
//     required this.items,
//     this.promoCode,
//     required this.subTotal,
//     required this.tax,
//     required this.discount,
//     required this.shipping,
//     required this.total,
//   });
//
//   // to json
//   Map<String, dynamic> toJson() {
//     return {
//       'userId': userId,
//       'storeId': storeId,
//       'items': items.map((item) => item.toJson()).toList(),
//       'promoCode': promoCode,
//       'subTotal': subTotal,
//       'tax': tax,
//       'discount': discount,
//       'shipping': shipping,
//       'total': total,
//     };
//   }
//
//   // static function to create an empty cart model
//   static CartModel empty() => CartModel(
//     userId: '',
//     storeId: '',
//     items: [],
//     promoCode: '',
//     subTotal: 0,
//     tax: 0,
//     discount: 0,
//     shipping: 0,
//     total: 0,
//   );
//
//   // fromJson
//   factory CartModel.fromJson(Map<String, dynamic> data) {
//     return CartModel(
//       userId: data['userId'],
//       storeId: data['storeId'],
//       items: (data['items'] as List)
//           .map((item) => CartItemModel.fromJson(item))
//           .toList(),
//       promoCode: data['promoCode'],
//       subTotal: data['subTotal'],
//       tax: data['tax'],
//       discount: data['discount'],
//       shipping: data['shipping'],
//       total: data['total'],
//     );
//   }
//
//   // toString Method
//   @override
//   String toString() {
//     return 'CartModel{userId: $userId, storeId: $storeId, items: $items, promoCode: $promoCode, subTotal: $subTotal, tax: $tax, discount: $discount, shipping: $shipping, total: $total}';
//   }
// }

class CartItemModel {
  final CartItemProduct product;
  int quantity;
  dynamic rating;

  CartItemModel({
    required this.product,
    required this.quantity,
    this.rating,
  });

  // to json
  Map<String, dynamic> toJson() {
    return {
      'product': product.toJson(),
      'quantity': quantity,
      "rating": rating ?? 0.0,
    };
  }

  // fromJson
  factory CartItemModel.fromJson(Map<String, dynamic> data) {
    return CartItemModel(
      product: CartItemProduct.fromJson(data['product']),
      quantity: data['quantity'] ?? 0,
      rating: data['rating'] ?? 0.0,
    );
  }

  // toString
  @override
  String toString() {
    return 'CartItemModel{product: $product, quantity: $quantity, rating: $rating}';
  }
}

class CartItemProduct {
  final String id;
  final String name;
  final double price;
  int availableQuantity;
  final String thumbnailImg;
  final double thcPercentage;
  final double cbdPercentage;
  final String storeId;
  final String storeName;
  RatingReviewModel? ratingReview;

  CartItemProduct({
    required this.id,
    required this.name,
    required this.price,
    required this.availableQuantity,
    required this.thumbnailImg,
    required this.thcPercentage,
    required this.cbdPercentage,
    required this.storeId,
    required this.storeName,
    required this.ratingReview,
  });

  // Empty Helper Function
  static CartItemProduct empty() => CartItemProduct(
        id: "",
        name: "",
        price: 0.0,
        availableQuantity: 0,
        thumbnailImg: "",
        thcPercentage: 0.0,
        cbdPercentage: 0.0,
        storeId: "",
        storeName: "",
        ratingReview: RatingReviewModel.empty(),
      );

  // Conver Model to Json strucutre so that you can store data in Firestore
  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "price": price,
      "availableQuantity": availableQuantity,
      "thumbnailImg": thumbnailImg,
      "thcPercentage": thcPercentage,
      "cbdPercentage": cbdPercentage,
      "storeId": storeId,
      "storeName": storeName,
      "ratingReview": ratingReview!.toJson(),
    };
  }

  // Map Json oriented document snapshot from Firesbase to CategoryModel
  factory CartItemProduct.fromSnapshot(
      DocumentSnapshot<Map<String, dynamic>> json) {
    if (json.data() == null) return CartItemProduct.empty();

    final data = json.data()!;

    return CartItemProduct(
      id: json.id,
      name: data['name'] ?? "",
      price: (data['price'] as num?)?.toDouble() ?? 0.0,
      availableQuantity: data['availableQuantity'] ?? 0,
      thumbnailImg: data['thumbnailImg'] ?? "",
      thcPercentage: (data['thcPercentage'] as num?)?.toDouble() ?? 0.0,
      cbdPercentage: (data['cbdPercentage'] as num?)?.toDouble() ?? 0.0,
      storeId: data['storeId'] ?? "",
      storeName: data['storeName'] ?? "",
      ratingReview: data['ratingReview'] != null
          ? RatingReviewModel.fromJson(data['ratingReview'])
          : RatingReviewModel.empty(),
    );
  }

  // from Json
  factory CartItemProduct.fromJson(Map<String, dynamic> data) {
    return CartItemProduct(
      id: data['id'] ?? '',
      name: data['name'] ?? '',
      price: (data['price'] as num?)?.toDouble() ?? 0.0,
      availableQuantity: data['availableQuantity'] ?? 0,
      thumbnailImg: data['thumbnailImg'] ?? '',
      thcPercentage: (data['thcPercentage'] as num?)?.toDouble() ?? 0.0,
      cbdPercentage: (data['cbdPercentage'] as num?)?.toDouble() ?? 0.0,
      storeId: data['storeId'] ?? '',
      storeName: data['storeName'] ?? '',
      ratingReview: data['ratingReview'] != null
          ? RatingReviewModel.fromJson(data['ratingReview'])
          : RatingReviewModel.empty(),
    );
  }

  // toString Method
  @override
  String toString() {
    return 'CartItemProduct{id: $id, name: $name, price: $price, availableQuantity: $availableQuantity, thumbnailImg: $thumbnailImg, thcPercentage: $thcPercentage, cbdPercentage: $cbdPercentage, storeId: $storeId, storeName: $storeName, ratingReview: $ratingReview}';
  }
}

// class CartItemProduct {
//   final String id;
//   final String name;
//   final double price;
//   int availableQuantity;
//   final String thumbnailImg;
//   final double thcPercentage;
//   final double cbdPercentage;
//   final String storeId;
//   final String storeName;
//   RatingReviewModel? ratingReview;
//
//   CartItemProduct({
//     required this.id,
//     required this.name,
//     required this.price,
//     required this.availableQuantity,
//     required this.thumbnailImg,
//     required this.thcPercentage,
//     required this.cbdPercentage,
//     required this.storeId,
//     required this.storeName,
//     required this.ratingReview,
//   });
//
//   // Empty Helper Function
//   static CartItemProduct empty() => CartItemProduct(
//     id: "",
//     name: "",
//     price: 0.0,
//     availableQuantity: 0,
//     thumbnailImg: "",
//     thcPercentage: 0.0,
//     cbdPercentage: 0.0,
//     storeId: "",
//     storeName: "",
//     ratingReview: RatingReviewModel.empty(),
//   );
//
//   // Conver Model to Json strucutre so that you can store data in Firestore
//   Map<String, dynamic> toJson() {
//     return {
//       "id": id,
//       "name": name,
//       "price": price,
//       "availableQuantity": availableQuantity,
//       "thumbnailImg": thumbnailImg,
//       "thcPercentage": thcPercentage,
//       "cbdPercentage": cbdPercentage,
//       "storeId": storeId,
//       "storeName": storeName,
//       "ratingReview": ratingReview!.toJson(),
//     };
//   }
//
//   // Map Json oriented document snapshot from Firesbase to CategoryModel
//   factory CartItemProduct.fromSnapshot(
//       DocumentSnapshot<Map<String, dynamic>> json) {
//     if (json.data() == null) return CartItemProduct.empty();
//
//     final data = json.data()!;
//
//     return CartItemProduct(
//       id: json.id,
//       name: data['name'] ?? "",
//       price: data['price'] ?? 0.0,
//       availableQuantity: data['availableQuantity'] ?? 0,
//       thumbnailImg: data['thumbnailImg'] ?? "",
//       thcPercentage: data['thcPercentage'] ?? 0.0,
//       cbdPercentage: data['cbdPercentage'] ?? 0.0,
//       storeId: data['storeId'] ?? "",
//       storeName: data['storeName'] ?? "",
//       ratingReview: RatingReviewModel.fromJson(data['ratingReview']),
//     );
//   }
//
//   // from Json
//   factory CartItemProduct.fromJson(Map<String, dynamic> data) {
//     return CartItemProduct(
//       id: data['id'] ?? '',
//       name: data['name'] ?? '',
//       price: data['price'] ?? 0.0,
//       availableQuantity: data['availableQuantity'] ?? 0,
//       thumbnailImg: data['thumbnailImg'] ?? '',
//       thcPercentage: data['thcPercentage'] ?? 0.0,
//       cbdPercentage: data['cbdPercentage'] ?? 0.0,
//       storeId: data['storeId'] ?? '',
//       storeName: data['storeName'] ?? '',
//       ratingReview: RatingReviewModel.fromJson(data['ratingReview']),
//     );
//   }
//
//   // toString Method
//   @override
//   String toString() {
//     return 'CartItemProduct{id: $id, name: $name, price: $price, availableQuantity: $availableQuantity, thumbnailImg: $thumbnailImg, thcPercentage: $thcPercentage, cbdPercentage: $cbdPercentage, storeId: $storeId, storeName: $storeName, ratingReview: $ratingReview}';
//   }
// }
class DeliveryOptionModel {
  final DeliveryOption deliveryOption;
  final String deliveryTime;
  final String deliveryDate;

  DeliveryOptionModel({
    required this.deliveryOption,
    required this.deliveryTime,
    required this.deliveryDate,
  });

  // Empty Delivery Option Model
  static DeliveryOptionModel empty() => DeliveryOptionModel(
        deliveryOption: DeliveryOption.now,
        deliveryTime: '',
        deliveryDate: '',
      );

  // toJson
  Map<String, dynamic> toJson() {
    return {
      'deliveryOption':
          deliveryOption == DeliveryOption.now ? 'now' : 'schedule',
      'deliveryTime': deliveryTime,
      'deliveryDate': deliveryDate,
    };
  }

  // fromJson
  factory DeliveryOptionModel.fromJson(Map<String, dynamic> data) {
    return DeliveryOptionModel(
      deliveryOption: data['deliveryOption'] == 'now'
          ? DeliveryOption.now
          : DeliveryOption.schedule,
      deliveryTime: data['deliveryTime'],
      deliveryDate: data['deliveryDate'],
    );
  }

  // toString
  @override
  String toString() {
    return 'DeliveryOptionModel( deliveryOption: $deliveryOption, deliveryTime: $deliveryTime, deliveryDate: $deliveryDate)';
  }
}
