import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:tb_company/features/dynamic/auth/view/screen/otp_screen.dart';
import 'package:tb_company/controllers/network_controller.dart';
import 'package:tb_company/data/models/delivery_company_model.dart';
import 'package:tb_company/data/repositories/auth_repository.dart';
import 'package:tb_company/data/repositories/delivery_company_repository.dart';

import 'package:tb_company/utils/comman/app_snackbar.dart';
import 'package:tb_company/utils/constant/app_images.dart';
import 'package:tb_company/utils/popups/full_screen_loader.dart';

import '../../../../utils/constant/enum.dart';
import '../../../../utils/utils.dart';

class SignupController extends GetxController {
  static SignupController get instance => Get.find();

  /// Variables
  final Rx<bool> _isTNCAccepted = false.obs;
  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confrimPasswordController = TextEditingController();
  TextEditingController addressController = TextEditingController();

  var isSocialAuth = false.obs;
  String socialUid = '';
  String socialProfilePicture = '';

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments != null) {
      final args = Get.arguments as Map<String, dynamic>;
      if (args['isSocialAuth'] == true) {
        isSocialAuth.value = true;
        nameController.text = args['name'] ?? '';
        emailController.text = args['email'] ?? '';
        socialUid = args['uid'] ?? '';
        socialProfilePicture = args['profilePicture'] ?? '';
      }
    }
  }

  FocusNode nameNode = FocusNode();
  FocusNode phoneNode = FocusNode();
  FocusNode emailNode = FocusNode();
  FocusNode passwordNode = FocusNode();
  FocusNode confirmPasswordNode = FocusNode();
  FocusNode addressNode = FocusNode();

  /// Getters
  bool get isTNCAccepted => _isTNCAccepted.value;

  // on Terms and Conditions Clicked
  void onTNCTapped() => _isTNCAccepted.value = !_isTNCAccepted.value;

  // SIGNUP
  Future<void> onSignUp(
      BuildContext context, GlobalKey<FormState> formKey) async {
    try {
      // Start Loading
      FullScreenLoader.openLoadingDialog(
        "We are processing your information...",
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
      if (!formKey.currentState!.validate()) {
        // Remove Loader
        FullScreenLoader.stopLoading();
        return;
      }

      // Check passwords if not social auth
      if (!isSocialAuth.value) {
        if (passwordController.text.trim().isEmpty) {
          FullScreenLoader.stopLoading();
          MySnackBar.showWarning(title: "Password is required");
          return;
        }
      }

      // Privacy Policy Check
      if (!_isTNCAccepted.value) {
        // Remove Loader
        FullScreenLoader.stopLoading();
        MySnackBar.showWarning(
          title: "Accept Privacy Policy & Terms of Use",
          message:
              "In order to create account, you must have to read and accept the Privacy Policy & Terms of Use.",
        );
        return;
      }

      // Register user in the Firebase Authentication & Save user data in the Firebase
      UserCredential? userCredential;
      String uidToUse;
      
      if (isSocialAuth.value) {
        // For social authentication, we already have the authenticated user uid
        uidToUse = socialUid;
      } else {
        userCredential =
            await AuthRepository.instance.registerWithEmailAndPassword(
          emailController.text.trim(),
          passwordController.text.trim(),
        );
        uidToUse = userCredential.user!.uid;
      }

      // Format phone number to E.164
      String phoneNumber = phoneController.text.trim();
      if (!phoneNumber.startsWith('+')) {
        // Default to India (+91) if no country code is provided
        // In a production app, use a country code picker
        phoneNumber = '+91$phoneNumber';
      }

      // print('auth user id: ${userCredential?.user?.uid}');
      print('auth user id: $uidToUse');
      // Save Authenticated user data in the Firebase Firestore
      final newUser = DeliveryCompanyModel(
        id: uidToUse,
        userName: Utils.capitalizeEachWord(nameController.text.trim()),
        email: emailController.text.trim(),
        mobile: phoneNumber, // Use formatted phone number
        profilePicture: '',
        status: true,
        role: Role.deliveryCompany,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      print('new user data: ${newUser.toJson()} and ${newUser.id}');

      final userRepository = Get.put(DeliveryCompanyRepository());
      await userRepository.saveDeliverCompanyRecord(newUser).onError(
            (error, stackTrace) => FullScreenLoader.stopLoading(),
          );
      print('User data saved successfully');

      // Remove Loader
      // FullScreenLoader.stopLoading(); // Don't stop loading here, wait for code sent

      // Initiate Phone Verification
      await FirebaseAuth.instance.verifyPhoneNumber(
        phoneNumber: phoneNumber, // Use formatted phone number
        verificationCompleted: (PhoneAuthCredential credential) {},
        verificationFailed: (FirebaseAuthException e) {
          FullScreenLoader.stopLoading();
          MySnackBar.showError(
              title: "Phone Verification Failed",
              message: e.message ?? "Unknown error");
        },
        codeSent: (String verificationId, int? resendToken) {
          FullScreenLoader.stopLoading();
          Get.toNamed(
            OtpScreen.routeName,
            arguments: {
              'phone': phoneNumber, // Pass formatted number
              'verificationId': verificationId,
            },
          );
        },
        codeAutoRetrievalTimeout: (String verificationId) {},
      );

      // Commented out original direct navigation
      // Get.to(() => VerifyEmailScreen(email: emailController.text.trim()));
    } catch (e) {
      // Remove Loader

      // Show some Generic Error to the user'
      MySnackBar.showWarning(title: e.toString());
      FullScreenLoader.stopLoading();
      rethrow;
    }
  }

  void clearFields() {
    nameController.clear();
    phoneController.clear();
    emailController.clear();
    passwordController.clear();
    confrimPasswordController.clear();
    addressController.clear();
  }

  @override
  void onClose() {
    clearFields();
    super.onClose();
  }
}
