import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:tb_company/data/models/order_item_model.dart';
import 'package:tb_company/data/models/store_model.dart';
import 'package:tb_company/data/models/sub_order_model.dart';

import '../../../../data/models/address_model.dart';
import '../../../../data/models/order.dart';
import '../../../../data/models/order_model.dart';
import '../../../../data/models/order_status_history_model.dart';
import '../../../../data/repositories/auth_repository.dart';

import '../../../../data/repositories/store_repository.dart';
import '../../../../utils/comman/app_toastbar.dart';
import '../../../../utils/constant/app_images.dart';
import '../../../../utils/constant/enum.dart';

import '../../../../utils/popups/full_screen_loader.dart';
import '../../../static/navigation menu/view/app_navigation_menu.dart';
import '../repositories/order_repository.dart';

class OrderController extends GetxController {
  static OrderController get instance => Get.find();
  // final controller = Get.put(ProductController());
  final OrderRepository orderRepository = OrderRepository.instance;
  RxBool isLoading = false.obs;
  RxBool isOrderCountLoading = false.obs;
  RxBool isOrderPlacingLoading = false.obs;
  final storeRepository = Get.put(StoreRepository());
  @override
  void onInit() async {
    super.onInit();
    // _dummyOrders.addAll(Utils.generateDummyOrders(controller.dummyProducts));

    await loadOrders();
    // _filteredOrders.assignAll(_dummyOrders);
  }

  //* Variables
  final RxList<Orders> _dummyOrders = <Orders>[].obs;
  final RxList<OrderModel> _orders = <OrderModel>[].obs;
  final RxList<Orders> _filteredOrders = <Orders>[].obs;
  RxList<SubOrderModel> subOrders = <SubOrderModel>[].obs;

  //* Getters
  List<Orders> get filteredOrders => _filteredOrders;

  //* Methods
  // filtering the order based on there status
  void filterOrders(OrderStatus status) {
    _filteredOrders
        .assignAll(_dummyOrders.where((order) => order.status == status));
    print('Filtered orders: ${_filteredOrders.length} for status: $status');
  }

  // clear all the filter and set it again to dummyorder list
  void clearFilter() {
    _filteredOrders.assignAll(_dummyOrders);
  }

  // Update the list when page is refreshed
  List<Orders> refreshOrders() {
    _dummyOrders.clear();
    isLoading.value = true;
    // _dummyOrders.value = Utils.generateDummyOrders(controller.dummyProducts);
    clearFilter();
    loadOrders();
    isLoading.value = false;
    return filteredOrders;
  }

  // Function to filter orders based on status
  List<SubOrderModel> filterOrdersByStatus(NewOrderStatus status) {
    isOrderCountLoading.value = true;

    subOrders.forEach((order) {
      print(
          'Order ID: ${order.id}, Status: ${order.statusHistory.last.status}');
    });

    print('Filtering orders by status: $status ${subOrders.length}');
    final filteredOrders = subOrders
        .where((order) => order.statusHistory.last.status == status)
        .toList();
    isOrderCountLoading.value = false;
    return filteredOrders;
  }

  // Function to calculate the length of orders with a specific status
  int getOrderLengthByStatus(NewOrderStatus status
      // OrderStatus status
      ) {
    return filterOrdersByStatus(status).length;
  }

