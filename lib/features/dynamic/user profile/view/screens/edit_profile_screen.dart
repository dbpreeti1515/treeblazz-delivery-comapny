import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:tb_company/features/dynamic/user%20profile/controller/edit_profile_controller.dart';
import 'package:tb_company/utils/constant/app_images.dart';
import 'package:tb_company/utils/comman/my_appbar.dart';
import 'package:tb_company/utils/comman/my_textfeild.dart';

import '../../../../../controllers/user_controller.dart';
import '../../../../../utils/comman/image/app_circular_image.dart';
import '../../../../../utils/comman/image/full_screen_image_viewer.dart';
import '../../../../../utils/comman/my_button.dart';
import '../../../../../utils/comman/sizes.dart';
import '../../../../../utils/constant/app_colors.dart';
import '../../../../../utils/validators/validators.dart';

class EditProfileScreen extends StatelessWidget {
  static const String routeName = '/editProfile';
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = Get.put(EditProfileController());
    final userController = UserController.instance;
    return Scaffold(
      appBar: const MyAppBar(text: "Edit Profile"),
      body: Padding(
        padding: EdgeInsets.symmetric(
          vertical: height * 0.01,
          horizontal: width * 0.05,
        ),
        child: Form(
          key: controller.editNameFormKey,
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.24),
                // -- Profile Images + Change button
                child: Stack(
                  children: [
                    Obx(() {
                      if (userController.updateProfilePictureLoading.value ==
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
                        // onTap: () => Get.to(
                        //   () => FullScreenImageView(
                        //     images: [userController.user.value.profilePicture],
                        //     currentIndex: 0,
                        //   ),
                        // ),
                        child: AppCircularImage(
                          width: width * 0.12,
                          height: height * 0.12,
                          image: userController.user.value.profilePicture,
                          isNetworkImage:
                              userController.user.value.profilePicture.isNotEmpty,
                        ),
                      );
                    }),
                    Positioned(
                      right: 0,
                      bottom: 10,
                      child: InkWell(
                        onTap: () => userController.uploadProfileImage(),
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
              SizedBox(height: height * 0.03),
              MyTextFeild(
                controller: controller.nameController,
                headingText: "Full Name",
                hintText: "John Doe",
                prefixIcon: Iconsax.user_edit_copy,
                keyboardType: TextInputType.name,
                validator: (value)=> Validator.validateName(value),
              ),
              MyTextFeild(
                controller: controller.phoneController,
                headingText: "Phone Number",
                hintText: "+91 85495-90567",

                keyboardType: TextInputType.phone,
                validator: Validator().validateContactNo,
                inputFormatters: [
                  LengthLimitingTextInputFormatter(10),
                  FilteringTextInputFormatter.digitsOnly,
                ],
                prefixIcon: Iconsax.call_copy,
              ),
              MyTextFeild(
                readOnly: true,
                suffixIcon: Iconsax.lock_copy,
                controller: controller.emailController,
                headingText: "Email Address",
                hintText: "johndoe@gmail.com",
                prefixIcon: Iconsax.direct_copy,
              )
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.062,
            vertical: height * 0.02,
          ),
          child: SizedBox(
            height: height * 0.07,
            child: CustomButton(
              text: "Update",
              onTap: () {
                controller.updateProfile(
        
                );
        
              },
              fontSize: width * 0.045,
              vspacing: height * 0.02,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
