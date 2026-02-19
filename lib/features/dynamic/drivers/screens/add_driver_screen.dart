import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:tb_company/features/dynamic/drivers/controller/add_driver_controller.dart';
import 'package:tb_company/features/dynamic/drivers/widgets/select_section.dart';
import 'package:tb_company/features/dynamic/drivers/widgets/upload_vehicle_identity.dart';
import 'package:tb_company/utils/comman/my_appbar.dart';
import 'package:tb_company/utils/comman/my_textfeild.dart';
import 'package:tb_company/utils/constant/app_images.dart';

import '../../../../utils/comman/my_button.dart';
import '../../../../utils/comman/my_text.dart';
import '../../../../utils/constant/app_colors.dart';
import '../../../../utils/utils.dart';
import '../../../../utils/validators/validators.dart';

class AddDriverScreen extends StatelessWidget {
  static const String routeName = '/addDriver';
  const AddDriverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = Get.put(AddDriverController());

    return Scaffold(
      appBar: const MyAppBar(text: "Add Driver"),
      body: Obx(() {
        return controller.isLoading.value
            ? const Center(
                child: CircularProgressIndicator(),
              )
            : Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.045),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: width * 0.24),
                        child: Stack(
                          children: [
                            CircleAvatar(
                              radius: width * 0.18,
                              backgroundImage: (controller
                                      .profileImages.value.path.isNotEmpty)
                                  ? FileImage(
                                      File(controller.profileImages.value.path))
                                  : const AssetImage(AppImages.man)
                                      as ImageProvider,
                            ),
                            Positioned(
                                right: 0,
                                bottom: 10,
                                child: CircleAvatar(
                                  radius: width * 0.04,
                                  backgroundColor:
                                      const Color.fromARGB(255, 206, 206, 206),
                                  child: IconButton(
                                    onPressed: () {
                                      controller.pickImageFromOption();
                                    },
                                    icon: Icon(
                                      Icons.edit,
                                      size: width * 0.05,
                                    ),
                                  ),
                                ))
                          ],
                        ),
                      ),
                      // Textfields
                      Form(
                        key: controller.driverFormKey,
                        autovalidateMode: AutovalidateMode.disabled,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            MyTextFeild(
                              controller: controller.nameController,
                              headingText: "Full Name",
                              focusNode: controller.nameNode,
                              prefixIcon: Iconsax.user_copy,
                              onChanged: (value) {
                                controller.driverFormKey.currentState!
                                    .validate();
                              },
                              validator: (value) =>
                                  Validator.validateName(value),
                              onSubmit: (p0) {
                                Utils.fieldFocusChange(context,
                                    controller.nameNode, controller.phoneNode);
                              },
                            ),
                            MyTextFeild(
                              controller: controller.phoneController,
                              headingText: "Phone Number",
                              focusNode: controller.phoneNode,
                              keyboardType: TextInputType.phone,
                              prefixIcon: Iconsax.call_add_copy,
                              validator: Validator().validateContactNo,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                                LengthLimitingTextInputFormatter(10)
                              ],
                              onChanged: (value) {
                                controller.driverFormKey.currentState!
                                    .validate();
                              },
                              onSubmit: (p0) {
                                Utils.fieldFocusChange(context,
                                    controller.phoneNode, controller.emailNode);
                              },
                            ),
                            MyTextFeild(
                              controller: controller.emailController,
                              headingText: "Email Address",
                              focusNode: controller.emailNode,
                              prefixIcon: Iconsax.direct_copy,
                              validator: Validator().validateEmail,
                              onChanged: (value) {
                                controller.driverFormKey.currentState!
                                    .validate();
                              },
                              onSubmit: (p0) {
                                Utils.fieldFocusChange(
                                    context,
                                    controller.emailNode,
                                    controller.streetAddressNode);
                              },
                            ),
                            MyTextFeild(
                              controller: controller.streetAddressController,
                              headingText: "Street Address",
                              focusNode: controller.streetAddressNode,
                              prefixIcon: Iconsax.location_copy,
                              validator: Validator().nullValidator,
                              onChanged: (value) {
                                controller.driverFormKey.currentState!
                                    .validate();
                              },
                              onSubmit: (p0) {
                                Utils.fieldFocusChange(
                                    context,
                                    controller.streetAddressNode,
                                    controller.cityNode);
                              },
                            ),
                            MyTextFeild(
                              controller: controller.cityController,
                              headingText: "City",
                              focusNode: controller.cityNode,
                              prefixIcon: Iconsax.map_1_copy,
                              validator: Validator().nullValidator,
                              onChanged: (value) {
                                controller.driverFormKey.currentState!
                                    .validate();
                              },
                              onSubmit: (p0) {
                                Utils.fieldFocusChange(context,
                                    controller.cityNode, controller.stateNode);
                              },
                            ),
                            MyTextFeild(
                              controller: controller.stateController,
                              headingText: "State",
                              focusNode: controller.stateNode,
                              prefixIcon: Iconsax.map_copy,
                              validator: Validator().nullValidator,
                              onChanged: (value) {
                                controller.driverFormKey.currentState!
                                    .validate();
                              },
                              onSubmit: (p0) {
                                Utils.fieldFocusChange(context,
                                    controller.stateNode, controller.zipNode);
                              },
                            ),
                            MyTextFeild(
                              controller: controller.zipCodeController,
                              headingText: "Zip Code",
                              prefixIcon: Iconsax.computing_copy,
                              keyboardType: TextInputType.number,
                              focusNode: controller.zipNode,
                              validator: Validator().nullValidator,
                              onChanged: (value) {
                                controller.driverFormKey.currentState!
                                    .validate();
                              },
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                                LengthLimitingTextInputFormatter(6)
                              ],
                            ),
                            
                            SizedBox(height: height * 0.025),
                            Obx(
                              () => ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: controller.vehiclesList.length,
                                itemBuilder: (context, typeIndex) {
                                  //controller.ensureVehicleListLength(typeIndex);
                                  var vehicle =
                                      controller.vehiclesList[typeIndex];
                                  return VehicleSection(
                                    index: typeIndex,
                                    vehicle: vehicle,
                                    onDelete: () => controller.removeVehicle(
                                        typeIndex), // Add delete option
                                  );
                                },
                              ),
                            ),
                            SizedBox(height: height * 0.015),
                            GestureDetector(
                              onTap: () {
                                controller.addNewVehicle();
                              },
                              child: Container(
                                width: width * 0.5,
                                padding: EdgeInsets.symmetric(
                                  horizontal: width * 0.02,
                                  vertical: height * 0.01,
                                ),
                                decoration: BoxDecoration(
                                  color:
                                      AppColor.redColor.withValues(alpha: 0.1),
                                  borderRadius:
                                      BorderRadius.circular(width * 0.02),
                                  border: Border.all(
                                    width: width * 0.002,
                                    color: AppColor.redColor
                                        .withValues(alpha: 0.4),
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.add_circle,
                                        color: AppColor.redColor,
                                        size: width * 0.05),
                                    SizedBox(width: width * 0.01),
                                    MyTextPoppines(
                                      text: "Add more Vehicle",
                                      fontSize: width * 0.038,
                                      color: AppColor.redColor,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Upload identity
                      const VehicleUploadIdentity(),
                      SizedBox(height: height * 0.02),
                    ],
                  ),
                ),
              );
      }),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.062,
            vertical: height * 0.02,
          ),
          child: SizedBox(
            height: height * 0.075,
            child: CustomButton(
              text: "Save",
              onTap: () {
                controller.createDriverProfile(context);
              },
            ),
          ),
        ),
      ),
    );
  }
}
