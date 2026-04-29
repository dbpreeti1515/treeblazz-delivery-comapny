import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:tb_company/data/models/delivery_company_model.dart';

import 'package:tb_company/utils/comman/app_snackbar.dart';

import '../data/repositories/delivery_company_repository.dart';
import '../utils/constant/app_text.dart';
import '../utils/constant/enum.dart';
import 'file_picker_controller.dart';
import 'network_controller.dart';
import '../utils/logging/logger.dart';

class UserController extends GetxController {
  static UserController get instance => Get.find();
  final RxBool userLoading = false.obs;
  final userRepository = Get.put(DeliveryCompanyRepository());
  final filePicker = Get.put(FilePickerController());
  Rx<DeliveryCompanyModel> user = DeliveryCompanyModel.empty().obs;
  RxBool updateProfilePictureLoading = false.obs;
  // Save user Record from any Registration provider
  Future<void> saveUserRecord(UserCredential? userCredential) async {
    try {
      if (userCredential != null) {
        // Map Data
        final user = DeliveryCompanyModel(
          id: userCredential.user!.uid,
          userName: userCredential.user!.displayName ?? "",
          email: userCredential.user!.email ?? "",
          mobile: userCredential.user!.phoneNumber ?? "",
          profilePicture: userCredential.user!.photoURL ?? "",
          role: Role.deliveryCompany,
          status: true,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );

        // Store user data
        await userRepository.saveDeliverCompanyRecord(user);
      }
    } catch (e) {
      MySnackBar.showWarning(
        title: "Data not saved",
        message:
            "Something went wrong while saving your information. You can re-save your data in your Profile.",
      );
    }
  }

  Future<void> fetchDeliveryCompanyData() async {
    try {
      userLoading.value = true;

      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        MySnackBar.customToast(message: AppText.noInternetMessage);
        return;
      }

      final currentUser = FirebaseAuth.instance.currentUser;
      if (currentUser == null) {
        throw 'User not authenticated';
      }
      final user = await userRepository
          .fetchDeliveryCompanyDetails(currentUser.uid);
      TLoggerHelper.info(user.toString());
      this.user(user);
      this.user.refresh();
    } catch (e) {
      user(DeliveryCompanyModel.empty());
      MySnackBar.showError(title: e.toString());
      TLoggerHelper.error('Error fetching delivery company data', e);
    } finally {
      userLoading.value = false;
    }
  }

  // Upload Profile Image
  Future<void> uploadProfileImage() async {
    try {
      // Start Loading
      updateProfilePictureLoading.value = true;
      // Check Internet connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        // Stop Loading
        updateProfilePictureLoading.value = false;
        MySnackBar.customToast(
          message: AppText.noInternetMessage,
        );
        return;
      }

      await filePicker.pickSingleImage();

      // If no images was picked
      if (filePicker.image == null) {
        updateProfilePictureLoading.value = false; // Remove Loader
        MySnackBar.showError(
          title: "Failed to Upload Image",
          message: 'Please select an image to upload.',
        );
        return;
      }

      // Upload Image And Get Url
      final imageUrl = await userRepository.uploadImage(
        "Users/Images/Profile/",
        filePicker.image!,
      );

      // Update User Image Record
      Map<String, dynamic> data = {"profilePicture": imageUrl};
      await userRepository.updateSingleField(data);
      user.value.profilePicture = imageUrl;
      user.refresh();

      // Show Success Message
      MySnackBar.showSuccess(
        title: "Congratulations",
        message: "Profile picture has been updated successfully.",
      );

      // Clear All Images
      filePicker.clearAll();
    } catch (e) {
      // Show some Generic Error to the user'
      MySnackBar.showError(title: e.toString());
    } finally {
      updateProfilePictureLoading.value = false;
    }
  }
}
