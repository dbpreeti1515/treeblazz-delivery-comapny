import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:tb_company/features/dynamic/drivers/widgets/select_vehicle_dropdown.dart';
import 'package:tb_company/features/dynamic/drivers/widgets/upload_vehicle_identity.dart';
import 'package:tb_company/utils/comman/app_snackbar.dart';
import 'package:tb_company/utils/comman/my_appbar.dart';
import 'package:tb_company/utils/comman/my_textfeild.dart';
import 'package:tb_company/utils/constant/app_images.dart';

import '../../../../utils/comman/my_button.dart';
import '../../../../utils/utils.dart';
import '../../../../utils/validators/validators.dart';

class AddDriverScreen extends StatelessWidget {
  static const String routeName = '/addDriver';
  const AddDriverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    // Key to validate form
    final driverFormKey = GlobalKey<FormState>();
    // Controllers
    TextEditingController nameController = TextEditingController();
    TextEditingController userNameController = TextEditingController();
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
    FocusNode streetAdressNode = FocusNode();
    FocusNode stateNode = FocusNode();
    FocusNode cityNode = FocusNode();
    FocusNode zipNode = FocusNode();

    return Scaffold(
      appBar: const MyAppBar(text: "Add Driver"),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: width * 0.045),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.24),
                child: Stack(
                  children: [
                    CircleAvatar(
                      radius: width * 0.18,
                      backgroundImage: const AssetImage(AppImages.man),
                    ),
                    Positioned(
                      right: 0,
                      bottom: 10,
                      child: CircleAvatar(
                        radius: width * 0.04,
                        backgroundColor:
                            const Color.fromARGB(255, 206, 206, 206),
                        child: Icon(
                          Icons.edit,
                          size: width * 0.05,
                        ),
                      ),
                    )
                  ],
                ),
              ),
              // Textfields
              Form(
                key: driverFormKey,
                autovalidateMode: AutovalidateMode.always,
                child: Column(
                  children: [
                    MyTextFeild(
                      controller: nameController,
                      headingText: "Full Name",
                      focusNode: nameNode,
                      prefixIcon: Iconsax.user_copy,
                      validator: Validator().nullValidator,
                      onSubmit: (p0) {
                        Utils.fieldFocusChange(context, nameNode, phoneNode);
                      },
                    ),
                    MyTextFeild(
                      controller: phoneController,
                      headingText: "Phone Number",
                      focusNode: phoneNode,
                      prefixIcon: Iconsax.call_add_copy,
                      validator: Validator().validateContactNo,
                      onSubmit: (p0) {
                        Utils.fieldFocusChange(context, phoneNode, emailNode);
                      },
                    ),
                    MyTextFeild(
                      controller: emailController,
                      headingText: "Email Address",
                      focusNode: emailNode,
                      prefixIcon: Iconsax.direct_copy,
                      validator: Validator().validateEmail,
                      onSubmit: (p0) {
                        Utils.fieldFocusChange(
                            context, emailNode, streetAdressNode);
                      },
                    ),
                    MyTextFeild(
                      controller: streetAddressController,
                      headingText: "Street Address",
                      focusNode: streetAdressNode,
                      prefixIcon: Iconsax.location_copy,
                      validator: Validator().nullValidator,
                      onSubmit: (p0) {
                        Utils.fieldFocusChange(
                            context, streetAdressNode, cityNode);
                      },
                    ),
                    MyTextFeild(
                      controller: cityController,
                      headingText: "City",
                      focusNode: cityNode,
                      prefixIcon: Iconsax.map_1_copy,
                      validator: Validator().nullValidator,
                      onSubmit: (p0) {
                        Utils.fieldFocusChange(context, cityNode, stateNode);
                      },
                    ),
                    MyTextFeild(
                      controller: stateController,
                      headingText: "State",
                      focusNode: stateNode,
                      prefixIcon: Iconsax.map_copy,
                      validator: Validator().nullValidator,
                      onSubmit: (p0) {
                        Utils.fieldFocusChange(context, stateNode, zipNode);
                      },
                    ),
                    MyTextFeild(
                      controller: zipCodeController,
                      headingText: "Zip Code",
                      prefixIcon: Iconsax.computing_copy,
                      focusNode: zipNode,
                      validator: Validator().nullValidator,
                    ),
                  ],
                ),
              ),
              // Dropdown
              const VehicleSelectionDropdown(),
              // Upload identity
              const VehicleUploadIdentity(),
              SizedBox(height: height * 0.02),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.062,
          vertical: height * 0.02,
        ),
        child: SizedBox(
          height: height * 0.075,
          child: CustomButton(
            text: "Save",
            onTap: () {
              MySnackBar.showSuccess(
                title: "Driver Added",
                message: "driver is added succesfully",
              );
              Navigator.of(context).pop();
            },
          ),
        ),
      ),
    );
  }
}
