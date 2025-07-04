import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:tb_company/features/dynamic/drivers/widgets/select_section.dart';
import 'package:tb_company/features/dynamic/drivers/widgets/upload_vehicle_identity.dart';
import 'package:tb_company/utils/comman/app_snackbar.dart';
import 'package:tb_company/utils/comman/my_appbar.dart';
import 'package:tb_company/utils/comman/my_textfeild.dart';
import 'package:tb_company/utils/constant/app_colors.dart';
import 'package:tb_company/utils/constant/app_images.dart';

import '../../../../data/models/driver_model.dart';
import '../../../../utils/comman/image/app_cache_image.dart';
import '../../../../utils/comman/image/app_circular_image.dart';
import '../../../../utils/comman/my_button.dart';
import '../../../../utils/comman/my_text.dart';
import '../../../../utils/comman/shimmer/app_shimmer_effect.dart';
import '../../../../utils/utils.dart';
import '../../../../utils/validators/validators.dart';
import '../controller/edit_driver_controller.dart';

class EditDriverScreen extends GetView<EditDriverController> {
  final controller = Get.put(EditDriverController());
//final DriverModel driverModel;
  EditDriverScreen({
    super.key,
    //  this.driverModel = controller.driver.value
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    return Scaffold(
      appBar: const MyAppBar(text: "Driver Details"),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: width * 0.045),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.3),
                // -- Profile Images + Change button
                child: Stack(
                  children: [
                    Obx(() {
                      if (controller.updateProfilePictureLoading.value ==
                          true) {
                        return Container(
                          width: width * 0.24,
                          height: height * 0.12,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(100),
                            color: Colors.grey[200],
                          ),
                          child: Center(
                            child: SizedBox(
                              width: width * 0.04,
                              height: width * 0.04,
                              child: const CircularProgressIndicator(
                                color: AppColor.redColor,
                              ),
                            ),
                          ),
                        );
                      }
                      return GestureDetector(
                        onTap: () {},
                        //() => Get.to(
                        //() => FullScreenImageView()
                        //   images: [userController.user.value.profilePicture],
                        //   currentIndex: 0,
                        // ),
                        // ),
                        child: AppCircularImage(
                          width: width * 0.12,
                          height: height * 0.12,
                          image: controller.driver.value.profilePicture ?? '',
                          isNetworkImage: controller
                              .driver.value.profilePicture!.isNotEmpty,
                        ),
                      );
                    }),
                    Positioned(
                      right: 0,
                      bottom: 10,
                      child: InkWell(
                        onTap: () => controller.uploadProfileImage(),
                        child: CircleAvatar(
                          radius: width * 0.03,
                          backgroundColor:
                              const Color.fromARGB(255, 206, 206, 206),
                          child: Icon(
                            Icons.edit,
                            size: width * 0.04,
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),

              SizedBox(height: height * 0.02),
              Form(
                key: controller.driverFormKey,
                autovalidateMode: AutovalidateMode.disabled,
                child: Column(
                  children: [
                    MyTextFeild(
                      controller: controller.nameController,
                      headingText: "Full Name",
                      focusNode: controller.nameNode,
                      prefixIcon: Iconsax.user_copy,
                      onChanged: (value) {
                        controller.driverFormKey.currentState!.validate();
                      },
                      validator: (value) => Validator.validateName(value),
                      onSubmit: (p0) {
                        Utils.fieldFocusChange(
                            context, controller.nameNode, controller.phoneNode);
                      },
                    ),
                    MyTextFeild(
                      controller: controller.phoneController,
                      headingText: "Phone Number",
                      focusNode: controller.phoneNode,
                      prefixIcon: Iconsax.call_add_copy,
                      validator: Validator().validateContactNo,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(10)
                      ],
                      onChanged: (value) {
                        controller.driverFormKey.currentState!.validate();
                      },
                      onSubmit: (p0) {
                        Utils.fieldFocusChange(context, controller.phoneNode,
                            controller.emailNode);
                      },
                    ),
                    MyTextFeild(
                      readOnly: true,
                      controller: controller.emailController,
                      headingText: "Email Address",
                      focusNode: controller.emailNode,
                      prefixIcon: Iconsax.direct_copy,
                      validator: Validator().validateEmail,
                      onChanged: (value) {
                        controller.driverFormKey.currentState!.validate();
                      },
                      onSubmit: (p0) {
                        Utils.fieldFocusChange(context, controller.emailNode,
                            controller.streetAddressNode);
                      },
                      suffixIcon: Icons.lock_outlined,
                    ),
                    MyTextFeild(
                      controller: controller.streetAddressController,
                      headingText: "Street Address",
                      focusNode: controller.streetAddressNode,
                      prefixIcon: Iconsax.location_copy,
                      validator: Validator().nullValidator,
                      onChanged: (value) {
                        controller.driverFormKey.currentState!.validate();
                      },
                      onSubmit: (p0) {
                        Utils.fieldFocusChange(context,
                            controller.streetAddressNode, controller.cityNode);
                      },
                    ),
                    MyTextFeild(
                      controller: controller.cityController,
                      headingText: "City",
                      focusNode: controller.cityNode,
                      prefixIcon: Iconsax.map_1_copy,
                      validator: Validator().nullValidator,
                      onChanged: (value) {
                        controller.driverFormKey.currentState!.validate();
                      },
                      onSubmit: (p0) {
                        Utils.fieldFocusChange(
                            context, controller.cityNode, controller.stateNode);
                      },
                    ),
                    MyTextFeild(
                      controller: controller.stateController,
                      headingText: "State",
                      focusNode: controller.stateNode,
                      prefixIcon: Iconsax.map_copy,
                      validator: Validator().nullValidator,
                      onChanged: (value) {
                        controller.driverFormKey.currentState!.validate();
                      },
                      onSubmit: (p0) {
                        Utils.fieldFocusChange(
                            context, controller.stateNode, controller.zipNode);
                      },
                    ),
                    MyTextFeild(
                      controller: controller.zipCodeController,
                      headingText: "Zip Code",
                      prefixIcon: Iconsax.computing_copy,
                      focusNode: controller.zipNode,
                      validator: Validator().nullValidator,
                      onChanged: (value) {
                        controller.driverFormKey.currentState!.validate();
                      },
                    ),
                    // Upload identity
                    SizedBox(height: height * 0.025),

                    Obx(() {
                      if (controller.updateDocumentLoading.value) {
                        return SizedBox(
                          width: width,
                          height: height * 0.2,
                          child: Center(
                            child: CircularProgressIndicator(
                              color: AppColor.redColor,
                            ),
                          ),
                        );
                      } else {
                        return AppCacheImage(
                          width: width,
                          height: height * 0.2,
                          image: controller.driver.value.document ?? '',
                          isNetworkImage: true,
                          fit: BoxFit.contain,
                          errorWidget: Image.asset(
                            AppImages.imageNotFound,
                            fit: BoxFit.cover,
                          ),
                        );
                      }
                    }),
                    CustomButton(
                      buttonColor: AppColor.redColor.withOpacity(0.8),
                      hspacing: width * 0.06,
                      text: "Change Document",
                      onTap: () => controller.changeDocumentImage(),
                      fontSize: width * 0.035,
                      vspacing: height * 0.01,
                    ),
                    SizedBox(height: height * 0.01),
                    Obx(() {
                      return controller.vehicleLocalList.length == 0
                          ? Center(
                              child: Text("No vehicle added yet"),
                            )
                          : ListView.builder(
                              physics: const NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              itemCount: controller.vehicleLocalList.length,
                              itemBuilder: (context, index) {
                                if (controller.vehicleLocalList.isNotEmpty &&
                                    index <
                                        controller.vehicleLocalList.length) {
                                  var vehicle =
                                      controller.vehicleLocalList[index];
                                  return VehicleSection(
                                    index: index,
                                    vehicle: vehicle!,
                                    onDelete: () => controller.removeVehicle(
                                        index), // Add delete option
                                  );
                                } else {
                                  return SizedBox(); // Or a message that says "No vehicle"
                                }
                                // var vehicle = controller.vehicleLocalList[index];
                                // return VehicleSelection(
                                //   index: index,
                                //   vehicle: vehicle!,
                                //   onDelete: () => controller.removeVehicle(index), // Add delete option
                                // );
                              },
                            );
                    }),
                  ],
                ),
              ),

              // Button to add new vehicle
              GestureDetector(
                onTap: () => controller.addVehicle(), // Add new vehicle
                child: Container(
                  width: width * 0.46,
                  padding: EdgeInsets.symmetric(
                      horizontal: width * 0.02, vertical: height * 0.01),
                  decoration: BoxDecoration(
                    color: AppColor.redColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(width * 0.02),
                    border: Border.all(
                        width: width * 0.002,
                        color: AppColor.redColor.withOpacity(0.4)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Icon(Icons.add_circle,
                          color: AppColor.redColor, size: width * 0.05),
                      SizedBox(width: width * 0.01),
                      MyTextPoppines(
                          text: "Add Vehicle",
                          fontSize: width * 0.038,
                          color: AppColor.redColor,
                          fontWeight: FontWeight.w600),
                    ],
                  ),
                ),
              ),

              SizedBox(height: height * 0.02),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.045,
            vertical: height * 0.01,
          ),
          child: SizedBox(
            height: height * 0.085,
            child: Column(
              children: [
                CustomButton(
                  text: "Update",
                  onTap: () {
                    // MySnackBar.showSuccess(
                    //   title: "Driver Edited",
                    //   message: "driver is edited successfully",
                    // );
                    // Navigator.of(context).pop();
                    controller.updateDriverProfile();
                  },
                ),
                SizedBox(height: height * 0.01),
                // CustomButton(
                //   text: "Delete",
                //   buttonColor: AppColor.black,
                //   onTap: () {
                //     MySnackBar.showSuccess(
                //       title: "Driver Deleted",
                //       message: "driver is deleted successfully",
                //     );
                //     Navigator.of(context).pop();
                //   },
                // ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
