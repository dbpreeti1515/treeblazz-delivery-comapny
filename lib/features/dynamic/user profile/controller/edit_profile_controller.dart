import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../controllers/network_controller.dart';
import '../../../../controllers/user_controller.dart';
import '../../../../data/repositories/delivery_company_repository.dart';
import '../../../../utils/comman/app_snackbar.dart';
import '../../../../utils/constant/app_images.dart';
import '../../../../utils/constant/app_text.dart';
import '../../../../utils/popups/full_screen_loader.dart';

class EditProfileController extends  GetxController{
  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  final userController = UserController.instance;
  final editNameFormKey = GlobalKey<FormState>();
  final userRepository = DeliveryCompanyRepository.instance;

  @override
  void onInit() {
    loadData();

    super.onInit();
  }
  void loadData() {
    nameController.text = userController.user.value.userName;
    phoneController.text = userController.user.value.mobile;
    emailController.text = userController.user.value.email;
  }


  void updateProfile()async {
    try {
      // Start Loading
      FullScreenLoader.openLoadingDialog(
        "We are updateing your information...",
        AppImages.loadingAnimation,
      );

      // Check Internet connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        MySnackBar.customToast(message: AppText.noInternetMessage);
        FullScreenLoader.stopLoading(); // Remove Loader
        return;
      }

      // Form Validation
      if (!editNameFormKey.currentState!.validate()) {
        FullScreenLoader.stopLoading(); // Remove Loader
        return;
      }
      if (userController.user.value.userName == nameController.text.trim() &&
          userController.user.value.mobile == phoneController.text.trim()) {
        MySnackBar.showWarning(
          title: "No Change",
          message: "You have not made any changes",
        );
        FullScreenLoader.stopLoading(); // Remove Loader
        return;
      }

      // Update user's name in the Firebase Firestore
      Map<String, dynamic> data = {
        "userName": nameController.text.trim(),
        "phone": phoneController.text.trim(),
      };
      await userRepository.updateSingleField(data);

      // Update the user's name in the controller
      userController.user.value.userName = nameController.text.trim();
      userController.user.value.mobile = phoneController.text.trim();
      userController.user.refresh();

      // Remove Loader
      FullScreenLoader.stopLoading();

      // Show Success Message
      MySnackBar.showSuccess(
        title: 'Congratulations',
        message: 'Profile updated successfully.',
      );

      // Redirect to Back Screen
      Navigator.of(Get.context!).pop();
    } catch (e) {
      // Remove Loader
      FullScreenLoader.stopLoading();
      // Show some Generic Error to the user'
      MySnackBar.showWarning(title: e.toString());
    }
  }

}