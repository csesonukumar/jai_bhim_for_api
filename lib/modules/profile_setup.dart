import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jai_bhim_again/core/values/app_assets.dart';
import 'package:jai_bhim_again/core/values/app_strings.dart';
import 'package:jai_bhim_again/modules/reuseable_widgets/build_custom_field.dart';
import 'package:jai_bhim_again/modules/reuseable_widgets/custom_button.dart';
import 'package:jai_bhim_again/modules/user_profile/user_view_model.dart';

import '../routes/app_routes.dart';

class ProfileSetup extends StatelessWidget {
  ProfileSetup({super.key});

  UserViewModel controller = UserViewModel();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          spacing: 10,
          children: [
            SizedBox(height: 30),
            Text(
              textAlign: TextAlign.center,
              AppStrings.wooHoo,
              style: TextStyle(fontSize: 30, color: Color(0xFF09B7A2)),
            ),
            Text(
              AppStrings.apnaPhoto,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
            Stack(
              children: [
                Obx(()=>Container(
                  margin: EdgeInsets.only(
                    left: 50,
                    right: 50,
                    top: 50,
                    bottom: 50,
                  ),
                  height: 175,
                  width: 165,
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black12, width: 1.5),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ClipOval(
                    child: controller.finalPhoto.value != null
                        ? Image.file(
                      fit: BoxFit.fill,
                      File(controller.finalPhoto.value!.path),
                    )
                        : Image.asset(AppAssets.profileSetup),
                  ),
                ),),
                Positioned(
                  bottom: 20,
                  top: 193,
                  right: 20,
                  left: 20,
                  child: IconButton(
                    icon: Image.asset(AppAssets.upload, height: 45, width: 100),
                    onPressed: () {controller.takePhoto();},
                  ),
                ),
              ],
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: Text.rich(
                TextSpan(
                  text: AppStrings.puraNaam,
                  style: TextStyle(fontSize: 18, color: Colors.black87),
                  children: [
                    TextSpan(
                      text: AppStrings.star,
                      style: TextStyle(color: Colors.red),
                    ),
                  ],
                ),
              ),
            ),
            buildCustomField(hintText: AppStrings.apnaPuraNaam),
            Spacer(),
            customButton(AppStrings.saveKre, () {
              Get.toNamed(Routes.home);
            }),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
