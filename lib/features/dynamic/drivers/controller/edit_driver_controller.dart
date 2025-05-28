import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../../../../controllers/file_picker_controller.dart';
import '../../../../controllers/network_controller.dart';
import '../../../../data/models/driver_model.dart';
import '../../../../data/repositories/driver_repository.dart';
import '../../../../utils/comman/app_snackbar.dart';
import '../widgets/select_vehicle_dropdown.dart';

class EditDriverController extends GetxController {
  static EditDriverController get instance => Get.find();
  final vehicleSelectionDropdown = VehicleSelectionDropdown();
  final deliveryCompanyRepository = DriverRepository.instance;
  final args = Get.arguments;
  RxBool isLoading = false.obs;
  Rx updateProfilePictureLoading = false.obs;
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
  void onInit() {
    super.onInit();

    // Check if argument exists and assign it to driver Rx variable
    if (args != null && args is DriverModel) {
      driver.value = args as DriverModel;

      // Initialize the text controllers with the driver data
      nameController.text = driver.value.name??'';
      emailController.text = driver.value.email??'';
      phoneController.text = driver.value.phoneNumber??'';
      streetAddressController.text = driver.value.address?.streetAddress??'';
      stateController.text = driver.value.address?.state??'';
      cityController.text = driver.value.address!.city;
      zipCodeController.text = driver.value.address!.zipCode;
      vehicleSelectionDropdown.selectedVehicle.value = driver.value.vehicleInfoModel!.model;



    }

    print("Edit Driver Controller Initialized with args: $args");
  }


  // Function to update driver details
  Future<void> updateDriverDetails(DriverModel driver) async {
    try {
      await _driverRepository.saveDriverRecord(driver);
    } catch (e) {
      throw e; // Propagate the error
    }
  }

  // Function to fetch driver details by ID
  Future<DriverModel> fetchDriverDetailsById(String id) async {
    try {
      return await _driverRepository.fetchDriverDetailsId(id);
    } catch (e) {
      throw e; // Propagate the error
    }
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
      // final imageUrl = await deliveryCompanyRepository.uploadImage(
      //   "Stores/Images/Profile/",
      //   filePicker.image!,
      // );
      //
      // // Update User Image Record
      // Map<String, dynamic> data = {"profilePicture": imageUrl};
      // await storeRepository.updateSingleField(data);
      // store.value.profilePicture = imageUrl;
      // store.refresh();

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