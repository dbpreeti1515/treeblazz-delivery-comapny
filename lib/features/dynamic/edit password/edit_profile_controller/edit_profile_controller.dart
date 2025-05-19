import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../controllers/user_controller.dart';

class EditProfileController extends  GetxController{
  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  final userController = UserController.instance;

  @override
  void onInit() {
    nameController.text = userController.user.value.userName;
    phoneController.text = userController.user.value.phone;
    emailController.text = userController.user.value.email;
    super.onInit();
  }
}