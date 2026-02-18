import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tb_company/data/models/order_item_model.dart';
import 'package:tb_company/data/models/store_model.dart';
import 'package:tb_company/data/models/sub_order_model.dart';

import '../../../../data/models/address_model.dart';
import '../../../../data/models/driver_model.dart';
import '../../../../data/models/order.dart';
import '../../../../data/models/order_model.dart';
import '../../../../data/models/order_status_history_model.dart';

import '../../../../data/repositories/store_repository.dart';
import '../../../../utils/comman/app_toastbar.dart';
import '../../../../utils/constant/app_images.dart';
import '../../../../utils/constant/enum.dart';

import '../../../../utils/popups/full_screen_loader.dart';
import '../../../static/navigation menu/view/app_navigation_menu.dart';
import '../../../../data/repositories/driver_repository.dart';
import '../repositories/order_repository.dart';

class OrderController extends GetxController {
  static OrderController get instance => Get.find();
  // final controller = Get.put(ProductController());
  final OrderRepository orderRepository = OrderRepository.instance;
  RxBool isLoading = false.obs;
  RxBool isOrderCountLoading = false.obs;
  RxBool isOrderPlacingLoading = false.obs;
  final storeRepository = Get.put(StoreRepository());
  final driverRepo = Get.put(DriverRepository());
  RxList<DriverModel> drivers = <DriverModel>[].obs;
  final Rx<DateFilter> selectedDateFilter = DateFilter.all.obs;

  @override
  void onInit() async {
    super.onInit();
    // _dummyOrders.addAll(Utils.generateDummyOrders(controller.dummyProducts));
    drivers.value = await driverRepo.fetchDrivers();
    await loadOrders();
    await fetchDrivers();
    // _filteredOrders.assignAll(_dummyOrders);
  }

  //* Variables
  final RxList<Orders> _dummyOrders = <Orders>[].obs;
  final RxList<OrderModel> _orders = <OrderModel>[].obs;

  /// Fetch drivers which companyId matches user id
  Future<void> fetchDrivers() async {
    final companyId = FirebaseAuth.instance.currentUser!.uid;
    final result = await FirebaseFirestore.instance
        .collection("Drivers")
        .where("companyId", isEqualTo: companyId)
        .get();

    print(result.docs);
    drivers.value =
        result.docs.map((e) => DriverModel.fromSnapshot(e)).toList();
  }

  final RxList<Orders> _filteredOrders = <Orders>[].obs;
  RxList<SubOrderModel> subOrders = <SubOrderModel>[].obs;

  //* Getters
  List<Orders> get filteredOrders => _filteredOrders;

  DateTime? _getDateFilterStart(DateFilter filter) {
    final now = DateTime.now();
    switch (filter) {
      case DateFilter.lastDay:
        return now.subtract(const Duration(days: 1));
      case DateFilter.lastWeek:
        return now.subtract(const Duration(days: 7));
      case DateFilter.lastMonth:
        return now.subtract(const Duration(days: 30));
      case DateFilter.lastYear:
        return now.subtract(const Duration(days: 365));
      case DateFilter.all:
        return null;
    }
  }

  void applyDateFilter(DateFilter filter) {
    selectedDateFilter.value = filter;
    final startDateRaw = _getDateFilterStart(filter);

    if (startDateRaw == null) {
      _filteredOrders.assignAll(_dummyOrders);
    } else {
      // Truncate time to ensure we catch orders from the start date onwards
      final startDate =
          DateTime(startDateRaw.year, startDateRaw.month, startDateRaw.day);

      _filteredOrders.assignAll(_dummyOrders.where((order) {
        try {
          // Parse the order date string (YYYY-MM-DD)
          // order.date is expected to be in YYYY-MM-DD format
          final orderDate = DateTime.parse(order.date);

          // Compare: orderDate must be on or after startDate
          // Since orderDate is 00:00:00 (due to YYYY-MM-DD parsing) and startDate is 00:00:00,
          // this correctly includes the start date.
          return orderDate.isAfter(startDate) ||
              orderDate.isAtSameMomentAs(startDate);
        } catch (e) {
          print("Error parsing date for order ${order.id}: ${order.date}");
          return false;
        }
      }).toList());
    }
  }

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
  List<Orders> filterOrdersByStatus(OrderStatus status) {
    // isOrderCountLoading.value = true; // Removed to avoid build loops

    print(
        'filtered orders%%%%%%%%%%%%%: ${drivers.map((driver) => driver.driverId)}');

    print(
        'All orders assigned driver: ${_filteredOrders.map((order) => order.assignedDriver).join(',')}');

    final filteredOrders;
    if (status != OrderStatus.packed) {
      filteredOrders = _filteredOrders
          .where((order) =>
              order.status != null &&
              order.status == status &&
              drivers
                  .where((driver) => driver.driverId == order.assignedDriver)
                  .isNotEmpty)
          .toList();
    } else {
      filteredOrders = _filteredOrders
          .where((order) => order.status != null && order.status == status)
          .toList();
    }

    print("Filtered orders: ${filteredOrders.length} for status: $status");
    // isOrderCountLoading.value = false; // Removed
    return filteredOrders;
  }

