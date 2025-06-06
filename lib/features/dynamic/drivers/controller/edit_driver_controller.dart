import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:tb_company/features/dynamic/drivers/controller/driver_controller.dart';
import 'package:tb_company/features/dynamic/drivers/driver_repository/driver_repository.dart';

import '../../../../controllers/file_picker_controller.dart';
import '../../../../controllers/network_controller.dart';
import '../../../../data/models/address_model.dart';
import '../../../../data/models/driver_model.dart';
import '../../../../data/models/vechicle_info_model.dart';
import '../../../../data/repositories/auth_repository.dart';

import '../../../../utils/comman/app_snackbar.dart';
import '../../../../utils/constant/app_images.dart';
import '../../../../utils/popups/full_screen_loader.dart';
import '../screens/drivers_screen.dart';
import '../widgets/select_section.dart';
import 'add_driver_controller.dart';
import 'all_driver_controller.dart';

class EditDriverController extends GetxController {
  static EditDriverController get instance => Get.find();

  final driverRepository = DriverRepository.instance;
  final addDriverController = Get.put(AddDriverController());
  final allDriverController = Get.put(AllDriverController());
  final driverController = Get.put(DriverController());
  final authRepository = AuthRepository.instance;
  final args = Get.arguments;
  RxBool isLoading = false.obs;
  RxList<VehicleInfoModel?> vehicleList = <VehicleInfoModel?>[].obs;
  RxList<VehicleLocalModel?> vehicleLocalList = <VehicleLocalModel?>[].obs;

  // This will hold the vehicles

  Rx updateProfilePictureLoading = false.obs;
  Rx updateDocumentLoading = false.obs;
  Rx<DriverModel> driver = DriverModel.empty().obs;

  // Key to validate form
  final driverFormKey = GlobalKey<FormState>();
  final filePicker = Get.put(FilePickerController());
  // Controllers
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController streetAddressController = TextEditingController();
  TextEditingController stateController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController zipCodeController = TextEditingController();

  // Nodes
  FocusNode nameNode = FocusNode();
  FocusNode phoneNode = FocusNode();
  FocusNode emailNode = FocusNode();
  FocusNode streetAddressNode = FocusNode();
  FocusNode stateNode = FocusNode();
  FocusNode cityNode = FocusNode();
  FocusNode zipNode = FocusNode();

  final _driverRepository = DriverRepository.instance;

  @override
  Future<void> onInit() async {
    super.onInit();

    if (args != null && args is DriverModel) {
      driver.value = args as DriverModel;

      // Initialize the text controllers with the driver data
      nameController.text = driver.value.name ?? '';
      emailController.text = driver.value.email ?? '';
      phoneController.text = driver.value.phoneNumber ?? '';
      streetAddressController.text = driver.value.address?.streetAddress ?? '';
      stateController.text = driver.value.address?.state ?? '';
      cityController.text = driver.value.address!.city;
      zipCodeController.text = driver.value.address!.zipCode;

      // Initialize vehicles from driver data
      vehicleLocalList.value = await Future.wait(
        driver.value.vehicleInfoModel!.map((vehicle) async {
          final vehicleLocal = VehicleLocalModel();
          vehicleLocal.vehicleNameController.text = vehicle.vehicleName ?? '';
          vehicleLocal.vehicleNumberController.text =
              vehicle.vehicleNumberPlate ?? '';
          vehicleLocal.selectedVehicleType.value = vehicle.vehicleType ?? '';
          vehicleLocal.vehicleLicenseNumberController.text =
              vehicle.licenseNumber ?? '';
          vehicleLocal.licenseExpiryDate.text = vehicle.licenseExpiryDate ?? '';
          vehicleLocal.registrationExpiryDate.text =
              vehicle.registrationExpiryDate ?? '';
          vehicleLocal.insuranceExpiryDate.text =
              vehicle.insuranceExpiryDate ?? '';
          vehicleLocal.vehicleInsuranceNumberController.text =
              vehicle.vehicleInsuranceNumber ?? '';
          vehicleLocal.vehicleRegistrationNumberController.text =
              vehicle.registrationNumber ?? '';
          return vehicleLocal;
        }).toList(),
      );
      print('vehicleLocalList: ${vehicleLocalList.value}');
    }
  }

  // Method to update vehicle list
  void updateVehicleList(int index, VehicleLocalModel vehicle) {
    vehicleLocalList[index] = vehicle; // Update vehicle at the given index
    update(); // Update the UI
  }

  void addVehicle() {
    vehicleLocalList.add(VehicleLocalModel()); // Add a new empty vehicle
    update(); // Update the UI
  }

