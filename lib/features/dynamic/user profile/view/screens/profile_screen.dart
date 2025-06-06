import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:tb_company/data/repositories/auth_repository.dart';
import 'package:tb_company/utils/constant/appList.dart';
import 'package:tb_company/utils/constant/app_colors.dart';
import 'package:tb_company/utils/constant/app_images.dart';
import 'package:tb_company/utils/comman/my_appbar.dart';
import 'package:tb_company/utils/extensions/extensions.dart';

import '../../../../../controllers/user_controller.dart';
import '../../../../../utils/comman/my_text.dart';
import '../../controller/edit_profile_controller.dart';
import '../widgets/profile_card_widget.dart';

class ProfileScreen extends StatelessWidget {
  static const String routeName = '/profile';
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final userController = UserController.instance;
    final editProfileController = Get.put(EditProfileController());

    return Scaffold(
      appBar: const MyAppBarWithoutButton(text: "Profile"),
      body: Obx(() {
        return Padding(
          padding: EdgeInsets.symmetric(
            vertical: height * 0.01,
            horizontal: width * 0.045,
          ),
          child: Column(
            children: [
              // Profile details
              Container(
                width: width,
                height: height * 0.13,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: const Color(0xFFEFEFEF),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Padding(
                          padding:
                              EdgeInsets.symmetric(horizontal: width * 0.03),
                          child: CircleAvatar(
                            radius: width * 0.08,
                            backgroundImage: userController
                                        .user.value.profilePicture !=
                                    ''
                                ? NetworkImage(
                                    userController.user.value.profilePicture)
                                : AssetImage(AppImages.man)
                                    as ImageProvider<Object>?,
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: height * 0.035),
                            MyTextSansPro(
                              text: "${userController.user.value.userName}",
                              fontSize: width * 0.048,
                              fontWeight: FontWeight.w600,
                            ),
                            SizedBox(height: height * 0.004),
                            MyTextSansPro(
                              text: "${userController.user.value.email}",
                              fontSize: width * 0.035,
                              fontWeight: FontWeight.w500,
                              color: const Color.fromARGB(255, 134, 133, 133),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Padding(
                      padding: EdgeInsets.only(right: width * 0.03),
                      child: InkWell(
                        onTap: () {
                          editProfileController.loadData();
                          context.pushNamedRoute('/editProfile');},
                        child: CircleAvatar(
                          radius: width * 0.055,
                          backgroundColor: Colors.white,
                          child: Icon(
                            Icons.edit,
                            size: width * 0.05,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: height * 0.03),
              Expanded(
                child: ListView.builder(
                  itemCount: AppList.profileOptionsList.length,
                  itemBuilder: (context, index) {
                    final list = AppList.profileOptionsList[index];
                    final isSignOut = index != 4;
                    return BuildProfileCard(
                      heading: list[0],
                      onTap: isSignOut
                          ? () => context.pushNamedRoute(list[1])
                          : () async {
                              showDialog(
                                context: context,
                                builder: (ctx) {
                                  return AlertDialog(
                                    title: MyTextSansPro(
                                      text: 'Sign Out?',
                                      fontSize: 18,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    content: MyTextSansPro(
                                      text:
                                          'Are you sure you want to sign out?',
                                      fontSize: 16,
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () =>
                                            Navigator.of(ctx).pop(),
                                        child: MyTextSansPro(
                                          text: 'Cancel',
                                          fontSize: 16,
                                        ),
                                      ),
                                      TextButton(
                                        onPressed: () async {
                                          Navigator.of(ctx).pop();
                                          await FirebaseAuth.instance.signOut();
                                          await GoogleSignIn().signOut();

                                          AuthRepository.instance.logout();
                                        },
                                        child: MyTextSansPro(
                                          text: 'Sign Out',
                                          fontSize: 16,
                                          color: AppColor.redColor,
                                        ),
                                      ),
                                    ],
                                  );
                                },
                              );
                            },
                      headingColor:
                          isSignOut ? AppColor.black : AppColor.redColor,
                      isArrow: isSignOut ? true : false,
                    );
                  },
                ),
              )
            ],
          ),
        );
      }),
    );
  }
}
