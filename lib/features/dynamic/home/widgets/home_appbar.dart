import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:shimmer/shimmer.dart';
import 'package:tb_company/features/static/navigation%20menu/controller/navigation_menu_controller.dart';
import 'package:tb_company/utils/comman/my_text.dart';
import 'package:tb_company/utils/constant/app_images.dart';

import '../../../../controllers/user_controller.dart';

class HomeAppBar extends StatelessWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final userController = Get.put(UserController());

    return Obx((){
      return  userController.userLoading.value?

          Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            child: Container(
              height: height * 0.07,
              width: width * 0.15,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Colors.grey,
              ),
            ),
          )
          :
      Padding(
        padding: EdgeInsets.only(top: height * 0.04, left: width * 0.03),
        child: Row(
          children: [
            GestureDetector(
              onTap: () {
                NavigationMenuController.instance.onItemTapped(3);
              },
              child: CircleAvatar(
                radius: width * 0.065,
                backgroundImage: userController.user.value.userName!=''?
                NetworkImage(userController.user.value.profilePicture):
                AssetImage(
                  AppImages.user,
                ) as ImageProvider<Object>?,
                child: userController.userLoading.value?
                Shimmer.fromColors(
                  baseColor: Colors.grey[300]!,
                  highlightColor: Colors.grey[100]!,
                  child: CircleAvatar(
                    radius: width * 0.065,
                  ),
                ):
                Container(),
              ),
            ),
            SizedBox(width: width * 0.03),
            MyTextSansPro(
              text: "${userController.user.value.userName} ",
              fontSize: width * 0.05,
              fontWeight: FontWeight.w600,
              height: 3,
            ),
          ],
        ),
      );
    });
  }
}
