import 'package:get/get.dart';
import 'package:jai_bhim_again/modules/user_profile/user_view_model.dart';

class UserBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut(()=>UserViewModel());
  }

}