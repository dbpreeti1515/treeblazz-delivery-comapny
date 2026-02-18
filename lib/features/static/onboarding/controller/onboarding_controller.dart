import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:tb_company/features/dynamic/auth/view/screen/signin_screen.dart';

class OnboardingController extends GetxController {
  void getStarted() {
    final storage = GetStorage();
    storage.write("isFirstTime", false);
    Get.offAll(() => const SignInScreen());
  }
}
