import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tb_company/features/dynamic/home/widgets/home_appbar.dart';
import 'package:tb_company/features/dynamic/home/widgets/home_dashboard_container.dart';
import 'package:tb_company/features/dynamic/orders/controllers/order_controller.dart';
import 'package:tb_company/utils/comman/my_text.dart';
import 'package:tb_company/utils/constant/appList.dart';
import 'package:tb_company/utils/constant/app_colors.dart';
import 'package:tb_company/utils/constant/enum.dart';
import 'package:tb_company/utils/extensions/extensions.dart';

class HomeScreen extends StatelessWidget {
  static const String routeName = '/home';
  const HomeScreen({super.key});

  String _filterLabel(DateFilter filter) {
    switch (filter) {
      case DateFilter.all:
        return 'All';
      case DateFilter.lastDay:
        return 'Last Day';
      case DateFilter.lastWeek:
        return 'Last Week';
      case DateFilter.lastMonth:
        return 'Last Month';
      case DateFilter.lastYear:
        return 'Last Year';
    }
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final orderController = Get.put(OrderController());

    return SafeArea(
      child: Scaffold(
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
                      Obx(() {
                        final currentFilter =
                            orderController.selectedDateFilter.value;
                        return SizedBox(
                          height: height * 0.05,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: DateFilter.values.length,
                            separatorBuilder: (_, __) =>
                                SizedBox(width: width * 0.02),
                            itemBuilder: (context, index) {
                              final filter = DateFilter.values[index];
                              final isSelected = currentFilter == filter;
                              return GestureDetector(
                                onTap: () =>
                                    orderController.applyDateFilter(filter),
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 250),
                                  padding: EdgeInsets.symmetric(
                                    horizontal: width * 0.04,
                                    vertical: height * 0.008,
                                  ),
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? AppColor.darkBlue
                                        : AppColor.containerGreyBg,
                                    borderRadius:
                                        BorderRadius.circular(width * 0.06),
                                    border: Border.all(
                                      color: isSelected
                                          ? AppColor.darkBlue
                                          : AppColor.greyColor
                                              .withValues(alpha: 0.3),
                                    ),
                                  ),
                                  alignment: Alignment.center,
                                  child: MyTextPoppines(
                                    text: _filterLabel(filter),
                                    fontSize: width * 0.032,
                                    fontWeight: isSelected
                                        ? FontWeight.w600
                                        : FontWeight.w400,
                                    color: isSelected
                                        ? AppColor.white
                                        : AppColor.hd_greyColor,
                                  ),
                                ),
                              );
                            },
                          ),
                        );
                      }),
                      SizedBox(height: height * 0.02),
                      Expanded(
                        child: Obx(() {
                          final _ = orderController.selectedDateFilter.value;
                          return RefreshIndicator(
                            onRefresh: () async {
                              await Future.delayed(const Duration(seconds: 1));
                              await orderController.fetchDrivers();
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

                                return orderController.isOrderCountLoading.value
                                    ? const Center(
                                        child: CircularProgressIndicator(),
                                      )
                                    : HomeDashboardContainers(
                                        quantity: order.title == "Drivers"
                                            ? orderController.drivers.length
                                            : orderController
                                                .getOrderLengthByStatus(
                                                    order.orderStatus),
                                        title: order.title,
                                        boxColor: order.boxColor,
                                        isNewOrder: order.orderStatus ==
                                            OrderStatus.packed,
                                        onTap: () =>
                                            context.pushNamedRoute(order.route),
                                      );
                              },
                            ),
                          );
                        }),
                      )
                    ],
                  ),
                );
        }),
      ),
    );
  }
}
