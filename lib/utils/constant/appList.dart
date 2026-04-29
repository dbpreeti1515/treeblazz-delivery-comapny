import 'package:tb_company/utils/constant/app_colors.dart';

import 'enum.dart';

import 'package:flutter/material.dart' show Color;

class Earnings {
  final String title;
  final String earning;

  Earnings({required this.title, required this.earning});
}

class DashboardOrder {
  final String title;
  final Color boxColor;
  final OrderStatus orderStatus;
  final String route;

  DashboardOrder(
      {required this.title,
      required this.boxColor,
      required this.orderStatus,
      required this.route});
}

class AppList {
  // List of profile features
  static List profileOptionsList = [
    // [
    //   "Delivery Address",
    //   "/myAddress",
    // ],
    [
      "Change Password",
      "/changePassword",
    ],
    // [
    //   "Help",
    //   "/support",
    // ],
    [
      "Terms and Conditions",
      "/tandc",
    ],
    [
      "Privacy Policies",
      "/privacy",
    ],
    [
      "FAQ",
      "/faq",
    ],
    ["Sign Out", "/signin"],
  ];

  // Product Names according to Categories
  static Map<ProductCategories, List<String>> categoryWords = {
    ProductCategories.cannabis: [
      'Indica',
      'Sativa',
      'Hybrid',
      'Edibles',
      'Concentrates'
    ],
    ProductCategories.vegetable: [
      'Organic',
      'Fresh',
      'Local',
      'Exotic',
      'Seasonal'
    ],
    ProductCategories.personalCare: [
      'Organic',
      'Natural',
      'Vegan',
      'Luxury',
      'Gentle'
    ],
    ProductCategories.homeCare: [
      'Eco-Friendly',
      'Non-Toxic',
      'Fragrance-Free',
      'Pet-Safe'
    ],
    ProductCategories.drinks: [
      'Organic',
      'Artisanal',
      'Craft',
      'Premium',
      'Sparkling'
    ],
  };

  // List of Dashboard order at Home Screen
  static List<DashboardOrder> dashboardOrder = [
    DashboardOrder(
      orderStatus: OrderStatus.processed,
      route: '/onlineDriversScreen',
      title: "Drivers",
      boxColor: AppColor.lightPink,
    ),
    DashboardOrder(
      orderStatus: OrderStatus.packed,
      route: '/newOrder',
      title: "New Order Request",
      boxColor: AppColor.hd_lightPurple,
    ),
    // DashboardOrder(
    //   title: "Orders Processing",
    //   boxColor: AppColor.hd_lightPurple,
    //   orderStatus: OrderStatus.preparing,
    //   route: '/orderProcessing',
    // ),
    DashboardOrder(
      title: "Ready For Delivery/Pickup",
      boxColor: AppColor.hd_lightGreen,
      orderStatus: OrderStatus.driverAssigned,
      route: '/readyForPickupOrder',
    ),
    DashboardOrder(
      title: "On The Way",
      boxColor: AppColor.hd_lightBlue,
      orderStatus: OrderStatus.outForDelivery,
      route: '/orderOnTheWay',
    ),
    DashboardOrder(
      title: "Delivered Orders",
      boxColor: AppColor.hd_lightPink,
      orderStatus: OrderStatus.delivered,
      route: '/deliveredOrders',
    ),
    // DashboardOrder(
    //   title: "Cancelled Orders",
    //   boxColor: AppColor.lightPink,
    //   orderStatus: OrderStatus.cancelled,
    //   route: '/cancelledOrder',
    // ),
  ];

  static List<Earnings> earings = [
    Earnings(title: "Today Earning", earning: "100"),
    Earnings(title: "Weekly Earning", earning: "400"),
    Earnings(title: "February 2024", earning: "1420"),
    Earnings(title: "January 2024", earning: "1320"),
    Earnings(title: "December 2023", earning: "1100"),
    Earnings(title: "November 2023", earning: "1500"),
  ];
}
