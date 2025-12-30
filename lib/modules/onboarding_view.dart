import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jai_bhim_again/core/values/app_strings.dart';
import 'package:jai_bhim_again/modules/reuseable_widgets/custom_button.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';
import '../core/values/app_assets.dart';
import '../routes/app_routes.dart';

class OnboardingView extends GetView {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        padding: EdgeInsets.fromLTRB(20, 140, 20, 100),
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AppAssets.onBoardingBackground2),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 10,
              children: [
                Image.asset(AppAssets.appLogo, height: 55,),
                GradientText(
                  AppStrings.jaiBhim,
                  style: TextStyle(fontSize: 25.0, fontWeight: FontWeight.bold),
                  colors: [Color(0xFF3462F3), Color(0xFF6121B4)],
                ),
              ],
            ),
            Spacer(),
            Text(
              AppStrings.phulePariyar,
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
            Padding(
              padding: EdgeInsets.only(top: 15, bottom: 30),
              child: Text(AppStrings.wichroKaLahar),
            ),
            customButton(AppStrings.jariRakhe, () {
              Get.toNamed(Routes.login);
            }),
          ],
        ),
      ),
    );
  }
}
