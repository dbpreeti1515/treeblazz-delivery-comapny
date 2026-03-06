import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:tb_company/controllers/network_controller.dart';
import 'package:tb_company/controllers/user_controller.dart';
import 'package:tb_company/data/repositories/auth_repository.dart';
import 'package:tb_company/data/repositories/driver_repository.dart';
import 'package:tb_company/utils/comman/app_snackbar.dart';
import 'package:tb_company/utils/constant/app_images.dart';

import '../../../../data/models/deliveryCompanyModel.dart';
import '../../../../data/repositories/delivery_company_repository.dart';
import '../../../../data/repositories/store_repository.dart';
import '../../../../data/repositories/user_repository.dart';
import '../../../../utils/constant/enum.dart';
import '../../../../utils/popups/full_screen_loader.dart';

class SignInController extends GetxController {
  static SignInController get instance => Get.find();

  /// Variables
  final rememberMe = false.obs;
  final hidePassword = true.obs;
  final localStorage = GetStorage();
  final signInFormKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final userController = Get.put(UserController());
  final deliveryRepository = Get.put(DeliveryCompanyRepository());
  final userRepository = Get.put(UserRepository());
  final storeRepository = Get.put(StoreRepository());
  final driverRepository = Get.put(DriverRepository());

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
      final user = await deliveryRepository
          .fetchDeliveryCompanyDetails(userCredential.user!.uid);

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
        MySnackBar.showSuccess(
          title: 'Logged in successfully',
          message: 'Welcome ${user.userName}',
        );
        userController.fetchDeliveryCompanyData();
        FullScreenLoader.stopLoading();
        AuthRepository.instance.screenRedirect();
      } else {
        MySnackBar.showError(
          title: 'Role mismatch',
          message: 'Please create an account with the correct role.',
        );
        FullScreenLoader.stopLoading();
        await AuthRepository.instance.logout();
      }

      // Remove Loader

      emailController.clear();
      passwordController.clear();

      // Move to Verify Email Screen
      // Get.to(() => const NavigationMenu());
    } catch (e, stackTrace) {
      // Show some Generic Error to the user'
      MySnackBar.showError(title: e.toString());
      print("Error: $e and $stackTrace");
      FullScreenLoader.stopLoading();
    }
  }

  Future<void> googleSignIn() async {
    print("Google SignIn");
    try {
      FullScreenLoader.openLoadingDialog(
        "Logging you in...",
        AppImages.loadingAnimation,
      );

      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        FullScreenLoader.stopLoading();
        return;
      }
      print("Google SignIn 2");

      // Trigger Google sign-in to get user email first
      final userCredential = await AuthRepository.instance.signInWIthGoogle();
      if (userCredential == null) {
        print("Profile is null");
        FullScreenLoader.stopLoading();
        return;
      }

      final uid = userCredential.user!.uid;
      final email = userCredential.user!.email!;
      print('Google User Email: $email');

      // 1. Check if user exists in deliveryCompany collection
      final deliveryUser =
          await deliveryRepository.fetchDeliveryCompanyDetailsByEmail(email);
      if (deliveryUser.id.isNotEmpty) {
        // DeliveryCompany account exists — check role and login
        if (deliveryUser.role == Role.deliveryCompany) {
          print("DeliveryCompany user found: $deliveryUser");
          FullScreenLoader.stopLoading();
          MySnackBar.showSuccess(
            title: 'Logged in successfully',
            message: 'Welcome ${deliveryUser.userName}',
          );

          userController.fetchDeliveryCompanyData();

          AuthRepository.instance.screenRedirect();
          return;
        } else {
          // Role mismatch
          await FirebaseAuth.instance.signOut();
          await GoogleSignIn().signOut();
          FullScreenLoader.stopLoading();
          MySnackBar.showError(
            title: "Access Denied",
            message: "This account is not authorized for this app.",
          );
          return;
        }
      }

      // 2. If not found in deliveryCompany, check store collection
      final storeUser = await storeRepository.isStoreEmail(email);
      print("Store User: $storeUser");
      if (storeUser) {
        FullScreenLoader.stopLoading();
        MySnackBar.showError(
          title: "Account Exists",
          message:
              "An account with this email exists. Please create a new DeliveryCompany account.",
        );
        await FirebaseAuth.instance.signOut();
        await GoogleSignIn().signOut();
        return;
      }

      // 3. Check user collection
      final normalUser = await userRepository.isUserEmail(email);
      print("Normal User: $normalUser");
      if (normalUser) {
        FullScreenLoader.stopLoading();
        MySnackBar.showError(
          title: "Account Exists",
          message:
              "An account with this email exists. Please create a new DeliveryCompany account.",
        );
        await FirebaseAuth.instance.signOut();
        await GoogleSignIn().signOut();
        return;
      }
      final driver = await driverRepository.isDriverExitsEmail(email);
      print("Driver: $driver");
      if (normalUser) {
        FullScreenLoader.stopLoading();
        MySnackBar.showError(
          title: "Account Exists",
          message:
              "An account with this email exists. Please create a new DeliveryCompany account.",
        );
        await FirebaseAuth.instance.signOut();
        await GoogleSignIn().signOut();
        return;
      }

      // 4. If email not found anywhere, create new deliveryCompany user
      final newUser = DeliveryCompanyModel(
        id: uid,
        userName: userCredential.user!.displayName ?? '',
        email: email,
        phone: userCredential.user!.phoneNumber ?? '',
        profilePicture: userCredential.user!.photoURL ?? '',
        role: Role.deliveryCompany,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        status: true,
      );
      print('Creating new deliveryCompany user: ${newUser.toJson()}');

      await deliveryRepository.saveDeliverCompanyRecord(newUser);
      userController.fetchDeliveryCompanyData();

      FullScreenLoader.stopLoading();
      MySnackBar.showSuccess(
        title: 'Congratulations',
        message: 'Your account has been created.',
      );

      AuthRepository.instance.screenRedirect();
    } catch (e, stackTrace) {
      FullScreenLoader.stopLoading();
      print("Error: $e and $stackTrace");
      MySnackBar.showError(title: e.toString());
    }
  }

  void clearFields() {
    emailController.clear();
    passwordController.clear();
  }

  @override
  void onClose() {
    clearFields();
    super.onClose();
  }
}
