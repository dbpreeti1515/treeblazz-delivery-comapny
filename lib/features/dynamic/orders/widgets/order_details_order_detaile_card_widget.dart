import 'package:flutter/material.dart';
import 'package:tb_company/data/models/order.dart';
import 'package:tb_company/utils/comman/my_text.dart';
import 'package:tb_company/utils/constant/app_colors.dart';
import 'package:tb_company/utils/extensions/extensions.dart';

import '../../../../utils/constant/enum.dart';

class OrderDetailsOrderCard extends StatelessWidget {
  final Orders order;

  const OrderDetailsOrderCard({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Container(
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
          buildDetailes(
            context,
            "Order Status",
            NewOrderStatus.placed.toString(),
            isOrderStatus: true,
          ),
          buildDetailes(context, "Order Number", "#534345"),
          buildDetailes(context, "Placed Date", "30 Dec 24"),
          buildDetailes(context, "Store Name", "CBD VEG Store"),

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
    );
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
