import 'package:get/get.dart';
import 'package:jai_bhim_again/modules/home/home_view_model.dart';

class HomeBinding extends Bindings{
  @override
  void dependencies() {
    Get.put(HomeViewModel());
  }

}