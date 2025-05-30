import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:tb_company/features/dynamic/orders/controllers/order_controller.dart';
import 'package:tb_company/features/dynamic/orders/widgets/order_card.dart';
import 'package:tb_company/utils/comman/my_appbar.dart';
import 'package:tb_company/utils/constant/enum.dart';

import '../../../../utils/comman/my_text.dart';
import '../../../../utils/constant/app_colors.dart';

class DeliveredOrdersScreen extends StatelessWidget {
  static const String routeName = '/deliveredOrders';
  const DeliveredOrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;
    final orderController = OrderController.instance;

    return Scaffold(
      appBar: const MyAppBar(text: "Delivered Orders"),
      body: Padding(
        padding: EdgeInsets.symmetric(
          vertical: height * 0.01,
          horizontal: width * 0.045,
        ),
        child: Obx((){
          final onTheWayOrders = orderController.filteredOrders
              .where((order) => order.status == NewOrderStatus.outForDelivery)
              .toList();

          if (onTheWayOrders.isEmpty) {
            return Center(
                child: MyTextPoppines(
                  text: "No Order found ..!",
                  fontSize: width * 0.035,
                  color: AppColor.redColor,
                  fontWeight: FontWeight.w500,
                ));
          }
          return ListView.builder(
            itemCount: onTheWayOrders.length,
            itemBuilder: (context, index) {
              final order = onTheWayOrders[index];
              return OrdersCard(order: order);
            },
          );
        }),
      ),
    );
  }
}