  // Method to remove a vehicle from the list
  void removeVehicle(int index) {
    vehicleLocalList.removeAt(index); // Remove vehicle at the given index
    update(); // Update the UI
  }

  Future<void> uploadProfileImage() async {
    try {
      // Start Loading
      updateProfilePictureLoading.value = true;
      // Check Internet connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        // Stop Loading
        updateProfilePictureLoading.value = false;
        MySnackBar.showError(
          title: "No Internet Connection",
          message: "Connect to a network for making this request",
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
      final imageUrl = await driverRepository.uploadImage(
        "Driver/Images/ProfileImage/",
        filePicker.image!,
      );

      // Update User Image Record
      Map<String, dynamic> data = {"profilePicture": imageUrl};
      await driverRepository.updateSingleField(driver.value.id, data);
      driver.value.profilePicture = imageUrl;
      DriverProfileCard driverProfileCard = DriverProfileCard(
        driver: driver,
      );
      driver.refresh();
      driverProfileCard.driver.value.profilePicture = imageUrl;
      driverProfileCard.driver.refresh();
      driverController.refreshDrivers();

      // Show Success Message
      MySnackBar.showSuccess(
        title: "Congratulations",
        message: "Profile picture has been updated successfully.",
      );
      updateProfilePictureLoading.value = false;

      // Clear All Images
      filePicker.clearAll();
    } catch (e) {
      // Show some Generic Error to the user'
      MySnackBar.showError(title: e.toString());
    } finally {
      updateProfilePictureLoading.value = false;
    }
  }

  void changeDocumentImage() async {
    try {
      updateDocumentLoading.value = true;

      // Check internet connectivity (implement your own NetworkManager)
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        MySnackBar.showError(
          title: "No Internet Connection",
          message: "Connect to a network for making this request",
        );
        updateDocumentLoading.value = false;
        return;
      }

      // Pick Image (implement your own file picker)
      await filePicker.pickSingleImage();

      if (filePicker.image == null) {
        updateDocumentLoading.value = false;
        MySnackBar.showError(
          title: "No Images Selected",
          message: 'Please select an image to upload.',
        );
        return;
      }

      final currentDocumentUrl = driver.value.document ?? "";
      if (currentDocumentUrl.isNotEmpty) {
        try {
          await driverRepository.deleteImage(currentDocumentUrl);
        } catch (e) {
          print("Warning: failed to delete old thumbnail image: $e");
          // Optionally continue anyway
        }
      }

      // Delete old thumbnail if exists
      if (currentDocumentUrl.isNotEmpty) {
        await driverRepository.deleteImage(currentDocumentUrl);
      }

      // Upload new thumbnail
      final newThumbnailUrl = await driverRepository.uploadImage(
        "Driver/Identity/Documents/",
        filePicker.image!,
      );

      // Prepare update data
      Map<String, dynamic> data = {"thumbnailImg": newThumbnailUrl};

      // Update Firestore product document
      await driverRepository.updateSingleField(
        driver.value.id,
        data,
      );

      // Update product model locally
      driver.value.document = newThumbnailUrl;

      updateDocumentLoading.value = false;

      // Clear the picked image
      filePicker.clearAll();

      // Show success
      MySnackBar.showSuccess(
        title: "Thumbnail Updated",
        message: "Thumbnail image has been updated successfully",
      );
    } catch (e, stackTrace) {
      updateDocumentLoading.value = false;
      print('Error changing thumbnail image: $e');
      print(stackTrace);
      MySnackBar.showWarning(
        title: "Oh snap!",
        message:
            "Something went wrong while updating thumbnail image. Please try again later.",
      );
    }
  }

  Future<void> updateDriverProfile() async {
    try {
      // Start Loading
      FullScreenLoader.openLoadingDialog(
        "Processing...",
        AppImages.loadingAnimation,
      );

      // Check Internet connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        MySnackBar.showError(
          title: "No Internet Connection",
          message: "Connect to a network for making this request",
        );
        FullScreenLoader.stopLoading(); // Remove Loader
        return;
      }

      // Form Validation
      if (!driverFormKey.currentState!.validate()) {
        FullScreenLoader.stopLoading(); // Remove Loader
        return;
      }

      // Check if any change was there only if we will update the product else return

      bool hasChanges = false;
      if (driver.value.name != nameController.text ||
          driver.value.email != emailController.text ||
          driver.value.phoneNumber != phoneController.text ||
          driver.value.address?.streetAddress != streetAddressController.text ||
          driver.value.address?.state != stateController.text ||
          driver.value.address?.city != cityController.text ||
          driver.value.address?.zipCode != zipCodeController.text) {
        hasChanges = true;
      }

