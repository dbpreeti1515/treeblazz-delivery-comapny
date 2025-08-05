import 'package:tb_company/utils/constant/app_colors.dart';

import '../../data/models/products.dart';
import 'enum.dart';
import 'app_images.dart';

import 'package:flutter/material.dart' show Color;

class Earnings {
  final String title;
  final String earning;

  Earnings({required this.title, required this.earning});
}

class DashboardOrder {
  final String title;
  final Color boxColor;
  final NewOrderStatus orderStatus;
  final String route;

  DashboardOrder(
      {required this.title,
      required this.boxColor,
      required this.orderStatus,
      required this.route});
}

class AppList {
  // Product Img
  // static List<String> productsImg = [
  //   AppImages.organicCBDFlower,
  //   AppImages.preRolls,
  //   AppImages.edibles,
  //   AppImages.cartridges,
  //   AppImages.bong,
  //   AppImages.vap,
  //   AppImages.hempCBD,
  //   AppImages.preRolls,
  // ];

  // List of Products
  // static List<Products> products = [
  //   Products(
  //     "Organic CBD Flower Cured With Terpenes",
  //     250,
  //     "Organic CBD Flower Cured With Terpenes in the aromatic delight of our premium cannabis flower, meticulously cultivated and expertly harvested to deliver unparalleled quality and potency. Available in a variety of strains to suit your mood and preferences, GreenGrove Herbal Bliss invites you to elevate your senses and embark on a journey of blissful relaxation and euphoria.",
  //     5.0,
  //     [
  //       AppImages.organicCBDFlower,
  //       AppImages.organicCBDFlower,
  //       AppImages.organicCBDFlower,
  //       AppImages.organicCBDFlower,
  //     ],
  //     ProductCategory.flower,
  //   ),
  //   Products(
  //     "GreenGrove Concentrates - Pure Extracts",
  //     59,
  //     "Experience the pinnacle of potency with our premium cannabis concentrates. Carefully crafted using state-of-the-art extraction methods, GreenGrove Concentrates offer a potent and pure experience that is second to none. Whether you prefer wax, shatter, or live resin, our concentrates deliver exceptional flavor and effects for a truly elevated experience.",
  //     4.9,
  //     [
  //       AppImages.conical,
  //       AppImages.conical,
  //       AppImages.conical,
  //       AppImages.conical
  //     ],
  //     ProductCategory.smoking,
  //   ),
  //   Products(
  //     "GreenGrove Edibles - Delectable Treats",
  //     29,
  //     "Satisfy your cravings with our delicious selection of cannabis-infused edibles. From gourmet chocolates to tantalizing gummies, GreenGrove Edibles offer a mouthwatering array of treats to indulge your senses. Made with premium ingredients and precisely dosed for consistency, our edibles provide a delightful experience that's perfect for any occasion.",
  //     4.7,
  //     [
  //       AppImages.edibles,
  //       AppImages.edibles,
  //       AppImages.edibles,
  //       AppImages.edibles,
  //     ],
  //     ProductCategory.edibles,
  //   ),
  //   Products(
  //     "Organic CBD Flower Cured With Terpenes",
  //     240,
  //     "Discover the therapeutic benefits of organic CBD flower infused with aromatic terpenes. Grown with care and cured to perfection, our CBD flower offers a natural and holistic solution for relaxation, pain relief, and stress reduction. Experience the soothing effects of CBD combined with the aromatic nuances of terpenes for a truly blissful experience.",
  //     4.6,
  //     productsImg,
  //     ProductCategory.flower,
  //   ),
  // ];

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
      "Privacy Polices",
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
    ProductCategories.vegitable: [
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
      orderStatus: NewOrderStatus.processed,
      route: '/onlineDriversScreen',
      title: "Drivers",
      boxColor: AppColor.lightPink,
    ),
    DashboardOrder(
      orderStatus: NewOrderStatus.packed,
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
      orderStatus: NewOrderStatus.driverAssigned,
      route: '/readyForPickupOrder',
    ),
    DashboardOrder(
      title: "On The Way",
      boxColor: AppColor.hd_lightBlue,
      orderStatus: NewOrderStatus.outForDelivery,
      route: '/orderOnTheWay',
    ),
    DashboardOrder(
      title: "Delivered Orders",
      boxColor: AppColor.hd_lightPink,
      orderStatus: NewOrderStatus.delivered,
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
    Earnings(title: "Febarury 2024", earning: "1420"),
    Earnings(title: "January 2024", earning: "1320"),
    Earnings(title: "December 2023", earning: "1100"),
    Earnings(title: "November 2023", earning: "1500"),
  ];
}
