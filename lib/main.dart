import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:tb_company/controllers/network_controller.dart';
import 'package:tb_company/data/repositories/auth_repository.dart';
import 'package:tb_company/features/dynamic/orders/screens/order_details_screen.dart';
import 'package:tb_company/features/dynamic/drivers/screens/add_driver_screen.dart';
import 'package:tb_company/features/dynamic/drivers/screens/edit_driver_screen.dart';
import 'package:tb_company/features/dynamic/orders/controllers/order_controller.dart';
import 'package:tb_company/features/dynamic/orders/controllers/product_controller.dart';
import 'package:tb_company/features/dynamic/orders/screens/orders_screen.dart';
import 'package:tb_company/features/static/navigation%20menu/controller/navigation_menu_controller.dart';
import 'package:tb_company/features/static/navigation%20menu/view/app_navigation_menu.dart';
import 'package:tb_company/features/static/splash/screens/splash_intro_screen.dart';
import 'package:tb_company/firebase_options.dart';
import 'package:tb_company/utils/constant/app_colors.dart';
import 'package:tb_company/utils/routing/router.dart';

import 'features/dynamic/drivers/screens/drivers_screen.dart';

void main() async {
  /// -- Widget binding
  WidgetsFlutterBinding.ensureInitialized();

  /// -- GetX Local Storage
  await GetStorage.init();

  /// -- Initialize Firebase & Autheantication Repository
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform)
      .then(
    (FirebaseApp value) => Get.put(AuthRepository()),
  );
  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
    statusBarColor: Colors.grey, // ✅ Set desired background color
    statusBarIconBrightness: Brightness.dark, // ✅ For dark icons
  ));
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  /// -- Our App Starts From Here.
  runApp(const MyApp());
}

final navigatorKey = GlobalKey<NavigatorState>();

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      initialBinding: InitialBinding(),
      debugShowCheckedModeBanner: false,
      // locale: DevicePreview.locale(context),
      // builder: DevicePreview.appBuilder,
      title: 'TB User',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
        scaffoldBackgroundColor: AppColor.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black, // Title/icon color
          systemOverlayStyle: SystemUiOverlayStyle(
            statusBarColor: Colors.white, // Status bar background
            statusBarIconBrightness: Brightness.dark, // Icons on Android
            statusBarBrightness: Brightness.light, // Icons on iOS
          ),
        ),
      ),
      home: const SplashScreen(),
      navigatorKey: navigatorKey,
      onGenerateRoute: (settings) => generateRoute(settings),
    );
  }
}

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(NetworkManager());
  }
}
