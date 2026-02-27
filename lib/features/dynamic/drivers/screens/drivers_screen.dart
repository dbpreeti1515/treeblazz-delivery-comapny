import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:tb_company/data/models/driver_model.dart';
import 'package:tb_company/features/dynamic/drivers/screens/add_driver_screen.dart';
import 'package:tb_company/features/dynamic/drivers/screens/edit_driver_screen.dart';
import 'package:tb_company/utils/comman/my_appbar.dart';
import 'package:tb_company/utils/comman/my_text.dart';
import 'package:tb_company/utils/constant/app_colors.dart';

import '../../../../utils/comman/image/app_cache_image.dart';
import '../controller/driver_controller.dart';

class DriversScreen extends StatelessWidget {
  const DriversScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = Get.put(DriverController());
    return Scaffold(
      appBar: const MyAppBarWithoutButton(text: "Drivers"),
      body: Obx(() {
        return controller.isLoading.value
            ? const Center(
                child: CircularProgressIndicator(),
              )
            : RefreshIndicator(
                color: Colors.black,
                backgroundColor: AppColor.lightPink,
                onRefresh: () async {
                  await Future.delayed(const Duration(seconds: 1));
                  controller.refreshDrivers();
                },
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: width * 0.045,
                    vertical: height * 0.01,
                  ),
                  child: Column(
                    children: [
                      // -- Add new driver Button
                      GestureDetector(
                        onTap: () => Get.to(() => const AddDriverScreen()),
                        child: Container(
                          padding:
                              EdgeInsets.symmetric(vertical: height * 0.016),
                          margin: EdgeInsets.symmetric(horizontal: width * 0.1),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: AppColor.redColor,
                            ),
                            borderRadius: BorderRadius.circular(width * 0.01),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              MyTextPoppines(
                                text: "Add New Driver",
                                color: AppColor.redColor,
                                fontSize: width * 0.045,
                                fontWeight: FontWeight.w500,
                              ),
                              SizedBox(width: width * 0.04),
                              Icon(
                                Iconsax.user_add_copy,
                                color: AppColor.redColor,
                                size: width * 0.05,
                              )
                            ],
                          ),
                        ),
                      ),

                      if (controller.drivers.isEmpty)
                        Expanded(
                          child: Center(
                            child: MyTextPoppines(
                              text: "No Drivers Created!...",
                              color: AppColor.black,
                              fontSize: width * 0.036,
                            ),
                          ),
                        )
                      else
                        Expanded(
                          child: ListView.builder(
                            padding:
                                EdgeInsets.symmetric(vertical: height * 0.01),
                            itemCount: controller.drivers.length,
                            itemBuilder: (context, index) {
                              return DriverProfileCard(
                                  driver: controller.drivers[index].obs);
                            },
                          ),
                        )
                    ],
                  ),
                ),
              );
      }),
    );
  }
}

class DriverProfileCard extends StatelessWidget {
  const DriverProfileCard({super.key, required this.driver});
  final Rx<DriverModel> driver;

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    return Obx(() {
      return InkWell(
        onTap: () => Get.to(
          () => EditDriverScreen(),
          arguments: driver.value,
        ),
        child: Container(
          margin: EdgeInsets.symmetric(vertical: height * 0.01),
          decoration: BoxDecoration(
            color: AppColor.containerGreyBg,
            borderRadius: BorderRadius.circular(width * 0.02),
            border: Border.all(width: 1, color: AppColor.lightGrey),
            // boxShadow: [
            //   BoxShadow(
            //     color: AppColor.black.withValues(alpha: 0.1),
            //     blurRadius: 2,
            //     offset: const Offset(0, 2),
            //   ),
            // ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Driver Image
              Row(
                children: [
                  Padding(
                    padding: EdgeInsets.all(width * 0.005),
                    child: AppCacheImage(
                      image: driver.value.profilePicture ?? '',
                      width: width * 0.23,
                      height: width * 0.23,
                      isNetworkImage:
                          (driver.value.profilePicture?.isNotEmpty ?? false),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(width * 0.02),
                        bottomLeft: Radius.circular(width * 0.02),
                        topRight: Radius.circular(width * 0.005),
                        bottomRight: Radius.circular(width * 0.005),
                      ),
                    ),
                  ),

                  SizedBox(width: width * 0.05),
                  // Drive Name and Phone no
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      MyTextPoppines(
                        text: driver.value.name ?? '',
                        fontSize: width * 0.042,
                        fontWeight: FontWeight.w600,
                      ),
                      SizedBox(height: height * 0.01),
                      MyTextPoppines(
                        text: driver.value.phoneNumber ?? '',
                        fontSize: width * 0.040,
                        fontWeight: FontWeight.w500,
                        color: AppColor.redColor,
                      ),
                    ],
                  ),
                ],
              ),
              // Button to See profile
              Icon(
                Icons.keyboard_arrow_right_outlined,
                size: width * 0.08,
              )
            ],
          ),
        ),
      );
    });
  }
}
