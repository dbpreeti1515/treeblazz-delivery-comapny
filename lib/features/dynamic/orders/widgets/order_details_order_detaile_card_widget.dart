import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:tb_company/data/models/order.dart';
import 'package:tb_company/utils/comman/my_text.dart';
import 'package:tb_company/utils/constant/app_colors.dart';
import 'package:tb_company/utils/extensions/extensions.dart';

import '../../../../data/models/store_model.dart';
import '../../../../data/models/sub_order_model.dart';
import '../../../../data/repositories/store_repository.dart';
import '../../../../utils/constant/enum.dart';
import '../../../../utils/utils.dart';
import '../controllers/card_details_controller.dart';
import '../controllers/order_controller.dart';

class OrderDetailsOrderCard extends StatelessWidget {
  final Orders order;

  const OrderDetailsOrderCard({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final orderDetailsController = Get.put(OrderDetailsController(order: order));


    return Obx((){
      return Column(
        crossAxisAlignment: CrossAxisAlignment.end,

        children: [
          SizedBox(height: height * 0.02),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              MyTextSansPro(
                text: "Order Status",
                fontSize: width * 0.05,
                fontWeight: FontWeight.w600,
              ),
              Utils.checkOrderStatus(order.status, width),
            ],
          ),
          SizedBox(height: height * 0.01),
          Container(
            width: width,
            padding: EdgeInsets.symmetric(
              vertical: height * 0.019,
              horizontal: width * 0.04,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(width * 0.015),
              border: Border.all(
                color: AppColor.greyColor.withOpacity(0.4),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [


                buildDetailes(context, "Order Number", "${order.id}"),
                buildDetailes(context, "Placed Date", "${order.date}"),
                buildDetailes(context, "Store Name", "${orderDetailsController.store.value.storeName??''}"),

                // SizedBox(height: height * 0.005),
                // MyTextSansPro(
                //   text: "Delivery Address",
                //   fontSize: width * 0.046,
                //   fontWeight: FontWeight.w600,
                // ),
                // SizedBox(height: height * 0.012),
                // MyTextSansPro(
                //   text: "94, 100ft Ring Rd, Vysya Bank Colony, B T M",
                //   fontSize: width * 0.04,
                //   fontWeight: FontWeight.w600,
                //   color: AppColor.greyColor,
                // ),
              ],
            ),
          ),
        ],
      );
    });
  }

  Widget buildDetailes(BuildContext context, String title, String price,
      {bool isOrderStatus = false}) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Padding(
      padding: EdgeInsets.only(bottom: height * 0.01),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          MyTextSansPro(
            text: title,
            fontSize: width * 0.04,
            fontWeight: FontWeight.w600,
          ),
          MyTextPoppines(
            text: price,
            fontSize: width * 0.04,
            fontWeight: FontWeight.w600,
            color: isOrderStatus ? AppColor.redColor : AppColor.greyColor,
          ),
        ],
      ),
    );
  }
}


