import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tb_company/features/dynamic/auth/view/screen/signin_screen.dart';
import 'package:tb_company/utils/comman/my_button.dart';
import 'package:tb_company/utils/comman/my_text.dart';
import 'package:tb_company/utils/comman/my_textfeild.dart';
import 'package:tb_company/utils/comman/sizes.dart';
import 'package:tb_company/utils/constant/app_colors.dart';
import 'package:tb_company/utils/constant/app_text.dart';

import '../../../../../utils/validators/validators.dart';
import '../../controller/forget_password_controller.dart';

class ForgetPasswordScreen extends StatelessWidget {
  const ForgetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    final controller = Get.put(ForgetPasswordController());
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed: () {
              controller.clearFields();
              Get.offAll(() => const SignInScreen());
            },
            icon: const Icon(CupertinoIcons.clear),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(TSizes.defaultSpace),
        child: Form(
          key: controller.forgetpasswordFromKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Heading
              // Title & Subtitle
              MyTextPoppines(
                text: AppText.forgetPasswordTitle,
                fontSize: width * 0.052,
                fontWeight: FontWeight.bold,
              ),
              const SizedBox(height: TSizes.spaceBtwItems),
              MyTextPoppines(
                text: AppText.forgetPasswordSubTitle,
                fontSize: width * 0.028,
                fontWeight: FontWeight.w500,
                maxLines: 5,
                color: AppColor.black.withValues(alpha: 0.4),
                height: 1.5,
              ),
              SizedBox(height: height * 0.05),
              // Text field
              MyTextFeild(
                controller: controller.email,
                headingText: "Email",
                hintText: "Enter your email",
                validator: (value) => Validator().validateEmail(value),
              ),
              const SizedBox(height: TSizes.spaceBtwSections),
              CustomButton(
                text: "Submit",
                fontSize: width * 0.042,
                vspacing: height * 0.018,
                onTap: () {
                  if (!controller.forgetpasswordFromKey.currentState!
                      .validate()) {
                    return;
                  }

                  controller.sendPasswordResetEmail();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
