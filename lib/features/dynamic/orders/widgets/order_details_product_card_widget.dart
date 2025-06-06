import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:tb_company/data/models/order.dart';
import 'package:tb_company/utils/comman/my_text.dart';
import 'package:tb_company/utils/constant/app_colors.dart';
import 'package:tb_company/utils/constant/app_images.dart';

import '../../../../utils/comman/image/app_cache_image.dart';

class OrderDetailsProductsCard extends StatelessWidget {
  final Orders order;

  const OrderDetailsProductsCard({
    super.key,
    required this.order,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final productLength = order.products.length;
    final productHeight = height * (productLength > 1 ? 0.365 : 0.18);
    return SizedBox(
      width: width,
      height: productHeight,
      child: ListView.builder(
        itemCount: productLength,
        itemBuilder: (context, index) {
          return Container(
            margin: EdgeInsets.symmetric(
              vertical: height * 0.005,
            ),
            padding: EdgeInsets.symmetric(vertical: height * 0.004),
            decoration: BoxDecoration(
              border: Border.all(
                color: AppColor.greyColor.withOpacity(0.4),
              ),
              borderRadius: BorderRadius.circular(width * 0.02),
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(width * 0.02),
                    bottomLeft: Radius.circular(width * 0.02),
                  ),
                  child: AppCacheImage(
                    image: order.products[index].product.thumbnailImg,
                    height: height * 0.15,
                    width: width * 0.32,
                    isNetworkImage: order.products[index].product.thumbnailImg.isNotEmpty,
                    errorWidget: Image(image: AssetImage(AppImages.organicCBDFlower),

                  ),
                )),

              //  Product Img
              //   SizedBox(
              //     width: width * 0.3,
              //     child: Image.asset(
              //       AppImages.organicCBDFlower,
              //       fit: BoxFit.fitHeight,
              //     ),
              //   ),
                SizedBox(width: width * 0.07),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    SizedBox(
                      width: width * 0.4,
                      child: MyTextSansPro(
                        text: order.products[index].product.name,
                        fontSize: width * 0.042,
                        color: AppColor.black,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: height * 0.005),
                    MyTextSansPro(
                      text: "Quantity : ${order.products[index].quantity}",
                      fontSize: width * 0.035,
                      color: AppColor.redColor,
                      fontWeight: FontWeight.w500,
                    ),
                    SizedBox(height: height * 0.0025),
                    Row(
                      children: [
                        MyTextPoppines(
                          text: "${order.products[index].product.cbdPercentage}%",
                          fontSize: width * 0.036,
                          color: AppColor.greyColor,
                          fontWeight: FontWeight.w600,

                        ),

                        SizedBox(width: width * 0.02),
                        MyTextPoppines(
                          text: "${order.products[index].product.thcPercentage}%",
                          fontSize: width * 0.036,
                          color: AppColor.greyColor,
                          fontWeight: FontWeight.w600,

                        ),
                      ],
                    ),    SizedBox(height: height * 0.0025),
                    SizedBox(width: width * 0.02),
                    MyTextPoppines(
                      text: "\$${order.products[index].product.price}",
                      fontSize: width * 0.04,
                      color: AppColor.black,
                      fontWeight: FontWeight.w600,

                    ),
                  ],
                ),
                // Product Details
                // Expanded(
                //   child: Column(
                //     crossAxisAlignment: CrossAxisAlignment.start,
                //     children: [
                //       MyTextSansPro(
                //         text: order.products[index].product.name,
                //         fontSize: width * 0.041,
                //         fontWeight: FontWeight.w600,
                //         color: AppColor.black,
                //       ),
                //       SizedBox(height: height * 0.01),
                //       SizedBox(
                //         width: width * 0.4,
                //         child: MyTextSansPro(
                //           text: "Quantity : ${order.products[index].quantity}",
                //           fontSize: width * 0.04,
                //           fontWeight: FontWeight.w500,
                //           color: AppColor.redColor,
                //           maxLines: 2,
                //         ),
                //       ),
                //       SizedBox(height: height * 0.018),
                //     ],
                //   ),
                // )
              ],
            ),
          );
        },
      ),
    );
  }
}
