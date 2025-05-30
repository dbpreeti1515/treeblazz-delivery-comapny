import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../../../../data/models/driver_model.dart';
import '../../drivers/driver_repository/driver_repository.dart';

class HomeController extends GetxController {

  static HomeController get instance => Get.find();
  final driverRepo = Get.put(DriverRepository());
   RxList<DriverModel> drivers = <DriverModel>[].obs;
  RxBool isLoading = false.obs;



  @override
  void onInit()async {
    super.onInit();
    isLoading.value = true;
  drivers.value = await driverRepo.fetchDrivers();
    isLoading.value = false;
  }

}