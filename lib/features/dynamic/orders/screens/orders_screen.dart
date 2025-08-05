import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tb_company/features/dynamic/orders/controllers/order_controller.dart';
import 'package:tb_company/features/dynamic/orders/widgets/filter_order_button.dart';
import 'package:tb_company/features/dynamic/orders/widgets/order_card.dart';
import 'package:tb_company/utils/comman/my_appbar.dart';
import 'package:tb_company/utils/comman/serach_textfield.dart';
import 'package:tb_company/utils/constant/app_colors.dart';

import '../../../../utils/constant/enum.dart';

class OrderScreen extends StatelessWidget {
  static const String routeName = '/order';
  const OrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final orderController = Get.put(OrderController());
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    TextEditingController controller = TextEditingController();
    return Scaffold(
      appBar: const MyAppBarWithoutButton(text: "Orders"),
      body: Padding(
        padding: EdgeInsets.symmetric(
          vertical: height * 0.01,
          horizontal: width * 0.045,
        ),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(child: SearchTextFeild(controller: controller)),
                SizedBox(width: width * 0.03),
                const FilterOrderButton(),
              ],
            ),
            SizedBox(height: height * 0.02),
            Expanded(
              child: RefreshIndicator(
                color: Colors.black,
                backgroundColor: AppColor.lightPink,
                onRefresh: () async {
                  await Future.delayed(const Duration(seconds: 1));
                  orderController.refreshOrders();
                },
                child: Obx(
                  () {

                    print('Orders length:== ${orderController.filteredOrders.length}');

                    final orders = orderController.filteredOrders
                        .where((order) =>
                            order.status == NewOrderStatus.packed ||
                            order.status == NewOrderStatus.driverAssigned ||
                            order.status == NewOrderStatus.outForDelivery ||
                            order.status == NewOrderStatus.delivered)
                        .toList();
                    print('Orders length: ${orders.length}');

                    if (orders.isEmpty) {
                      return Center(
                        child: Text(
                          "No orders found !",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.red,
                          ),
                        ),
                      );
                    }
                    return ListView.builder(
                      itemCount: orders.length,
                      itemBuilder: (context, index) {
                        final order = orders[index];
                        return OrdersCard(order: order);
                      },
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
