import 'package:get/get.dart';
import 'package:jai_bhim_again/modules/otp/otp_view_model.dart';

class OtpBinding extends Bindings{
  @override
  void dependencies() {
    Get.put(OtpViewModel());
  }

}