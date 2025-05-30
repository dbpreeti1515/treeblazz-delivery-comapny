import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import '../../../../utils/comman/my_text.dart';
import '../../../../utils/comman/shimmer/my_app_list.dart';
import '../../../../utils/constant/app_colors.dart';
import '../controller/add_driver_controller.dart';

class VehicleSelectionDropdown extends StatelessWidget {
  VehicleSelectionDropdown({super.key});
  // Observable variable to hold the selected vehicle
  final addDriverController = Get.put(AddDriverController());

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Obx(() {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: height * 0.025),
          MyTextPoppines(
            text: "Select vehicle type",
            fontSize: width * 0.038,
            color: Colors.black.withOpacity(0.4),
            fontWeight: FontWeight.w600,
          ),
          SizedBox(height: height * 0.015),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: width * 0.03,
              vertical: height * 0.0065,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(width * 0.02),
              border: Border.all(
                width: width * 0.002,
                color: Colors.grey.withOpacity(0.4),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: addDriverController.selectedVehicle.value,
                      icon: Icon(
                        CupertinoIcons.chevron_down,
                        color: AppColor.black.withOpacity(0.6),
                      ),
                      iconSize: width * 0.05,
                      onChanged: (String? newValue) {
                        addDriverController.selectedVehicle.value = newValue!;
                      },
                      items: AppList.vehicleTypes.map<DropdownMenuItem<String>>(
                        (String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: MyTextPoppines(
                              text: value,
                              fontSize: width * 0.038,
                              color: AppColor.black.withOpacity(0.6),
                              fontWeight: FontWeight.w500,
                            ),
                          );
                        },
                      ).toList(),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      );
    });
  }
}
