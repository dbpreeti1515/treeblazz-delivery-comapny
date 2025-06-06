import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:tb_company/features/dynamic/auth/view/widgets/passwordTextFeild.dart';
import 'package:tb_company/utils/comman/my_appbar.dart';

import '../../../../utils/comman/my_button.dart';
import '../../../../utils/utils.dart';
import '../../../../utils/validators/validators.dart';
import '../controller/change_password_controller.dart';

class ChangePasswordScreen extends StatelessWidget {
  static const String routeName = '/changePassword';
  const ChangePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = Get.put(ChangePasswordController());

    return Scaffold(
      appBar: const MyAppBar(text: "Change Password"),
      body: Padding(
        padding: EdgeInsets.symmetric(
          vertical: height * 0.01,
          horizontal: width * 0.06,
        ),
        child: Form(
          key: controller.changePasswordFromKey,
          autovalidateMode: AutovalidateMode.disabled,
          child: Column(
            children: [
              PasswordTextFeild(
                controller: controller.oldPassword,
                headingText: "Current Password",
                hintText: "Enter old password",
                validator: Validator().validatePassword,
                focusNode: controller.oldPasswordNode,
                onChanged: (value) {
                  controller.changePasswordFromKey.currentState!.validate();
                },
                onSubmit: (p0) {
                  Utils.fieldFocusChange(context, controller.oldPasswordNode,
                      controller.passwordNode);
                },
              ),
              PasswordTextFeild(
                controller: controller.newPassword,
                headingText: "New Password",
                hintText: "Enter new password",
                prefixIcon: Iconsax.security_safe_copy,
                focusNode: controller.passwordNode,
                validator: Validator().validatePassword,
                onChanged: (value) {
                  controller.changePasswordFromKey.currentState!.validate();
                },
                onSubmit: (p0) {
                  Utils.fieldFocusChange(context, controller.passwordNode,
                      controller.confirmPasswordNode);
                },
              ),
              PasswordTextFeild(
                controller: controller.confirmPassword,
                headingText: "Confirm Password",
                hintText: "Enter confirm password",
                prefixIcon: Iconsax.security_safe_copy,
                focusNode: controller.confirmPasswordNode,
                onChanged: (value) {
                  controller.changePasswordFromKey.currentState!.validate();
                },
                validator: (value) {
                  return Validator().validateConfirmPassword(
                    value: value,
                    valController: controller.newPassword.text,
                  );
                },
              ),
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
                controller.changePassword();
              },
              vspacing: height * 0.02,
              fontSize: width * 0.05,
            ),
          ),
        ),
      ),
    );
  }
}
