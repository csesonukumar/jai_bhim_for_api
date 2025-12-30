import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jai_bhim_again/core/values/app_assets.dart';
import 'package:jai_bhim_again/core/values/app_strings.dart';
import 'package:jai_bhim_again/modules/login/login_view_model.dart';
import 'package:jai_bhim_again/modules/reuseable_widgets/custom_button.dart';
import 'package:jai_bhim_again/routes/app_routes.dart';

class LoginView extends GetView<LoginViewModel> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: ListView(
        // shrinkWrap: false,
        children: [
          Image.asset(AppAssets.mobileLogin, fit: BoxFit.fill),
          Image.asset(AppAssets.appLogo,height: 110,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Container(
                color: Colors.black38,
                width: Get.width * 0.33,
                height: 1,
              ),
              Text(AppStrings.logInKare, style: TextStyle(fontSize: 14)),
              Container(
                color: Colors.black38,
                width: Get.width * 0.33,
                height: 1,
              ),
            ],
          ),
          Text(
            AppStrings.phoneNoDale,
            textAlign: TextAlign.center,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          ),
          Text(AppStrings.otpAayega, textAlign: TextAlign.center),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 70,
                height: 47,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black12, width: 2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(width: 7),
                    Image.asset(AppAssets.iFlag, height: 25),
                    Icon(
                      Icons.keyboard_arrow_down_sharp,
                      color: Colors.black45,
                    ),
                  ],
                ),
              ),
              SizedBox(width: 15),
              SizedBox(
                height: 45,
                width: 250,
                child: Form(
                  key: controller.mobileNoFormKey,
                  child: TextFormField(
                    validator: (value) {
                      final numberRange = RegExp(r'^[0-5]');
                      if (numberRange.hasMatch(value!)){
                        return "No no can't Start with $value";
                      }
                      if (value.length != 10)
                        return "Enter 10 Digit Number";
                      if (value.isEmpty) {
                        return "Enter Mobile Number";
                      }
                    },
                    controller: controller.mobileNo.value,
                    keyboardType: TextInputType.number,
                    maxLength: 10,
                    decoration: InputDecoration(

                      contentPadding: EdgeInsets.only(bottom: 2),
                      counterText: "",

                      focusedErrorBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey.shade400),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey.shade400),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey.shade400),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      hintText: AppStrings.aapkaPhoneNumber,
                      hintStyle: TextStyle(color: Colors.black45),
                      prefixIcon: Padding(
                        padding: const EdgeInsets.only(left: 8, right: 8),
                        child: Text(
                          AppStrings.plus91,
                          style: TextStyle(fontSize: 16, color: Colors.black87),
                        ),
                      ),
                      prefixIconConstraints: BoxConstraints(
                        minWidth: 0,
                        minHeight: 0,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 160),
          Center(
            child: customButton(AppStrings.jariRakhe, () {

              if (controller.mobileNoFormKey.currentState!.validate()) {
                Get.toNamed(Routes.otp);
              }

            }),
          ),
          SizedBox(height: 30),
        ],
      ),
    );
  }
}





