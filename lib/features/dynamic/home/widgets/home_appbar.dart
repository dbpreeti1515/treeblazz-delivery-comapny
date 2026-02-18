import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import 'package:tb_company/features/static/navigation%20menu/controller/navigation_menu_controller.dart';
import 'package:tb_company/utils/comman/my_text.dart';
import 'package:tb_company/utils/constant/app_colors.dart';
import 'package:tb_company/utils/constant/app_images.dart';
import 'package:tb_company/utils/loaders/text_loading.dart';
import '../../../../controllers/user_controller.dart';

class HomeAppBar extends StatelessWidget {
  const HomeAppBar({super.key});
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final userController = Get.put(UserController());

    return Obx(() {
      return Padding(
        padding: EdgeInsets.only(left: width * 0.03),
        child: Row(
          children: [
            GestureDetector(
              onTap: () {
                NavigationMenuController.instance.onItemTapped(3);
              },
              child: Container(
                width: width * 0.12,
                height: width * 0.12,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                ),
                clipBehavior: Clip.antiAlias,
                child: userController.userLoading.value
                    ? Shimmer.fromColors(
                        baseColor: Colors.grey.shade300,
                        highlightColor: Colors.grey.shade100,
                        child: Container(
                            decoration: const BoxDecoration(
                                color: AppColor.white, shape: BoxShape.circle)),
                      )
                    : userController.user.value.profilePicture != ''
                        ? Image.network(
                            userController.user.value.profilePicture,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Padding(
                                padding: EdgeInsets.all(width * 0.01),
                                child: Image.asset(
                                  AppImages.user,
                                ),
                              );
                            },
                            loadingBuilder: (context, child, loadingProgress) {
                              if (loadingProgress == null) {
                                return child;
                              }

                              return Center(
                                child: Container(
                                  width: width * 0.12,
                                  height: width * 0.12,
                                  padding: EdgeInsets.all(width * 0.03),
                                  decoration: BoxDecoration(
                                      color: AppColor.white,
                                      border: Border.all(
                                        width: 1,
                                        color: AppColor.black,
                                      ),
                                      borderRadius: BorderRadius.circular(100)),
                                  child: CircularProgressIndicator(
                                    strokeWidth: 1.5,
                                    value: loadingProgress.expectedTotalBytes !=
                                            null
                                        ? loadingProgress
                                                .cumulativeBytesLoaded /
                                            loadingProgress.expectedTotalBytes!
                                        : null,
                                  ),
                                ),
                              );
                            },
                          )
                        : Image.asset(
                            AppImages.user,
                          ),
              ),
            ),
            SizedBox(width: width * 0.03),
            userController.userLoading.value
                ? LoadingDots(
                    text: 'Loading',
                  )
                : MyTextSansPro(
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
