import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:tb_company/data/models/driver_model.dart';
import 'package:tb_company/data/models/deliveryCompanyModel.dart';
import 'package:tb_company/utils/comman/my_textfeild.dart';

import '../../../../controllers/network_controller.dart';
import '../../../../data/models/address_model.dart';
import '../../../../data/models/vechicle_info_model.dart';
import '../../../../data/repositories/auth_repository.dart';
import '../../../../data/repositories/delivery_company_repository.dart';

import '../../../../data/repositories/store_repository.dart';
import '../../../../data/repositories/user_repository.dart';
import '../../../../utils/comman/app_snackbar.dart';
import '../../../../utils/comman/my_text.dart';
import '../../../../utils/constant/app_colors.dart';
import '../../../../utils/constant/app_images.dart';
import '../../../../utils/constant/enum.dart';
import '../../../../utils/popups/full_screen_loader.dart';
import '../../../../data/repositories/driver_repository.dart';
import 'driver_controller.dart';

class AddDriverController extends GetxController {
  static AddDriverController get instance => Get.find();
  final driverFormKey = GlobalKey<FormState>();
  DriverRepository driverRepository = Get.put(DriverRepository());

  final userRepository = Get.put(UserRepository());
  final storeRepository = Get.put(StoreRepository());
  final driverController = Get.put(DriverController());
  DeliveryCompanyRepository deliveryCompanyRepository =
      Get.put(DeliveryCompanyRepository());
  RxList<VehicleLocalModel> vehiclesList = <VehicleLocalModel>[].obs;
  // RxList<VehicleInfoModel?> vehicleList = <VehicleInfoModel?>[].obs;

  RxString selectedVehicle = 'Hero Bike'.obs;
  Rx<FilePickerResult?>? driverIdentityFile = Rx<FilePickerResult?>(null);
  final Rx<XFile> profileImages = XFile('').obs;
  // Controllers
  TextEditingController nameController = TextEditingController();
  TextEditingController userNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController streetAddressController = TextEditingController();
  TextEditingController stateController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController zipCodeController = TextEditingController();
  RxBool isLoading = false.obs;

  // Nodes
  FocusNode nameNode = FocusNode();
  FocusNode phoneNode = FocusNode();
  FocusNode emailNode = FocusNode();
  FocusNode streetAddressNode = FocusNode();
  FocusNode stateNode = FocusNode();
  FocusNode cityNode = FocusNode();
  FocusNode zipNode = FocusNode();

