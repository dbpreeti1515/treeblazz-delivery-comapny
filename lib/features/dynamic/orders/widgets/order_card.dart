import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:tb_company/data/models/order.dart';
import 'package:tb_company/features/dynamic/orders/screens/order_details_screen.dart';
import 'package:tb_company/utils/comman/my_text.dart';
import 'package:tb_company/utils/constant/app_colors.dart';
import 'package:tb_company/utils/constant/app_images.dart';
import 'package:tb_company/utils/utils.dart';

class OrdersCard extends StatelessWidget {
  final VoidCallback? onTap;
  final Orders order;

  const OrdersCard({
    super.key,
    this.onTap,
    required this.order,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    return GestureDetector(
      onTap: onTap ??
          () {
            Get.to(() => OrderDetailsScreen(order: order));
          },
      child: Stack(
        children: [
          /// MAIN CARD CONTAINER
          Container(
            margin: EdgeInsets.symmetric(vertical: height * 0.01),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(width * 0.025),
              color: AppColor.containerGreyBg,
              border: Border.all(color: AppColor.containerGreyBorder),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// IMAGE
                Padding(
                  padding: EdgeInsets.all(width * 0.02),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(width * 0.025),
                    child: SizedBox(
                      width: width * 0.28,
                      height: height * 0.17,
                      child: order.products.isNotEmpty &&
                              order.products.first.product.thumbnailImg
                                  .isNotEmpty
                          ? Image.network(
                              order.products.first.product.thumbnailImg,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) {
                                return Image.asset(
                                  AppImages.organicCBDFlower,
                                  fit: BoxFit.cover,
                                );
                              },
                            )
                          : Image.asset(
                              AppImages.organicCBDFlower,
                              fit: BoxFit.cover,
                            ),
                    ),
                  ),
                ),

                /// DETAILS
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: height * 0.012,
                      horizontal: width * 0.015,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: height * 0.01),
                        MyTextSansPro(
                          text: "Order #${order.id}",
                          fontSize: width * 0.043,
                          fontWeight: FontWeight.w600,
                          color: AppColor.black,
                        ),
                        SizedBox(height: height * 0.006),
                        MyTextPoppines(
                          text: "\$ ${order.total}",
                          fontSize: width * 0.05,
                          fontWeight: FontWeight.w700,
                          color: AppColor.redColor,
                        ),
                        SizedBox(height: height * 0.01),
                        Row(
                          children: [
                            Icon(Iconsax.calendar_2_copy,
                                size: width * 0.038, color: AppColor.redColor),
                            SizedBox(width: width * 0.012),
                            MyTextPoppines(
                              text: order.date,
                              fontSize: width * 0.032,
                            ),
                            SizedBox(width: width * 0.04),
                            Icon(Iconsax.clock_copy,
                                size: width * 0.038, color: AppColor.redColor),
                            SizedBox(width: width * 0.012),
                            MyTextPoppines(
                              text: order.time,
                              fontSize: width * 0.032,
                            ),
                          ],
                        ),
                        SizedBox(height: height * 0.01),
                        Utils.checkOrderStatus(order.status, width),
                        SizedBox(height: height * 0.008),
                        MyTextSansPro(
                          text: Utils.getPaymentModeString(order.paymentMode),
                          fontSize: width * 0.038,
                          color: Colors.grey.shade800,
                        ),
                        SizedBox(height: height * 0.01),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          /// BADGE AT TOP RIGHT OF CONTAINER
          Positioned(
            top: height * 0.01,
            right: 0,
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: width * 0.03,
                vertical: height * 0.005,
              ),
              decoration: BoxDecoration(
                color: AppColor.black,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(width * 0.025),
                  bottomLeft: Radius.circular(width * 0.025),
                ),
              ),
              child: MyTextPoppines(
                text: order.products.length.toString(),
                color: AppColor.white,
                fontWeight: FontWeight.w600,
                fontSize: width * 0.032,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
