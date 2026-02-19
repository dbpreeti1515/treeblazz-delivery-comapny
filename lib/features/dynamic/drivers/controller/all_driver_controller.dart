import 'package:get/get.dart';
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