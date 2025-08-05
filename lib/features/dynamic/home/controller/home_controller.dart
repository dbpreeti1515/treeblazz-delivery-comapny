import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:tb_company/features/dynamic/orders/repositories/order_repository.dart';

import '../../../../data/models/driver_model.dart';
import '../../../../data/models/order.dart';
import '../../../../data/models/order_model.dart';
import '../../../../data/repositories/driver_repository.dart';
import '../../orders/controllers/order_controller.dart';

class HomeController extends GetxController {
  static HomeController get instance => Get.find();
  final driverRepo = Get.put(DriverRepository());
  RxList<DriverModel> drivers = <DriverModel>[].obs;
  OrderRepository orderRepository = OrderRepository.instance;
  RxList<OrderModel> orders = <OrderModel>[].obs;
  RxBool isLoading = false.obs;
  OrderController orderController = Get.put(OrderController());

  @override
  void onInit() async {
    super.onInit();
    isLoading.value = true;
    drivers.value = await driverRepo.fetchDrivers();
    orderController.loadOrders();


    //orders.value = await orderRepository.fetchOrders();

    isLoading.value = false;
  }
}