  Future<void> loadOrders() async {
    try {
      isLoading.value = true;

      // Fetch all orders
      List<OrderModel> orderModels =
      await OrderRepository.instance.fetchOrders();

      for (var order in orderModels) {
        subOrders.addAll(order.subOrders); // Add suborders from each order
      }

      final dynamicOrders = orderModels.map((order) {
        List<OrderItemModel> filteredProducts = [];
        String? storeId;
        String? orderId;
        AddressModel? deliveryAddress;
        AddressModel? pickUpAddress;

        for (var subOrder in order.subOrders) {
          pickUpAddress = subOrder.pickUpAddress;
          storeId = subOrder.storeId;
          orderId = subOrder.id;
          filteredProducts = [];

          if (filteredProducts.length == 0) {
            filteredProducts.addAll(
                subOrder.items.where((e) => e.product != null).toList());
          }
          deliveryAddress = subOrder.deliveryAddress;
        }

        double subTotal = filteredProducts.fold(
            0, (sum, p) => sum + (p.product.price * (p.quantity ?? 1)));
        double tax = subTotal * 0.1;
        double deliveryCharges = 5.0;
        double discount = 0.0;

        // Create the Orders object using the filtered products and the storeId
        return Orders(
          id: orderId ?? '',
          userId: order.userId,
          storeId: storeId ?? '', // Store ID is now added to the Order
          date: order.placedAt.toIso8601String().split("T").first,
          time:
          order.placedAt.toIso8601String().split("T").last.substring(0, 5),
          paymentMode: PaymentMode.paySwifter, // Assuming this is predefined
          products: filteredProducts, // All items from all suborders
          status: order.statusHistory.isNotEmpty
              ? order.statusHistory.last.status
              : NewOrderStatus.placed,
          subTotal:
          subTotal, // You may want to recalculate based on filtered products if needed
          tax: tax, // Example 10% tax
          deliveryCharges: deliveryCharges,
          discount: discount,
          total: subTotal +
              tax +
              deliveryCharges -
              discount, // Total = subtotal + tax + delivery charges - discount
          deliveryAddress: deliveryAddress ?? AddressModel.empty(),
          pickupAddress: pickUpAddress ?? AddressModel.empty(),
          subOrders: subOrders,
          // Use the first delivery address or an empty one
        );
      }).toList();

      // Assign the processed orders to the list
      _dummyOrders.assignAll(dynamicOrders);
      dynamicOrders.forEach((order) {
        print("Store pick up address 6: ${order.id} ${order.products.length}");
      });

      // Optionally filter orders based on the 'placed' status if needed
      String status = NewOrderStatus.placed.toString();
      print(_dummyOrders
          .where((order) => order.status == status)
          .toList()
          .length);

      // Assign to filtered orders as well
      _filteredOrders.assignAll(dynamicOrders);

      isLoading.value = false;
    } catch (e, stackTrace) {
      print('Error loading orders: $e and $stackTrace');
      isLoading.value = false;
    }
  }

  // Future<void> loadOrders() async {
  //   try {
  //     isLoading.value = true;
  //
  //     // Fetch all orders
  //     List<OrderModel> orderModels =
  //         await OrderRepository.instance.fetchOrders();
  //
  //     for (var order in orderModels) {
  //       subOrders.addAll(order.subOrders); // Add suborders from each order
  //     }
  //
  //     // Now process all the suborders into filtered products
  //     final dynamicOrders = orderModels.map((order) {
  //       // Initialize an empty list for filtered products
  //       List<OrderItemModel> filteredProducts = [];
  //
  //       // Retrieve the storeId from each subOrder and assign it to the Order
  //       String? storeId;
  //       AddressModel? deliveryAddress;
  //
  //       for (var subOrder in order.subOrders) {
  //         // Fetch storeId from subOrder and assign to order
  //         if (storeId == null) {
  //           storeId = subOrder.storeId;
  //         } else if (subOrder.storeId != storeId) {
  //           // Handle case where suborders come from different stores if needed
  //           storeId = null; // Set to null if mixed stores
  //         }
  //
  //         // Add all items from this subOrder to the filteredProducts list
  //         filteredProducts
  //             .addAll(subOrder.items.where((e) => e.product != null).toList());
  //         deliveryAddress = subOrder.deliveryAddress;
  //       }
  //
  //       double subTotal = filteredProducts.fold(
  //           0, (sum, p) => sum + (p.product.price * (p.quantity ?? 1)));
  //       double tax = subTotal * 0.1;
  //       double deliveryCharges = 5.0;
  //       double discount = 0.0;
  //
  //       // Create the Orders object using the filtered products and the storeId
  //       return Orders(
  //         id: order.id,
  //         storeId: storeId ?? '', // Store ID is now added to the Order
  //         date: order.placedAt.toIso8601String().split("T").first,
  //         time:
  //             order.placedAt.toIso8601String().split("T").last.substring(0, 5),
  //         paymentMode: PaymentMode.cod, // Assuming this is predefined
  //         products: filteredProducts, // All items from all suborders
  //         status: order.statusHistory.isNotEmpty
  //             ? order.statusHistory.last.status
  //             : NewOrderStatus.placed,
  //         subTotal:
  //             subTotal, // You may want to recalculate based on filtered products if needed
  //         tax: tax, // Example 10% tax
  //         deliveryCharges: deliveryCharges,
  //         discount: discount,
  //         total: subTotal +
  //             tax +
  //             deliveryCharges -
  //             discount, // Total = subtotal + tax + delivery charges - discount
  //         deliveryAddress: deliveryAddress ?? AddressModel.empty(),
  //         subOrders:
  //             subOrders, // Use the first delivery address or an empty one
  //       );
  //     }).toList();
  //
  //     print('Dynamic Orders: ${dynamicOrders.length}');
  //
  //     // Assign the processed orders to the list
  //     _dummyOrders.assignAll(dynamicOrders);
  //
  //     // Optionally filter orders based on the 'placed' status if needed
  //     String status = NewOrderStatus.placed.toString();
  //     print(_dummyOrders
  //         .where((order) => order.status == status)
  //         .toList()
  //         .length);
  //
  //     // Assign to filtered orders as well
  //     _filteredOrders.assignAll(dynamicOrders);
  //
  //     print('Orders loaded successfully: ${_dummyOrders.length}');
  //
  //     isLoading.value = false;
  //   } catch (e, stackTrace) {
  //     print('Error loading orders: $e and $stackTrace');
  //     isLoading.value = false;
  //   }
  // }

