import 'package:flutter/material.dart';
import 'package:tb_company/features/dynamic/orders/controllers/order_controller.dart';
import 'package:tb_company/features/dynamic/orders/widgets/order_card.dart';
import 'package:tb_company/utils/comman/my_appbar.dart';
import 'package:tb_company/utils/constant/enum.dart';

class NewOrderScreen extends StatelessWidget {
  static const String routeName = '/newOrder';
  const NewOrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;

    final orderController = OrderController.instance;
    final newOrders = orderController.filteredOrders
        .where((order) => order.status == OrderStatus.readyForPickup)
        .toList();
    return Scaffold(
      appBar: const MyAppBar(text: "New Orders"),
      body: Padding(
        padding: EdgeInsets.symmetric(
          vertical: height * 0.01,
          horizontal: width * 0.045,
        ),
        child: ListView.builder(
          itemCount: newOrders.length,
          itemBuilder: (context, index) {
            final order = newOrders[index];
            return OrdersCard(order: order);
          },
        ),
      ),
    );
  }
}
