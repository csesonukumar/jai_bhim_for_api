import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:get/get.dart';
import 'package:jai_bhim_again/core/values/app_assets.dart';
import 'package:jai_bhim_again/core/values/app_strings.dart';
import 'package:jai_bhim_again/modules/login/login_view_model.dart';
import 'package:jai_bhim_again/modules/otp/otp_view_model.dart';
import 'package:jai_bhim_again/modules/reuseable_widgets/custom_button.dart';

import '../../routes/app_routes.dart';

class OtpView extends GetView<OtpViewModel> {
  LoginViewModel LoginController = Get.put(LoginViewModel());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Image.asset(AppAssets.otpBackground),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 50, left: 20),
                    child: InkWell(
                      onTap: () {
                        Get.back();
                      },
                      child: Image.asset(AppAssets.backArrow, height: 50),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 50, left: 35),
                    child: Center(
                      child: Text(
                        AppStrings.otpSatyapan,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 30,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 17),
              Center(child: Image.asset(width: 190, AppAssets.otp)),
              Padding(
                padding: const EdgeInsets.only(left: 17),
                child: Text(AppStrings.praptHuaOtp),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 17),
                child: Text("${LoginController.mobileNo.value.text}"),
              ),
              SizedBox(height: 10),
              OtpTextField(
                onSubmit: (String verificationCode) {
                },
                onCodeChanged: (String verificationCode) {
                },
                numberOfFields: 6,
                keyboardType: TextInputType.number,
                showFieldAsBox: true,
                borderRadius: BorderRadius.circular(14),
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              ),
              Padding(
                padding: const EdgeInsets.only(top: 13, left: 15, right: 15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(AppStrings.otpNhiMila),
                    Text(AppStrings.tisSecondMeWapas),
                  ],
                ),
              ),
              Spacer(),
              Center(
                child: customButton(AppStrings.otpSatyapan, () {
                  // Get.toNamed(Routes.home);
                  Get.toNamed(Routes.profileSetup);
                }),
              ),
              SizedBox(height: 35),
            ],
          ),
        ],
      ),
    );
  }
}
