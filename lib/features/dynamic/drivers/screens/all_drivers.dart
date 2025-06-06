import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tb_company/features/dynamic/drivers/driver_repository/driver_repository.dart';
import 'package:tb_company/features/dynamic/drivers/screens/drivers_screen.dart';
import 'package:tb_company/utils/comman/my_appbar.dart';

import '../../../../data/models/driver_model.dart';
import '../../../../utils/comman/my_text.dart';
import '../../../../utils/constant/app_colors.dart';
import '../../home/controller/home_controller.dart';
import '../controller/all_driver_controller.dart';
import '../controller/driver_controller.dart';

class OnlineDrivesScreen extends StatelessWidget {
  static const String routeName = '/onlineDriversScreen';
  const OnlineDrivesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = Get.put(AllDriverController());
    final driverRepostory = Get.put(DriverRepository());
    return Scaffold(
      appBar: const MyAppBar(text: "All Drivers"),
      body: RefreshIndicator(
        color: Colors.black,
        backgroundColor: Colors.white,
        onRefresh: () async {

          await Future.delayed(const Duration(seconds: 1));
          controller.refreshDrivers();


        },
        child: Obx(() {
          return controller.isLoading.value
              ? const Center(
                  child: CircularProgressIndicator(),
                )
              : controller.drivers.isEmpty
                  ? Center(
                      child: MyTextPoppines(
                        text: "No Driver found",
                        fontSize: width * 0.036,
                        color: AppColor.redColor,
                        fontWeight: FontWeight.w500,
                      ),
                    )
                  :

          Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: height * 0.01,
                    horizontal: width * 0.045,
                  ),
                  child: ListView.builder(
                    itemCount: controller.drivers.length,
                    itemBuilder: (context, index) {
                      return DriverProfileCard(
                        driver: controller.drivers[index].obs,
                      );
                    },
                  ),
                );
        }),
      ),
    );
  }
}
