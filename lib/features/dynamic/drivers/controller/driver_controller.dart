import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:tb_company/data/models/driver_model.dart';

import '../../../../controllers/network_controller.dart';

import '../../../../utils/comman/app_snackbar.dart';
import '../../../../utils/constant/app_text.dart';
import '../../../../data/repositories/driver_repository.dart';

class DriverController extends GetxController{
  static DriverController get instance => Get.find();
  RxBool isLoading = false.obs;
  RxList<DriverModel> drivers = <DriverModel>[].obs;
  final driverRepo = Get.put(DriverRepository());

  @override
  void onInit() {
    refreshDrivers();

    super.onInit();
  }
  refreshDrivers()async {
   await fetchDrivers();
  }


  Future<void> fetchDrivers() async {
    try {
      isLoading.value = true;
      print('1');
      // Check Internet connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        MySnackBar.customToast(
          message: AppText.noInternetMessage,
        );
        isLoading.value = false;
        return;
      }
      print('2');



      drivers.value = await driverRepo.fetchDrivers();
      print('+++++++++ here is drivers ${drivers.length} and ${drivers}');
      isLoading.value = false;
    } catch (e,stackTrace) {
     print('Error: $e');
      print('Stack trace: $stackTrace');
      MySnackBar.showError(title: "Oh snap!", message: e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}