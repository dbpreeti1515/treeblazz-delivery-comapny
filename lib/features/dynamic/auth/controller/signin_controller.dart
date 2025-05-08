import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:tb_company/controllers/network_controller.dart';
import 'package:tb_company/controllers/user_controller.dart';
import 'package:tb_company/data/repositories/auth_repository.dart';
import 'package:tb_company/features/static/navigation%20menu/view/app_navigation_menu.dart';
import 'package:tb_company/utils/comman/app_snackbar.dart';
import 'package:tb_company/utils/constant/app_images.dart';

import '../../../../data/repositories/user_repository.dart';
import '../../../../utils/constant/enum.dart';
import '../../../../utils/popups/full_screen_loader.dart';

class SigninController extends GetxController {
  static SigninController get instance => Get.find();

  /// Variables
  final rememberMe = false.obs;
  final hidePassword = true.obs;
  final localStorage = GetStorage();
  final signInFormKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final userController = Get.put(UserController());
  final userRepository = Get.put(UserRepository());
  // @override
  // void onInit() {
  //   emailController.text = localStorage.read("REMEMBER_ME_EMAIL");
  //   passwordController.text = localStorage.read("REMEMBER_ME_PASSWORD");
  //   super.onInit();
  // }

  // -- Email and Password Signin
  Future<void> emailAndPasswordSignIn() async {
    try {
      // Start Loading
      FullScreenLoader.openLoadingDialog(
        "Logging you in...",
        AppImages.loadingAnimation,
      );

      // Check Internet connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        MySnackBar.showError(
          title: "No Internet Connection",
          message: "Connect to a network for making this request",
        );
        // Remove Loader
        FullScreenLoader.stopLoading();
        return;
      }

      // Form Validation
      if (!signInFormKey.currentState!.validate()) {
        // Remove Loader
        FullScreenLoader.stopLoading();
        return;
      }

      // Save Data if Remember Me is selected
      if (rememberMe.value) {
        localStorage.write("REMEMBER_ME_EMAIL", emailController.text.trim());
        localStorage.write(
            "REMEMBER_ME_PASSWORD", passwordController.text.trim());
      }

      // Signin user using Email & Password Authentication
      final userCredential =
          await AuthRepository.instance.signinWithEmailAndPassword(
        emailController.text.trim(),
        passwordController.text.trim(),
      );
      print(
          "UserCredential: $userCredential and ${userCredential.user?.email} and ${userCredential.user?.uid}");
      // Fetch user data from Firestore (check if user exists)
      final user = await userRepository.fetchDeliveryCompanyDetails();

      print('here is the userid ${user.id} and ${user.toJson()}');

      // If the user does not exist or the user document is empty, show error
      if (user.id.isEmpty) {
        await GoogleSignIn().signOut();
        // Remove the user data from the local storage
        //  await AppLocalStorage.reset();
        await FirebaseAuth.instance.signOut();
        print("User not found");

        MySnackBar.showError(
            title: 'User not found.', message: 'Please create an account.');
        FullScreenLoader.stopLoading();
        return;
      }

      // Role-based validation: Check user's role
      if (user.role == Role.deliveryCompany) {
        AuthRepository.instance.screenRedirect();
        MySnackBar.showSuccess(
          title: 'Logged in successfully',
          message: 'Welcome ${user.userName}',
        );
      } else {
        await AuthRepository.instance.logout();
        MySnackBar.showError(
          title: 'Role mismatch',
          message: 'Please create an account with the correct role.',
        );
      }

      // Remove Loader
      FullScreenLoader.stopLoading();
      emailController.clear();
      passwordController.clear();

      // Move to Verify Email Screen
      Get.to(() => const NavigationMenu());
    } catch (e, stackTrace) {
      // Show some Generic Error to the user'
      MySnackBar.showError(title: e.toString());
      print("Error: $e and $stackTrace");
      FullScreenLoader.stopLoading();
    }
  }

  // -- Google SignIn Authentication
  Future<void> googleSignIn() async {
    try {
      // Start Loading
      FullScreenLoader.openLoadingDialog(
        "Logging you in...",
        AppImages.loadingAnimation,
      );

      // Check Internet connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        // Remove Loader
        FullScreenLoader.stopLoading();
        return;
      }

      // Google Authentication
      final userCredential = await AuthRepository.instance.signInWIthGoogle();

      // Store User Record
      await userController.saveUserRecord(userCredential);

      // Remove Loader
      FullScreenLoader.stopLoading();

      // Redirect
      AuthRepository.instance.screenRedirect();
    } catch (e) {
      // Remove Loader
      FullScreenLoader.stopLoading();
      // Show some Generic Error to the user'
      MySnackBar.showError(title: e.toString());
    }
  }
}
