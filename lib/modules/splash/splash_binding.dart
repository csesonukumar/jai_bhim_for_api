import 'package:get/get.dart';
import 'package:jai_bhim_again/modules/splash/splash_view_model.dart';

class SplashBinding extends Bindings{
  @override
  void dependencies() {
    Get.put(SplashViewModel());
  }
}