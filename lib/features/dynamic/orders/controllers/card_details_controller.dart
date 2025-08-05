import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:tb_company/data/models/store_model.dart';
import 'package:tb_company/data/repositories/driver_repository.dart';

import '../../../../data/models/driver_model.dart';
import '../../../../data/models/order.dart';
import '../../../../data/repositories/store_repository.dart';
import '../repositories/order_repository.dart';
import 'order_controller.dart';

class OrderDetailsController extends GetxController {
  OrderDetailsController({required this.order});
  final Orders order;
  final RxBool isLoading = true.obs;
  final RxList<Orders> orders = <Orders>[].obs;
  Rx<StoreModel> store = StoreModel.empty().obs;
  final  orderController = Get.put(OrderController());
  StoreRepository storeRepository = StoreRepository();
  DriverRepository driverRepository = DriverRepository();
  Rx<DriverModel> driver =  Get.put(DriverModel()).obs;


  @override
  void onInit()async {
    super.onInit();
    await fetchStoreData();
 await fetchDriverById(order.assignedDriver);
  }

  Future<void> fetchStoreData() async {
    print("Fetching store data for order: ${order.storeId}");
    try {
      isLoading.value = true; // Start loading
      store.value = await storeRepository.fetchStoreDetailsById(order.storeId);
      print("Store fetched: ${store.value.toJson()}");

        isLoading.value = false; // Stop loading when data is fetched

    } catch (e) {
      print("Error fetching store: $e");

        isLoading.value = false; // Stop loading even if there is an error

    }
  }
  Future<DriverModel> fetchDriverById(String id)async{
    print('here is order driver id ${id}');

    driver.value = await driverRepository.fetchDriverDetailsId(id);
    print('here is assigned driver ${driver.value.toJson()}');
    return driver.value;

  }
}