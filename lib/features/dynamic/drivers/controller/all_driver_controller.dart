import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:tb_company/data/models/driver_model.dart';

import '../../../../data/repositories/driver_repository.dart';

class AllDriverController extends GetxController {
  RxList<DriverModel> drivers = RxList<DriverModel>();
  RxBool isLoading = false.obs;
   DriverRepository driverRepository = Get.put(DriverRepository());
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    refreshDrivers();
  }

  void refreshDrivers() async {
    isLoading.value = true;
    drivers.value = await driverRepository.fetchDrivers();
    isLoading.value = false;
  }
}