  fetchStoreById(String storeId) async {
    StoreModel? store;
    try {
      isLoading.value = true;
      // Fetch store details by ID
      final store = await storeRepository.fetchStoreDetailsById(storeId);

      isLoading.value = false;
      return store;
    } catch (e) {
      print("Error fetching store: $e");
      isLoading.value = false;
    }
    if (store == null) {
      print("Store fetched: ${store!.toJson()}");
      return StoreModel.empty();
    } else {
      print("No store found with ID: $storeId");
    }
    isLoading.value = false;
    return store;
  }

  // Future<void> loadOrders() async {
  //   try {
  //     isLoading.value = true;
  //     List<OrderModel> orderModels =
  //         await OrderRepository.instance.fetchOrders();
  //
  //     final dynamicOrders = orderModels.map((order) {
  //       List<CartItemModel> filteredProducts =
  //           order.cart.items.where((e) => e.product != null).toList();
  //
  //       //     .where((e) =>
  //       // e.product.storeId == AuthRepository.instance.authUser!.uid)
  //       //     .map((e) {
  //       //   final product = e.product;
  //       //   product.orderQuantity = e.quantity;
  //       //   return product;
  //       // }).toList();
  //
  //       return Orders(
  //         id: order.id,
  //         date: order.placedAt.toIso8601String().split("T").first,
  //         time:
  //             order.placedAt.toIso8601String().split("T").last.substring(0, 5),
  //         paymentMode: PaymentMode.cod,
  //         products: filteredProducts,
  //         status: order.statusHistory.last.status,
  //         subTotal: order
  //             .cart.total, // Optional: recalculate based on filtered products
  //         tax: order.cart.total * 0.1,
  //         deliveryCharges: 5.0,
  //         discount: 0.0,
  //         total: order.cart.total + 5.0,
  //         deliveryAddress: order.deliveryAddress,
  //       );
  //     }).toList();
  //
  //     _dummyOrders.assignAll(dynamicOrders);
  //     String status = NewOrderStatus.placed.toString();
  //     print(_dummyOrders
  //         .where((order) => order.status == status)
  //         .toList()
  //         .length);
  //
  //     _filteredOrders.assignAll(dynamicOrders);
  //
  //     print(
  //         'Orders loaded successfully: ${_dummyOrders.length} and ${_filteredOrders.length}');
  //
  //     isLoading.value = false;
  //   } catch (e, stackTrace) {
  //     print('Error loading orders: $e and $stackTrace');
  //   }
  // }

  Future<void> updateStatus(BuildContext context, NewOrderStatus status,
      String orderId, DateTime? date) async {
    try {
      FullScreenLoader.openLoadingDialog(
        "Updating the status of the order...",
        AppImages.loadingAnimation,
      );
      OrderModel orderModel = await orderRepository.fetchOrderById(orderId);

      final List<OrderStatusHistory> statusHistory = orderModel.statusHistory;

      // If no date is provided (cancelling order), set it to DateTime.now()
      final endDate =
          date ?? DateTime.now(); // Use the passed date or today's date

      print('Status History: ${status} end date: ${endDate}');
      statusHistory.add(
        OrderStatusHistory(
          status: status,
          startDate: DateTime.now(),
          endDate: endDate, // Use the date passed or today's date
        ),
      );

      final statusHistoryMap = statusHistory.map((e) => e.toJson()).toList();

      // Update Firestore
      await OrderRepository.instance.updateSingleField(orderId, {
        'statusHistory': statusHistoryMap,
      });

      await loadOrders();

      if (context.mounted) {
        // Show success message based on status
        if (status == NewOrderStatus.cancelledBySeller ||
            status == NewOrderStatus.cancelledByUser) {
          ToastBar.show(context, "Order Cancelled Successfully");
        } else {
          ToastBar.show(context, "Order Status Updated Successfully");
        }
        FullScreenLoader.stopLoading();

        Get.offAll(() => const NavigationMenu());
        //
        // Navigator.pushReplacement(
        //   context,
        //   MaterialPageRoute(
        //     builder: (_) => const NavigationMenu(),
        //   ),
        // );
      }
    } catch (e) {
      if (context.mounted) {
        ToastBar.show(context, "Error updating order status: $e");
      }
      print('Error updating order status: $e');
      FullScreenLoader.stopLoading();
    }
  }
}
