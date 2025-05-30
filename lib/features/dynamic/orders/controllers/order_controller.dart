import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../data/models/order.dart';
import '../../../../data/models/order_status_history_model.dart';
import '../../../../data/repositories/auth_repository.dart';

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
  RxBool isOrderPlacingLoading = false.obs;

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
  List<Orders> filterOrdersByStatus(
      //OrderStatus status
      NewOrderStatus status) {
    print('Filtering orders is coming: $status');
    _dummyOrders.forEach((order) {
      print('Order ID: ${order.id}, Status: ${order.status}');
    });

    print('Filtering orders by status: $status ${_dummyOrders.length}');
    return _dummyOrders.where((order) => order.status == status).toList();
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
      List<OrderModel> orderModels =
          await OrderRepository.instance.fetchOrders();

      final dynamicOrders = orderModels.map((order) {
        List<CartItemModel> filteredProducts = order.cart.items
            .where((e) => e.product!=null)
            .toList();


        //     .where((e) =>
        // e.product.storeId == AuthRepository.instance.authUser!.uid)
        //     .map((e) {
        //   final product = e.product;
        //   product.orderQuantity = e.quantity;
        //   return product;
        // }).toList();

        return Orders(


          id: order.id,
          date: order.placedAt.toIso8601String().split("T").first,
          time:
              order.placedAt.toIso8601String().split("T").last.substring(0, 5),
          paymentMode: PaymentMode.cod,
          products: filteredProducts,
          status: order.statusHistory.last.status,
          subTotal: order
              .cart.total, // Optional: recalculate based on filtered products
          tax: order.cart.total * 0.1,
          deliveryCharges: 5.0,
          discount: 0.0,
          total: order.cart.total + 5.0,
          deliveryAddress: order.deliveryAddress,
        );
      }).toList();

      _dummyOrders.assignAll(dynamicOrders);
      String status = NewOrderStatus.placed.toString();
      print(_dummyOrders
          .where((order) => order.status == status)
          .toList()
          .length);

      _filteredOrders.assignAll(dynamicOrders);

      print(
          'Orders loaded successfully: ${_dummyOrders.length} and ${_filteredOrders.length}');

      isLoading.value = false;
    } catch (e, stackTrace) {
      print('Error loading orders: $e and $stackTrace');
    }
  }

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
        if (status == NewOrderStatus.cancelled) {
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
