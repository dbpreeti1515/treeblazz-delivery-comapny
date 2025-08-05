import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tb_company/features/dynamic/drivers/screens/all_drivers.dart';
import 'package:tb_company/features/dynamic/home/widgets/home_appbar.dart';
import 'package:tb_company/features/dynamic/home/widgets/home_dashboard_container.dart';
import 'package:tb_company/features/dynamic/orders/controllers/order_controller.dart';
import 'package:tb_company/features/dynamic/orders/screens/delivered_order_screen.dart';
import 'package:tb_company/features/dynamic/orders/screens/new_order_screen.dart';
import 'package:tb_company/features/dynamic/orders/screens/order_on_the_way.dart';
import 'package:tb_company/features/dynamic/orders/screens/ready_for_pickup_order_screen.dart';
import 'package:tb_company/utils/comman/my_text.dart';
import 'package:tb_company/utils/constant/appList.dart';
import 'package:tb_company/utils/constant/app_colors.dart';
import 'package:tb_company/utils/constant/enum.dart';

import 'package:tb_company/utils/extensions/extensions.dart';

import '../controller/home_controller.dart';

class HomeScreen extends StatelessWidget {
  static const String routeName = '/home';
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final orderController = Get.put(OrderController());
    final homeController = Get.put(HomeController());

    return Scaffold(
      backgroundColor: AppColor.white,
      appBar: PreferredSize(
        preferredSize: Size(width, 70),
        child: const HomeAppBar(),
      ),
      body: Obx(() {
        return orderController.isLoading.value
            ? const Center(
                child: CircularProgressIndicator(),
              )
            : Padding(
                padding: EdgeInsets.symmetric(
                  vertical: height * 0.02,
                  horizontal: width * 0.045,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: height * 0.02),
                    MyTextSansPro(
                      text: "Dashboard",
                      fontSize: width * 0.06,
                      color: AppColor.black,
                      fontWeight: FontWeight.w500,
                    ),
                    SizedBox(height: height * 0.02),
                    Expanded(
                      child: RefreshIndicator(
                        onRefresh: () async {
                          await Future.delayed(const Duration(seconds: 1));
                          orderController.loadOrders();
                        },
                        child: GridView.builder(
                          shrinkWrap: true,
                          padding: EdgeInsets.zero,
                          physics: const AlwaysScrollableScrollPhysics(),
                          itemCount: AppList.dashboardOrder.length,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: width * 0.04,
                            mainAxisSpacing: height * 0.015,
                            childAspectRatio: height * 0.0016,
                          ),
                          itemBuilder: (context, index) {
                            final order = AppList.dashboardOrder[index];
                            final bool isDriver = index == 0;

                            return orderController.isOrderCountLoading.value
                                ? const Center(
                                    child: CircularProgressIndicator(),
                                  )
                                : HomeDashboardContainers(
                                    quantity: !isDriver
                                        ? orderController
                                            .getOrderLengthByStatus(
                                                order.orderStatus)
                                        : homeController.drivers.length == 0
                                            ? homeController.drivers.length
                                            : homeController
                                                .drivers.length, //(,
                                    title: order.title,
                                    boxColor: order.boxColor,
                                    isNewOrder: order.orderStatus ==
                                        NewOrderStatus.packed,
                                    onTap: () =>
                                        context.pushNamedRoute(order.route),
                                  );
                          },
                        ),
                      ),
                    )
                  ],
                ),
              );
      }),
    );
  }
}
