import 'dart:async';
import 'package:get/get.dart';
import 'package:jai_bhim_again/routes/app_routes.dart';

class SplashViewModel extends GetxController {
  @override
  void onReady() async {
    super.onReady();
    await Future.delayed(const Duration(seconds: 3));
    Get.offNamed(Routes.onboarding);
  }
}
