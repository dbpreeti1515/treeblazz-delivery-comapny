import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:tb_company/controllers/network_controller.dart';
import 'package:tb_company/data/repositories/auth_repository.dart';
import 'package:tb_company/features/static/splash/screens/splash_intro_screen.dart';
import 'package:tb_company/firebase_options.dart';
import 'package:tb_company/utils/constant/app_colors.dart';
import 'package:tb_company/utils/routing/router.dart';

// Add this import for kDebugMode
import 'package:flutter/foundation.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  /// Local storage
  await GetStorage.init();

  /// ROBUST FIREBASE INITIALIZATION
  /// We wrap this in a try-catch to handle the "Duplicate App" race condition.
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    // If the error is "duplicate-app", it means Firebase is already running (native auto-init).
    // We can safely ignore this error and proceed.
    if (e.toString().contains('duplicate-app')) {
      debugPrint("Firebase was already initialized natively. Proceeding...");
    } else {
      // If it's a different error, we want to know about it.
      rethrow;
    }
  }

  /// Activate App Check
  if (!kDebugMode) {
    await FirebaseAppCheck.instance.activate(
      providerAndroid: AndroidPlayIntegrityProvider(),
      providerApple: AppleAppAttestProvider(),
    );
  } else {
    await FirebaseAppCheck.instance.activate(
      providerAndroid: AndroidDebugProvider(),
      providerApple: AppleDebugProvider(),
    );
  }

  /// UI Settings
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.grey,
      statusBarIconBrightness: Brightness.dark,
    ),
  );

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  /// Inject Auth Repository
  Get.put(AuthRepository());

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
        colorScheme: ColorScheme.fromSeed(seedColor: AppColor.redColor),
        useMaterial3: true,
        scaffoldBackgroundColor: AppColor.white,
        textSelectionTheme: TextSelectionThemeData(
          cursorColor: AppColor.redColor,
          selectionColor: AppColor.redColor.withValues(alpha: 0.3),
          selectionHandleColor: AppColor.redColor,
        ),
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