  Future<void> uploadDocument() async {
    isLoading.value = true;
    driverIdentityFile?.value = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowCompression: true,
      allowedExtensions: ['jpg', 'jpeg', 'png', 'pdf', 'doc', 'docx'],
    );
    if (driverIdentityFile?.value != null) {
      Get.snackbar(
        backgroundColor: Colors.white.withOpacity(0.8),
        "File Selected",
        driverIdentityFile?.value?.files.first.name ?? '',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
    isLoading.value = false;
  }

  onInit() {
    super.onInit();
    // Initialize vehicle list with one empty vehicle
    vehiclesList.add(VehicleLocalModel());
  }

  // void ensureVehicleListLength(int index) {
  //   while (vehiclesList.length <= index) {
  //     vehiclesList.add(VehicleLocalModel());
  //   }
  // }
  void updateVehicleList(int index, VehicleLocalModel vehicle) {
    vehiclesList[index] = vehicle; // Update the vehicle at the specified index
    update(); // Notify the UI about the change
  }

  void addNewVehicle() {
    vehiclesList.add(VehicleLocalModel());
  }

  // Remove a specific vehicle
  void removeVehicle(int index) {
    vehiclesList.removeAt(index);
  }

  Future<void> pickImageFromOption() async {
    isLoading.value = true;
    final imageSource = await Get.bottomSheet(
      SafeArea(
        child: Container(
          height: 140,
          width: double.infinity,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shadowColor: Colors.transparent,
                  backgroundColor: Colors.transparent,
                ),
                onPressed: () async {
                  Get.back();
                  final pickedFile =
                      await ImagePicker().pickImage(source: ImageSource.camera);
                  if (pickedFile != null) {
                    profileImages.value = pickedFile;
                  }
                },
                child: const MyTextPoppines(
                  text: "Camera",
                  color: AppColor.redColor,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Divider(
                color: AppColor.greyColor,
                indent: 20,
                endIndent: 20,
                height: 1,
                thickness: 0.5,
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shadowColor: Colors.transparent,
                  backgroundColor: Colors.transparent,
                  padding: const EdgeInsets.only(bottom: 10),
                ),
                onPressed: () async {
                  Get.back();
                  final pickedFile = await ImagePicker()
                      .pickImage(source: ImageSource.gallery);
                  if (pickedFile != null) {
                    profileImages.value = pickedFile;
                  }
                },
                child: const MyTextPoppines(
                  text: "Gallery",
                  color: AppColor.redColor,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
    isLoading.value = false;
  }

  Future<void> pickDate(
      BuildContext context, TextEditingController controller) async {
    // Show DatePicker
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2040),
    );

    // If a date is picked, format it and set it in the controller
    if (pickedDate != null) {
      controller.text = DateFormat('dd-MM-yyyy').format(pickedDate);
    }
  }

  Future<void> createDriverProfile(BuildContext context) async {
    try {
      print("Creating driver profile...${selectedVehicle.value}");
      // Start loading indicator
      FullScreenLoader.openLoadingDialog(
        "We are processing your information...",
        AppImages.loadingAnimation,
      );

      // Check internet connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        MySnackBar.showError(
          title: "No Internet Connection",
          message: "Connect to a network for making this request",
        );
        FullScreenLoader.stopLoading();
        return;
      }

      // Form validation
      if (!driverFormKey.currentState!.validate()) {
        FullScreenLoader.stopLoading();
        return;
      }

      // Image validation (corrected null check)
      if (driverIdentityFile?.value == null) {
        MySnackBar.showWarning(
          title: "Document Missing",
          message: "Please upload driver document.",
        );
        FullScreenLoader.stopLoading();
        return;
      }
      if (vehiclesList.isEmpty) {
        MySnackBar.showWarning(
          title: "Vehicle Missing",
          message: "Please add driver's vehicle.",
        );
        FullScreenLoader.stopLoading();
        return;
      }
      final isDriverExits =
          await storeRepository.isStoreEmail(emailController.text);

      if (isDriverExits) {
        FullScreenLoader.stopLoading();
        MySnackBar.showSuccess(
          title: 'Driver already exists',
          message: 'Create new account with a different email address.',
        );

        return;
      }

      // 1. Check if user exists in deliveryCompany collection
      final deliveryUser = await deliveryCompanyRepository
          .isDriverCompanyExits(emailController.text);
      print('this deliver company $deliveryUser');

      if (deliveryUser) {
        FullScreenLoader.stopLoading();
        MySnackBar.showSuccess(
          title: 'User already exists',
          message: 'Create new account with a different email address.',
        );

        return;
      }

      // 2. If not found in deliveryCompany, check store collection
      final storeUser =
          await storeRepository.isStoreEmail(emailController.text);
      print('this deliver store $storeUser');

      if (storeUser) {
        FullScreenLoader.stopLoading();
        MySnackBar.showSuccess(
          title: 'User already exists',
          message: 'Create new account with a different email address.',
        );

        return;
      }

      // 3. Check user collection
      final normalUser = await userRepository.isUserEmail(emailController.text);
      print("Normal User: $normalUser");
      if (normalUser) {
        FullScreenLoader.stopLoading();
        MySnackBar.showSuccess(
          title: 'User already exists',
          message: 'Create new account with a different email address.',
        );
        return;
      }

      // Upload profile and identity images
      final docRef = FirebaseFirestore.instance.collection('Drivers').doc();
      String profileUrl = '';
      if (profileImages.value.path.isNotEmpty) {
        profileUrl = await deliveryCompanyRepository.uploadImage(
          "Driver/Images/ProfileImage/",
          profileImages.value,
        );
      }

      String identityUrl = await deliveryCompanyRepository.uploadImage(
        "Driver/Identity/Documents/",
        driverIdentityFile!.value!.files.first.xFile,
      );
      List<VehicleInfoModel> vehicleList = vehiclesList
          .map((vehicle) => VehicleInfoModel(
                vehicleName: vehicle.vehicleNameController.text.trim(),
                vehicleInsuranceNumber:
                    vehicle.vehicleInsuranceNumberController.text.trim(),
                insuranceExpiryDate: vehicle.insuranceExpiryDate.text.trim(),
                vehicleType: vehicle.selectedVehicleType.value,
                licenseNumber:
                    vehicle.vehicleLicenseNumberController.text.trim(),
                licenseExpiryDate: vehicle.licenseExpiryDate.text.trim(),
                registrationNumber:
                    vehicle.vehicleRegistrationNumberController.text.trim(),
                registrationExpiryDate:
                    vehicle.registrationExpiryDate.text.trim(),
                vehicleNumberPlate: vehicle.vehicleNumberController.text.trim(),
              ))
          .toList();

      // Build driver model
      final driverModel = DriverModel(
        driverId: docRef.id,
        name: nameController.text.trim(),
        userName: userNameController.text.trim(),
        phoneNumber: phoneController.text.trim(),
        email: emailController.text.trim(),
        address: AddressModel(
          streetAddress: streetAddressController.text.trim(),
          zipCode: zipCodeController.text.trim(),
          city: cityController.text.trim(),
          state: stateController.text.trim(),
        ),
        role: Role.driver,
        status: true,
        updatedAt: DateTime.now(),
        createdAt: DateTime.now(),
        assignedOrders: false,
        averageRating: 0,
        document: identityUrl,
        latitude: 0,
        longitude: 0,
        companyId: FirebaseAuth.instance.currentUser!.uid,
        vehicleInfoModel: vehicleList,
        deliveryHistory: [],
        profilePicture: profileUrl,
      );

      // Save driver record
      await driverRepository.saveDriverRecord(driverModel);
      driverController.refreshDrivers();

      MySnackBar.showSuccess(
        title: "Driver Profile",
        message: "Profile created Successfully",
      );

      // Close loader and navigate back
      FullScreenLoader.stopLoading();
      Navigator.pop(context);

      // Clear controllers
      nameController.clear();
      userNameController.clear();
      phoneController.clear();
      emailController.clear();
      streetAddressController.clear();
      stateController.clear();
      cityController.clear();
      zipCodeController.clear();
      driverIdentityFile?.value = null;
    } catch (e, stackTrace) {
      FullScreenLoader.stopLoading();
      Get.snackbar(
        "Error",
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
      );
      print("Error in createDriverProfile: $e\n$stackTrace");
    }
  }
}

class VehicleLocalModel {
  final TextEditingController vehicleNameController = TextEditingController();
  final TextEditingController vehicleNumberController = TextEditingController();

  final TextEditingController vehicleLicenseNumberController =
      TextEditingController();
  final TextEditingController vehicleRegistrationNumberController =
      TextEditingController();
  final TextEditingController vehicleInsuranceNumberController =
      TextEditingController();
  final TextEditingController licenseExpiryDate = TextEditingController();
  final TextEditingController registrationExpiryDate = TextEditingController();
  final TextEditingController insuranceExpiryDate = TextEditingController();
  var selectedVehicleType = 'Bicycle'.obs;

  VehicleLocalModel();
}
