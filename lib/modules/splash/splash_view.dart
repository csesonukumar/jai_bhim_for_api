import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jai_bhim_again/core/values/app_assets.dart';
import 'package:jai_bhim_again/core/values/app_colours.dart';
import 'package:jai_bhim_again/core/values/app_strings.dart';
import 'package:jai_bhim_again/modules/splash/splash_view_model.dart';

class SplashView extends GetView<SplashViewModel> {
  const SplashView({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColours.appWidely,
    body: Column(
      spacing: 9,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(AppAssets.appLogo,height: 100,),
        Text(
          AppStrings.jaiBhim,
          style: TextStyle(color: Colors.white, fontSize: 25),
        ),
       Text(
          AppStrings.babaSahebWichar,
          style: TextStyle(color: Colors.white),
        ),
        Image.asset(AppAssets.splashScreen2),
      ],
    ),
  );
}