import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tb_company/data/models/order.dart';
import 'package:tb_company/features/dynamic/orders/widgets/order_details_billing_card_widget.dart';
import 'package:tb_company/features/dynamic/drivers/screens/drivers_screen.dart';
import 'package:tb_company/features/dynamic/orders/widgets/order_status_screen.dart';
import 'package:tb_company/utils/comman/my_appbar.dart';
import 'package:tb_company/utils/constant/enum.dart';
import 'package:tb_company/utils/extensions/extensions.dart';

import '../../../../utils/constant/app_colors.dart';
import '../../../../utils/comman/my_button.dart';
import '../../../../utils/comman/my_text.dart';
import '../controllers/card_details_controller.dart';
import '../widgets/order_details_order_detaile_card_widget.dart';
import '../widgets/order_details_product_card_widget.dart';
import '../widgets/order_details_vehicle_card_widget.dart';

class OrderDetailsScreen extends StatelessWidget {
  static const String routeName = '/orderDetails';
  const OrderDetailsScreen({super.key, required this.order});
  final Orders order;

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final orderDetailsController =
        Get.put(OrderDetailsController(order: order));

    return Scaffold(
      backgroundColor: AppColor.white,
      appBar: const MyAppBar(text: "Order Details"),
      body: Obx(() {
        return orderDetailsController.isLoading.value
            ? const Center(
                child: CircularProgressIndicator(),
              )
            : SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: height * 0.01,
                    horizontal: width * 0.045,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // buildHeading(context, "Order Details"),
                      // SizedBox(height: height * 0.02),
                      OrderDetailsOrderCard(order: order),
                      SizedBox(height: height * 0.02),
                      // -- Delivery Details
                      buildHeading(context, "Delivery Details"),
                      SizedBox(height: height * 0.02),
                      Container(
                        width: width,
                        padding: EdgeInsets.symmetric(
                          vertical: height * 0.019,
                          horizontal: width * 0.035,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(width * 0.015),
                          border: Border.all(
                            color: AppColor.greyColor.withValues(alpha: 0.4),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            MyTextSansPro(
                              text: "Pickup Location",
                              fontSize: width * 0.045,
                              fontWeight: FontWeight.w600,
                            ),
                            SizedBox(height: height * 0.008),
                            MyTextSansPro(
                              text:
                                  "${orderDetailsController.store.value.userName} ${"  (${orderDetailsController.store.value.mobile})".removeAllWhitespace}",
                              fontSize: width * 0.036,
                              color: AppColor.greyColor,
                              fontWeight: FontWeight.w500,
                            ),
                            SizedBox(height: height * 0.005),
                            MyTextSansPro(
                              text:
                                  "${order.pickupAddress.streetAddress} ${order.pickupAddress.city} ${order.pickupAddress.state} ${" ${order.pickupAddress.zipCode}".removeAllWhitespace}",
                              fontSize: width * 0.036,
                              color: AppColor.greyColor,
                              fontWeight: FontWeight.w500,
                            ),
                            SizedBox(height: height * 0.01),
                            MyTextSansPro(
                              text: "Delivery Location",
                              fontSize: width * 0.045,
                              fontWeight: FontWeight.w600,
                            ),
                            SizedBox(height: height * 0.008),
                            MyTextSansPro(
                              text: "Amber Person (+98304934)",
                              fontSize: width * 0.036,
                              color: AppColor.greyColor,
                              fontWeight: FontWeight.w500,
                            ),
                            SizedBox(height: height * 0.005),
                            MyTextSansPro(
                              text: order.deliveryAddress.streetAddress +
                                  " ${order.deliveryAddress.city} "
                                          "${order.deliveryAddress.state} ${order.deliveryAddress.zipCode}"
                                      .removeAllWhitespace,
                              fontSize: width * 0.036,
                              color: AppColor.greyColor,
                              fontWeight: FontWeight.w500,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: height * 0.02),
                      // -- Order Products
                      buildHeading(context, "Shopping Details"),
                      SizedBox(height: height * 0.02),
                      OrderDetailsProductsCard(order: order),
                      SizedBox(height: height * 0.02),
                      // -- Order Billing Details
                      buildHeading(context, "Billing Details"),
                      SizedBox(height: height * 0.02),
                      OrderDetailsBillingCard(order: order),
                      SizedBox(height: height * 0.02),
                      Obx(() {
                        return orderDetailsController.driver.value.driverId !=
                                    null &&
                                orderDetailsController.driver.value.driverId !=
                                    ''
                            ? Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  buildHeading(context, "Driver Details"),
                                  SizedBox(height: height * 0.01),
                                  DriverProfileCard(
                                    driver: orderDetailsController.driver,
                                  ),
                                ],
                              )
                            : const SizedBox();
                      }),

                      if (order.status != OrderStatus.packed &&
                          order.subOrders.isNotEmpty &&
                          order.subOrders.first.vehicleInfo != null) ...[
                        SizedBox(height: height * 0.02),
                        buildHeading(context, "Vehicle Details"),
                        SizedBox(height: height * 0.02),
                        OrderDetailsVehicleCard(
                          vehicle: order.subOrders.first.vehicleInfo!,
                        ),
                      ],

                      SizedBox(height: height * 0.02),
                      // -- Order Tracking Button
                      SafeArea(
                        child: CustomButton(
                          text: "Track Order",
                          onTap: () {
                            Navigator.of(context).pushScreen(
                              OrderStatusScreen(
                                orderStatus: order.status,
                                order:
                                    order, // Replace with actual order status
                              ),
                            );
                          },
                        ),
                      ),
                      SizedBox(height: height * 0.025),
                    ],
                  ),
                ),
              );
      }),
    );
  }

  Widget buildHeading(BuildContext context, String text) {
    final width = MediaQuery.sizeOf(context).width;
    return MyTextSansPro(
      text: text,
      fontSize: width * 0.05,
      fontWeight: FontWeight.w600,
    );
  }
}
