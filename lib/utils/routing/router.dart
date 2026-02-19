import 'package:flutter/material.dart';
import 'package:tb_company/features/dynamic/auth/view/screen/signin_screen.dart';
import 'package:tb_company/features/dynamic/auth/view/screen/signup_screen.dart';
import 'package:tb_company/features/dynamic/auth/view/screen/otp_screen.dart';
import 'package:tb_company/features/dynamic/drivers/screens/all_drivers.dart';
import 'package:tb_company/features/dynamic/orders/screens/delivered_order_screen.dart';
import 'package:tb_company/features/dynamic/orders/screens/new_order_screen.dart';
import 'package:tb_company/features/dynamic/orders/screens/order_on_the_way.dart';
import 'package:tb_company/features/dynamic/orders/screens/ready_for_pickup_order_screen.dart';
import 'package:tb_company/features/dynamic/user%20profile/view/screens/edit_profile_screen.dart';
import 'package:tb_company/features/static/faq/screens/faq_screen.dart';
import 'package:tb_company/features/dynamic/notification/screen/notification_screen.dart';
import 'package:tb_company/features/dynamic/edit%20password/screen/change_password_screen.dart';
import 'package:tb_company/features/static/onboarding/view/screen/on_boarding_screen.dart';
import 'package:tb_company/features/static/pages/screens/privacy_policy_screen.dart';
import 'package:tb_company/features/static/navigation%20menu/view/app_navigation_menu.dart';

import '../../features/static/pages/screens/terms_and_conditions_screen.dart';
import '../comman/my_text.dart';

Route<dynamic> generateRoute(RouteSettings routeSettings) {
  switch (routeSettings.name) {
    case SignInScreen.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const SignInScreen(),
      );
    case SignUpScreen.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const SignUpScreen(),
      );
    case NavigationMenu.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const NavigationMenu(),
      );

    case OtpScreen.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const OtpScreen(),
      );

    case EditProfileScreen.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const EditProfileScreen(),
      );
    case ChangePasswordScreen.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const ChangePasswordScreen(),
      );

    case TermsAndConditionsScreen.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const TermsAndConditionsScreen(),
      );

    case PrivacyAndPolicyScreen.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const PrivacyAndPolicyScreen(),
      );

    case FAQScreen.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const FAQScreen(),
      );

    case NotificationScreen.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const NotificationScreen(),
      );

    case OnboardingScreen.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const OnboardingScreen(),
      );
    case OnlineDrivesScreen.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const OnlineDrivesScreen(),
      );
    case NewOrderScreen.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const NewOrderScreen(),
      );
    case ReadyForPickupOrderScreen.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const ReadyForPickupOrderScreen(),
      );
    case OrderOnTheWayScreen.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const OrderOnTheWayScreen(),
      );
    case DeliveredOrdersScreen.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const DeliveredOrdersScreen(),
      );
    default:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const Scaffold(
          body: Center(
            child: MyTextPoppines(text: "No routes defined"),
          ),
        ),
      );
  }
}