  // Function to calculate the length of orders with a specific status
  int getOrderLengthByStatus(OrderStatus status) {
    return filterOrdersByStatus(status).length;
  }

  Future<void> loadOrders() async {
    try {
      isLoading.value = true;

      // Fetch all orders
      List<OrderModel> orderModels =
          await OrderRepository.instance.fetchOrders();

      List<Orders> dynamicOrders = [];

      for (var order in orderModels) {
        // Iterate over each suborder in the order
        for (var subOrder in order.subOrders) {
          List<OrderItemModel> filteredProducts = [];
          String? storeId = subOrder.storeId;
          String? orderId = subOrder.id;
          String? assignedDriverId = subOrder.assignedDriverId;
          AddressModel? deliveryAddress = subOrder.deliveryAddress;
          AddressModel? pickUpAddress = subOrder.pickUpAddress;
          List<OrderStatusHistory> statusHistory = [];

          // Filter products from suborder
          filteredProducts
              .addAll(subOrder.items.where((e) => e.product != null).toList());
          statusHistory.addAll(subOrder.statusHistory);

          // Calculate totals
          double subTotal = filteredProducts.fold(
              0, (sum, p) => sum + (p.product.price * (p.quantity ?? 1)));
          double tax = subTotal * 0.1;
          double deliveryCharges = 5.0;
          double discount = 0.0;

          // Create the Orders object using the filtered products and the storeId
          dynamicOrders.add(Orders(
              id: orderId ?? '',
              headOrderId: order.id,
              userId: order.userId,
              storeId: storeId ?? '',
              // Store ID is now added to the Order
              date: order.placedAt.toIso8601String().split("T").first,
              time: order.placedAt
                  .toIso8601String()
                  .split("T")
                  .last
                  .substring(0, 5),
              paymentMode: PaymentMode.paySwifter,
              // Assuming this is predefined
              products: filteredProducts,
              // All items from all suborders
              status: statusHistory.isNotEmpty
                  ? statusHistory.last.status
                  : OrderStatus.placed,
              subTotal: subTotal,
              // You may want to recalculate based on filtered products if needed
              tax: tax,
              // Example 10% tax
              deliveryCharges: deliveryCharges,
              discount: discount,
              total: subTotal + tax + deliveryCharges - discount,
              // Total = subtotal + tax + delivery charges - discount
              deliveryAddress: deliveryAddress ?? AddressModel.empty(),
              pickupAddress: pickUpAddress ?? AddressModel.empty(),
              subOrders: [subOrder],
              assignedDriver:
                  assignedDriverId ?? '' // Add the suborder as a separate item
              ));
        }
      }

      // Assign the processed orders to the list
      _dummyOrders.assignAll(dynamicOrders);

      // Re-apply the current filter
      applyDateFilter(selectedDateFilter.value);
      print(
          'here is all order status ${_dummyOrders.map((order) => order.status)}');

      isLoading.value = false;
    } catch (e, stackTrace) {
      print('Error loading orders: $e and $stackTrace');
      isLoading.value = false;
    }
  }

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

  Future<void> updateStatus(BuildContext context, OrderStatus status,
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
        if (status == OrderStatus.cancelledBySeller ||
            status == OrderStatus.cancelledByUser) {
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
