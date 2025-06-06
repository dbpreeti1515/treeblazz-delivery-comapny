import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:intl/intl.dart';

import '../../../../data/models/vechicle_info_model.dart';
import '../../../../utils/comman/my_text.dart';
import '../../../../utils/comman/my_textfeild.dart';
import '../../../../utils/comman/shimmer/my_app_list.dart';
import '../../../../utils/constant/app_colors.dart';
import '../../../../utils/validators/validators.dart';
import '../controller/add_driver_controller.dart';
import '../controller/edit_driver_controller.dart';

class VehicleSection extends StatelessWidget {
  final int index;
  final VehicleLocalModel vehicle;
  final Function onDelete;

  VehicleSection(
      {super.key,
      required this.index,
      required this.vehicle,
      required this.onDelete});

  final addDriverController = Get.put(AddDriverController());
  final controller = Get.put(EditDriverController());

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;


    return Obx(() {
      return
      //   controller.vehicleLocalList.isEmpty?
      // Center(child: Text('No vehicles available.'))
      //     :
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          MyTextPoppines(
            text: index == 0 ? "Vehicle" : "Vehicle ${index + 1}",
            fontSize: width * 0.041,
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
          SizedBox(height: height * 0.01),
          Container(
            width: width * 0.9,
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Vehicle Name
                MyTextFeild(
                  controller: vehicle.vehicleNameController,
                  headingText: "Vehicle Name",
                  prefixIcon: Iconsax.car_copy,
                  keyboardType: TextInputType.name,
                  validator: (value) => Validator.validateName(value),
                  onChanged: (value) {
                    vehicle.vehicleNameController.text = value;
                    // addDriverController.updateVehicleList(
                    //     index, vehicle); // Update vehicle in the list
                    addDriverController.driverFormKey.currentState!.validate();
                  },
                ),

                // Vehicle Number
                MyTextFeild(
                  controller: vehicle.vehicleNumberController,
                  headingText: "Vehicle Number",
                  prefixIcon: Iconsax.computing_copy,
                  keyboardType: TextInputType.text,
                  validator: Validator().nullValidator,
                  onChanged: (value) {
                   // addDriverController.driverFormKey.currentState!.validate();
                  },
                ),
                SizedBox(height: height * 0.015),

                MyTextPoppines(
                  text: "Vehicle Type",
                  fontSize: width * 0.038,
                  color: Colors.black.withOpacity(0.4),
                  fontWeight: FontWeight.w600,
                ),
                SizedBox(height: height * 0.005),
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
                            value: vehicle.selectedVehicleType.value,
                            icon: Icon(
                              CupertinoIcons.chevron_down,
                              color: AppColor.black.withOpacity(0.6),
                            ),
                            iconSize: width * 0.05,
                            onChanged: (String? newValue) {
                              vehicle.selectedVehicleType.value = newValue!;
                            },
                            items: AppList.vehicleTypes
                                .map<DropdownMenuItem<String>>(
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
                SizedBox(height: height * 0.015),
                MyTextPoppines(
                  text: "License Details",
                  fontSize: width * 0.038,
                  color: Colors.black.withOpacity(0.4),
                  fontWeight: FontWeight.w600,
                ),
                SizedBox(height: height * 0.005),
                SizedBox(
                  width: width * 0.9,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        width: width * 0.4,
                        child: MyTextFeild(
                          zeroPadding: true,
                          controller: vehicle.vehicleLicenseNumberController,
                          headingText: "Plate",
                          prefixIcon: Iconsax.nebulas_nas_copy,
                          keyboardType: TextInputType.text,
                          validator: Validator().nullValidator,
                          onChanged: (value) {
                            // addDriverController.driverFormKey.currentState!
                            //     .validate();
                          },
                        ),
                      ),
                      SizedBox(
                        width: width * 0.4,
                        child: MyTextFeild(
                          readOnly: true,
                          zeroPadding: true,
                          controller: vehicle.licenseExpiryDate,
                          headingText: "Expiry Date",
                          prefixIcon: Iconsax.calendar_1_copy,
                          keyboardType: TextInputType.datetime,
                          validator: Validator().nullValidator,
                          onChanged: (value) {
                            addDriverController.driverFormKey.currentState!
                                .validate();
                          },
                          onTap: () async {
                            addDriverController.pickDate(
                              context,
                              vehicle.licenseExpiryDate,
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: height * 0.015),
                MyTextPoppines(
                  text: "Registration Details",
                  fontSize: width * 0.038,
                  color: Colors.black.withOpacity(0.4),
                  fontWeight: FontWeight.w600,
                ),
                SizedBox(height: height * 0.005),

                SizedBox(
                  width: width * 0.9,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        width: width * 0.4,
                        child: MyTextFeild(
                          zeroPadding: true,
                          controller:
                              vehicle.vehicleRegistrationNumberController,
                          headingText: "Number",
                          prefixIcon: Iconsax.gameboy_copy,
                          keyboardType: TextInputType.name,
                          validator: Validator().nullValidator,
                          onChanged: (value) {
                            addDriverController.driverFormKey.currentState!
                                .validate();
                          },
                        ),
                      ),
                      SizedBox(
                        width: width * 0.4,
                        child: MyTextFeild(
                          readOnly: true,
                          zeroPadding: true,
                          controller: vehicle.registrationExpiryDate,
                          headingText: "Expiry Date",
                          prefixIcon: Iconsax.calendar_1_copy,
                          keyboardType: TextInputType.datetime,
                          validator: Validator().nullValidator,
                          onChanged: (value) {
                            addDriverController.driverFormKey.currentState!
                                .validate();
                          },
                          onTap: () async {
                            addDriverController.pickDate(
                              context,
                              vehicle.registrationExpiryDate,
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: height * 0.015),
                MyTextPoppines(
                  text: "Insurance Details",
                  fontSize: width * 0.038,
                  color: Colors.black.withOpacity(0.4),
                  fontWeight: FontWeight.w600,
                ),
                SizedBox(height: height * 0.005),
                SizedBox(
                  width: width * 0.9,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        width: width * 0.4,
                        child: MyTextFeild(
                          zeroPadding: true,
                          controller: vehicle.vehicleInsuranceNumberController,
                          headingText: "Number",
                          prefixIcon: Iconsax.verify_copy,
                          keyboardType: TextInputType.name,
                          validator: Validator().nullValidator,
                          onChanged: (value) {
                            // addDriverController.driverFormKey.currentState!
                            //     .validate();
                          },
                        ),
                      ),
                      SizedBox(
                        width: width * 0.4,
                        child: MyTextFeild(
                          readOnly: true,
                          zeroPadding: true,
                          controller: vehicle.insuranceExpiryDate,
                          headingText: "Expiry Date",
                          prefixIcon: Iconsax.calendar_1_copy,
                          keyboardType: TextInputType.datetime,
                          validator: Validator().nullValidator,
                          onChanged: (value) {
                            addDriverController.driverFormKey.currentState!
                                .validate();
                          },
                          onTap: () async {
                            addDriverController.pickDate(
                              context,
                              vehicle.insuranceExpiryDate,
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: height * 0.015),

                // Delete Button for vehicle
                if (index > 0) // Allow delete for all but the first one
                  Align(
                    alignment: Alignment.topRight,
                    child: IconButton(
                      onPressed: () {
                        onDelete();
                      },
                      icon: Icon(Icons.delete, color: Colors.red),
                    ),
                  ),
              ],
            ),
          ),
          SizedBox(height: height * 0.01),
        ],
      );
    });
  }
}
// class VehicleSelection extends StatelessWidget {
//   final int index;
//   final VehicleLocalModel vehicle;
//   final Function onDelete;
//
//   VehicleSelection(
//       {super.key,
//         required this.index,
//         required this.vehicle,
//         required this.onDelete});
//   final controller = Get.put(EditDriverController());
//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.sizeOf(context).height;
//     final width = MediaQuery.sizeOf(context).width;
//
//
//
//     return Obx(() {
//       return controller.vehicleLocalList.isEmpty?Center(child: Text('No vehicles available.')): Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           MyTextPoppines(
//             text: index == 0 ? "Vehicle" : "Vehicle ${index + 1}",
//             fontSize: width * 0.041,
//             color: Colors.black,
//             fontWeight: FontWeight.w600,
//           ),
//           SizedBox(height: height * 0.01),
//           Container(
//             width: width * 0.9,
//             padding: EdgeInsets.symmetric(
//               horizontal: width * 0.03,
//               vertical: height * 0.0065,
//             ),
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(width * 0.02),
//               border: Border.all(
//                 width: width * 0.002,
//                 color: Colors.grey.withOpacity(0.4),
//               ),
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Vehicle Name
//                 MyTextFeild(
//                   controller: vehicle.vehicleNameController,
//                   headingText: "Vehicle Name",
//                   prefixIcon: Iconsax.car_copy,
//                   keyboardType: TextInputType.name,
//                   validator: (value) => Validator.validateName(value),
//                   onChanged: (value) {
//                     vehicle.vehicleNameController.text = value;
//                     controller.updateVehicleList(
//                         index, vehicle); // Update vehicle in the list
//                     controller.driverFormKey.currentState!.validate();
//                   },
//                 ),
//                 // Add other fields similarly...
//               ],
//             ),
//           ),
//           SizedBox(height: height * 0.01),
//         ],
//       );
//     });
//   }
// }
///--------------------------------------
// class VehicleSelection extends StatelessWidget {
//   VehicleSelection({super.key});
//   // Observable variable to hold the selected vehicle
//   final addDriverController = Get.put(AddDriverController());
//
//
//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.sizeOf(context).height;
//     final width = MediaQuery.sizeOf(context).width;
//     return Obx(() {
//       return Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         mainAxisAlignment: MainAxisAlignment.start,
//         children: [
//           SizedBox(height: height * 0.025),
//           MyTextPoppines(
//             text: "Vehicle",
//             fontSize: width * 0.041,
//             color: Colors.black,
//             fontWeight: FontWeight.w600,
//           ),
//           SizedBox(height: height * 0.015),
//           Container(
//             width: width * 0.9,
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(width * 0.02),
//               border: Border.all(
//                 width: width * 0.002,
//                 color: Colors.grey.withOpacity(0.4),
//               ),
//             ),
//             child: Padding(
//               padding: EdgeInsets.symmetric(
//                 horizontal: width * 0.03,
//                 vertical: height * 0.0065,
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 mainAxisAlignment: MainAxisAlignment.start,
//                 children: [
//
//                   MyTextFeild(
//                     controller: addDriverController.zipCodeController,
//                     headingText: "Vehicle Name",
//                     prefixIcon: Iconsax.car_copy,
//                     keyboardType: TextInputType.name,
//                     focusNode: addDriverController.zipNode,
//                     validator: Validator().nullValidator,
//                     onChanged: (value) {
//                       addDriverController.driverFormKey.currentState!.validate();
//                     },
//                     inputFormatters: [
//
//                       LengthLimitingTextInputFormatter(20)
//                     ],
//                   ),
//                   SizedBox(height: height * 0.015),
//                   MyTextPoppines(
//                     text: "Vehicle Type",
//                     fontSize: width * 0.038,
//                     color: Colors.black.withOpacity(0.4),
//                     fontWeight: FontWeight.w600,
//                   ),
//                   SizedBox(height: height * 0.005),
//                   Container(
//                     padding: EdgeInsets.symmetric(
//                       horizontal: width * 0.03,
//                       vertical: height * 0.0065,
//                     ),
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(width * 0.02),
//                       border: Border.all(
//                         width: width * 0.002,
//                         color: Colors.grey.withOpacity(0.4),
//                       ),
//                     ),
//                     child: Row(
//                       children: [
//                         Expanded(
//                           child: DropdownButtonHideUnderline(
//                             child: DropdownButton<String>(
//                               value: addDriverController.selectedVehicle.value,
//                               icon: Icon(
//                                 CupertinoIcons.chevron_down,
//                                 color: AppColor.black.withOpacity(0.6),
//                               ),
//                               iconSize: width * 0.05,
//                               onChanged: (String? newValue) {
//                                 addDriverController.selectedVehicle.value = newValue!;
//                               },
//                               items: AppList.vehicleTypes.map<DropdownMenuItem<String>>(
//                                     (String value) {
//                                   return DropdownMenuItem<String>(
//                                     value: value,
//                                     child: MyTextPoppines(
//                                       text: value,
//                                       fontSize: width * 0.038,
//                                       color: AppColor.black.withOpacity(0.6),
//                                       fontWeight: FontWeight.w500,
//                                     ),
//                                   );
//                                 },
//                               ).toList(),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   MyTextFeild(
//                     controller: addDriverController.zipCodeController,
//                     headingText: "Vehicle Number",
//                     prefixIcon: Iconsax.computing_copy,
//                     keyboardType: TextInputType.name,
//                     focusNode: addDriverController.zipNode,
//                     validator: Validator().nullValidator,
//                     onChanged: (value) {
//                       addDriverController.driverFormKey.currentState!.validate();
//                     },
//
//                   ),
//                   SizedBox(height: height * 0.015),
//                   MyTextPoppines(
//                     text: "License Details",
//                     fontSize: width * 0.038,
//                     color: Colors.black.withOpacity(0.4),
//                     fontWeight: FontWeight.w600,
//                   ),
//                   SizedBox(height: height * 0.005),
//                   SizedBox(
//                     width: width * 0.9,
//
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         SizedBox(
//
//                           width: width * 0.4,
//                           child: MyTextFeild(
//                             zeroPadding: true,
//
//                             controller: addDriverController.zipCodeController,
//                             headingText: "Plate",
//                             prefixIcon: Iconsax.nebulas_nas_copy,
//                             keyboardType: TextInputType.name,
//                             focusNode: addDriverController.zipNode,
//                             validator: Validator().nullValidator,
//                             onChanged: (value) {
//                               addDriverController.driverFormKey.currentState!.validate();
//                             },
//
//                           ),
//                         ),
//                         SizedBox(
//                           width: width * 0.4,
//                           child: MyTextFeild(
//                             zeroPadding: true,
//                             controller: addDriverController.zipCodeController,
//                             headingText: "Expiry Date",
//                             prefixIcon: Iconsax.calendar_1_copy,
//                             keyboardType: TextInputType.datetime,
//                             focusNode: addDriverController.zipNode,
//                             validator: Validator().nullValidator,
//                             onChanged: (value) {
//                               addDriverController.driverFormKey.currentState!.validate();
//                             },
//
//                           ),
//                         ),
//
//
//                       ],
//                     ),
//
//                   ),
//                   SizedBox(height: height * 0.015),
//                   MyTextPoppines(
//                     text: "Registration Details",
//                     fontSize: width * 0.038,
//                     color: Colors.black.withOpacity(0.4),
//                     fontWeight: FontWeight.w600,
//                   ),
//                   SizedBox(height: height * 0.005),
//
//                   SizedBox(
//                     width: width * 0.9,
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         SizedBox(
//                           width: width * 0.4,
//                           child: MyTextFeild(
//                             zeroPadding: true,
//                             controller: addDriverController.zipCodeController,
//                             headingText: "Number",
//                             prefixIcon: Iconsax.gameboy_copy,
//                             keyboardType: TextInputType.name,
//                             focusNode: addDriverController.zipNode,
//                             validator: Validator().nullValidator,
//                             onChanged: (value) {
//                               addDriverController.driverFormKey.currentState!.validate();
//                             },
//
//                           ),
//                         ),
//                         SizedBox(
//
//                           width: width * 0.4,
//                           child: MyTextFeild(
//                             zeroPadding: true,
//                             controller: addDriverController.zipCodeController,
//                             headingText: "Expiry Date",
//                             prefixIcon: Iconsax.calendar_1_copy,
//                             keyboardType: TextInputType.datetime,
//                             focusNode: addDriverController.zipNode,
//                             validator: Validator().nullValidator,
//                             onChanged: (value) {
//                               addDriverController.driverFormKey.currentState!.validate();
//                             },
//
//                           ),
//                         ),
//
//
//                       ],
//                     ),
//
//                   ),
//                   SizedBox(height: height * 0.015),
//                   MyTextPoppines(
//                     text: "Insurance Details",
//                     fontSize: width * 0.038,
//                     color: Colors.black.withOpacity(0.4),
//                     fontWeight: FontWeight.w600,
//                   ),
//                   SizedBox(height: height * 0.005),
//                   SizedBox(
//                     width: width * 0.9,
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         SizedBox(
//
//                           width: width * 0.4,
//                           child: MyTextFeild(
//                             zeroPadding: true,
//                             controller: addDriverController.zipCodeController,
//                             headingText: "Number",
//                             prefixIcon: Iconsax.verify_copy,
//                             keyboardType: TextInputType.name,
//                             focusNode: addDriverController.zipNode,
//                             validator: Validator().nullValidator,
//                             onChanged: (value) {
//                               addDriverController.driverFormKey.currentState!.validate();
//                             },
//
//                           ),
//                         ),
//                         SizedBox(
//                           width: width * 0.4,
//                           child: MyTextFeild(
//                             zeroPadding:  true,
//                             controller: addDriverController.zipCodeController,
//                             headingText: "Expiry Date",
//                             prefixIcon: Iconsax.calendar_1_copy,
//                             keyboardType: TextInputType.datetime,
//                             focusNode: addDriverController.zipNode,
//                             validator: Validator().nullValidator,
//                             onChanged: (value) {
//                               addDriverController.driverFormKey.currentState!.validate();
//                             },
//
//                           ),
//                         ),
//
//
//                       ],
//                     ),
//
//                   ),
//                   SizedBox(height: height * 0.015),
//                 ],
//               ),
//             ),
//           ),
//           SizedBox(height: height * 0.015),
//           GestureDetector(
//             onTap: () {
//               //addDriverController.addVehicle();
//             },
//             child: Container(
//               width: width * 0.46,
//               padding: EdgeInsets.symmetric(
//                 horizontal: width * 0.02,
//                 vertical: height * 0.01,
//               ),
//               decoration: BoxDecoration(
//                 color: AppColor.redColor.withOpacity(0.1),
//
//                 borderRadius: BorderRadius.circular(width * 0.02),
//                 border: Border.all(
//                   width: width * 0.002,
//                   color: AppColor.redColor.withOpacity(0.4),
//                 ),
//               ),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   Icon(Iconsax.add_circle_copy,
//                     color: AppColor.redColor,
//                     size: width * 0.05,
//                   ),
//                   SizedBox(width: width * 0.01),
//                   MyTextPoppines(
//                     text: "Add more Vehicle",
//                     fontSize: width * 0.038,
//                     color: AppColor.redColor,
//                     fontWeight: FontWeight.w600,
//                   ),
//
//
//
//                       ],
//                     ),
//             ),
//           )],);
//     });
//   }
// }
