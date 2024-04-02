import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:tb_company/features/dynamic/drivers/screens/add_driver_screen.dart';
import 'package:tb_company/features/dynamic/drivers/screens/edit_driver_screen.dart';
import 'package:tb_company/utils/comman/my_appbar.dart';
import 'package:tb_company/utils/comman/my_text.dart';
import 'package:tb_company/utils/constant/app_colors.dart';
import 'package:tb_company/utils/constant/app_images.dart';

class DriversScreen extends StatelessWidget {
  const DriversScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      appBar: const MyAppBarWithoutButton(text: "Drivers"),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.045,
          vertical: height * 0.01,
        ),
        child: Column(
          children: [
            // -- Add new driver Button
            GestureDetector(
              onTap: () => Get.to(() => const AddDriverScreen()),
              child: Container(
                padding: EdgeInsets.symmetric(vertical: height * 0.016),
                margin: EdgeInsets.symmetric(horizontal: width * 0.1),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: AppColor.redColor,
                  ),
                  borderRadius: BorderRadius.circular(width * 0.01),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    MyTextPoppines(
                      text: "Add New Driver",
                      color: AppColor.redColor,
                      fontSize: width * 0.045,
                      fontWeight: FontWeight.w500,
                    ),
                    SizedBox(width: width * 0.04),
                    Icon(
                      Iconsax.user_add_copy,
                      color: AppColor.redColor,
                      size: width * 0.05,
                    )
                  ],
                ),
              ),
            )
            // -- List of Drivers
            ,
            SizedBox(height: height * 0.04),
            Expanded(
              child: ListView.builder(
                itemCount: 10,
                itemBuilder: (context, index) {
                  return const DriverProfileCard();
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}

class DriverProfileCard extends StatelessWidget {
  const DriverProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Container(
      margin: EdgeInsets.symmetric(vertical: height * 0.01),
      decoration: BoxDecoration(
        color: AppColor.containerGreyBg,
        borderRadius: BorderRadius.circular(width * 0.02),
      ),
      child: GestureDetector(
        onTap: () => Get.to(
          () => const EditDriverScreen(
            name: "Jhon Doe",
            email: "jhondoe@gmail.com",
            phone: "+91 78965-34678",
            streetAddress: "New Palace",
            state: "Madhya",
            city: "Indore",
            zipCode: "452006",
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Driver Image
            Row(
              children: [
                Container(
                  width: width * 0.28,
                  height: height * 0.15,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(width * 0.02),
                      bottomLeft: Radius.circular(width * 0.02),
                    ),
                    image: const DecorationImage(
                      image: AssetImage(AppImages.driver),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                SizedBox(width: width * 0.05),
                // Drive Name and Phone no
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MyTextPoppines(
                      text: "Jhon Doe",
                      fontSize: width * 0.042,
                      fontWeight: FontWeight.w600,
                    ),
                    SizedBox(height: height * 0.01),
                    MyTextPoppines(
                      text: "+91 78965-98765",
                      fontSize: width * 0.040,
                      fontWeight: FontWeight.w500,
                      color: AppColor.redColor,
                    ),
                  ],
                ),
              ],
            ),
            // Button to See profile
            Icon(
              Icons.keyboard_arrow_right_outlined,
              size: width * 0.08,
            )
          ],
        ),
      ),
    );
  }
}
