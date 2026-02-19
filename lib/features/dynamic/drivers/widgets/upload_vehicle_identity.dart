import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../utils/comman/my_button.dart';
import '../../../../utils/comman/my_text.dart';
import '../../../../utils/constant/app_colors.dart';
import '../controller/add_driver_controller.dart';

class VehicleUploadIdentity extends StatelessWidget {
  const VehicleUploadIdentity({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = Get.put(AddDriverController());
    return Obx(() {
      return controller.isLoading.value
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: height * 0.025),
                MyTextPoppines(
                  text: "Upload identity",
                  fontSize: width * 0.038,
                  color: Colors.black.withValues(alpha: 0.4),
                  fontWeight: FontWeight.w600,
                ),
                SizedBox(height: height * 0.015),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        SizedBox(width: width * 0.02),
                        Icon(
                          CupertinoIcons.link,
                          size: width * 0.05,
                        ),
                        SizedBox(width: width * 0.02),
                        SizedBox(
                          width: width * 0.34,
                          child: MyTextPoppines(
                            text: controller.driverIdentityFile?.value?.files
                                    .first.name ??
                                "No file selected",
                            fontSize: width * 0.034,
                            color: Colors.black.withValues(alpha: 0.4),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    CustomButton(
                      text: "Choose file",
                      hspacing: width * 0.09,
                      vspacing: height * 0.016,
                      buttonColor: AppColor.black,
                      onTap: () {
                        controller.uploadDocument();
                      },
                    )
                  ],
                ),
              ],
            );
    });
  }
}