      // Check if vehicle information has changed
      bool vehicleInfoChanged = false;
      if (driver.value.vehicleInfoModel!.length != vehicleLocalList.length) {
        vehicleInfoChanged = true; // Vehicle list length mismatch
      } else {
        for (int i = 0; i < driver.value.vehicleInfoModel!.length; i++) {
          var oldVehicle = driver.value.vehicleInfoModel![i];
          var newVehicle = vehicleLocalList[i];

          // Compare relevant fields for each vehicle
          if (oldVehicle.vehicleName != newVehicle?.vehicleNameController.text ||
              oldVehicle.vehicleNumberPlate != newVehicle?.vehicleNumberController.text ||
              oldVehicle.vehicleType != newVehicle?.selectedVehicleType.value ||
              oldVehicle.licenseNumber != newVehicle?.vehicleLicenseNumberController.text ||
              oldVehicle.licenseExpiryDate != newVehicle?.licenseExpiryDate.text ||
              oldVehicle.registrationExpiryDate != newVehicle?.registrationExpiryDate.text ||
              oldVehicle.insuranceExpiryDate != newVehicle?.insuranceExpiryDate.text ||
              oldVehicle.vehicleInsuranceNumber != newVehicle?.vehicleInsuranceNumberController.text ||
              oldVehicle.registrationNumber != newVehicle?.vehicleRegistrationNumberController.text) {
            vehicleInfoChanged = true; // Vehicle information has changed
            break;
          }
        }
      }

      // If no changes in vehicle info or driver info, show warning
      if (!hasChanges && !vehicleInfoChanged) {
        FullScreenLoader.stopLoading(); // Remove Loader
        MySnackBar.showWarning(
          title: "No Changes",
          message: "No changes were made to update the driver.",
        );
        return;
      }

      final driverModel = DriverModel(
        id: driver.value.id,
        name: nameController.text.trim(),
        phoneNumber: phoneController.text.trim(),
        email: emailController.text.trim(),
        address: AddressModel(
          streetAddress: streetAddressController.text.trim(),
          zipCode: zipCodeController.text.trim(),
          city: cityController.text.trim(),
          state: stateController.text.trim(),
        ),
        status: true,
        updatedAt: DateTime.now(),
        createdAt: driver.value.createdAt,
        assignedOrders: driver.value.assignedOrders,
        averageRating: 0,
        document: driver.value.document,
        latitude: 0,
        longitude: 0,
        companyId: FirebaseAuth.instance.currentUser!.uid,
        vehicleInfoModel: vehicleLocalList.map((vehicle) {
          return VehicleInfoModel(
            vehicleType: vehicle?.selectedVehicleType.value,
            vehicleName: vehicle?.vehicleNameController.text.trim(),
            vehicleNumberPlate: vehicle?.vehicleNumberController.text.trim(),
            registrationNumber:
                vehicle?.vehicleRegistrationNumberController.text.trim(),
            vehicleInsuranceNumber:
                vehicle?.vehicleInsuranceNumberController.text.trim(),
            licenseExpiryDate: vehicle?.licenseExpiryDate.text.trim(),
            registrationExpiryDate: vehicle?.registrationExpiryDate.text.trim(),
            insuranceExpiryDate: vehicle?.insuranceExpiryDate.text.trim(),
            licenseNumber: vehicle?.vehicleLicenseNumberController.text.trim(),
          );
        }).toList(),
        deliveryHistory: [],
        profilePicture: driver.value.profilePicture,
      );

      // Create Product Model

      // Save Product to Firebase Firestore
      await driverRepository.updateDriverDetails(driverModel);

      // Clear All Controllers
      clearAll();

      // Fetch Products Again
      await driverRepository.fetchDrivers();

      FullScreenLoader.stopLoading(); // Remove Loader
      allDriverController.refreshDrivers();
      driverController.refreshDrivers();
      // Show Success Message
      MySnackBar.showSuccess(
        title: "Product Updated",
        message: "Product has been updated successfully.",
      );

      // Redirect to Back Screen
      Navigator.of(Get.context!).pop();
    } catch (e, stackTrace) {
      print('Error updating product: $e and stack trace: $stackTrace');
      FullScreenLoader.stopLoading(); // Remove Loader
      MySnackBar.showWarning(
        title: "Oh snap!",
        message:
            "Something went wrong while updating product. Please try again later.",
      );
    }
  }

  void clearAll() {
    nameController.clear();
    emailController.clear();
    phoneController.clear();
    streetAddressController.clear();
    stateController.clear();
    cityController.clear();
    zipCodeController.clear();
    driver.value = DriverModel.empty();
    filePicker.clearAll();
  }
}
