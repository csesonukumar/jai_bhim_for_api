import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jai_bhim_again/core/values/app_assets.dart';
import 'package:jai_bhim_again/core/values/app_strings.dart';
import 'package:jai_bhim_again/modules/user_profile/user_view_model.dart';

import '../reuseable_widgets/build_custom_field.dart';

class UserProfile extends GetView<UserViewModel> {
  const UserProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF4F6FE),
      appBar: AppBar(
        title: Text(
          AppStrings.userProfile,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        titleSpacing: 70,
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Image.asset(AppAssets.backArrow),
          padding: EdgeInsets.only(left: 15, top: 10),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          spacing: 15,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Obx(
                  () => Container(
                    height: 110,
                    width: 110,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.white, width: 2),
                      borderRadius: BorderRadius.circular(400),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black45,
                          blurRadius: 2,
                          offset: Offset(1, 1),
                          spreadRadius: 0.5,
                        ),
                      ],
                    ),
                    child: ClipOval(
                      child: controller.finalPhoto.value != null
                          ? Image.file(
                              fit: BoxFit.fill,
                              File(controller.finalPhoto.value!.path),
                            )
                          : Image.asset(AppAssets.userProfile),
                    ),
                  ),
                ),
                Positioned(
                  bottom: -17,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: InkWell(
                      onTap: () {
                        controller.takePhoto();
                      },
                      child: Image.asset(AppAssets.cameraUpdate, height: 30),
                    ),
                  ),
                ),
              ],
            ),
            Text(
              AppStrings.personalInformation,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
            buildCustomField(hintText: AppStrings.fullName),
            buildCustomField(
              hintText: AppStrings.mobileNumber,
              keyboardType: TextInputType.phone,
              prefixWidget: Row(
                spacing: 5,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 7),
                    child: Image.asset(AppAssets.iFlag),
                  ),
                  Text(AppStrings.plus91),
                  VerticalDivider(width: 0.5, color: Colors.grey),
                ],
              ),
              suffixWidget: Image.asset(AppAssets.verified2),
            ),
            buildCustomField(
              hintText: AppStrings.enterUsername,
              prefixWidget: Row(
                spacing: 6,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 7),
                    child: Image.asset(AppAssets.twitter),
                  ),
                  VerticalDivider(width: 0.5, color: Colors.grey),
                ],
              ),
            ),
            buildCustomField(
              hintText: AppStrings.enterUsername,
              prefixWidget: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 7),
                    child: Image.asset(AppAssets.facebook),
                  ),
                  VerticalDivider(width: 0.5, color: Colors.grey),
                ],
              ),
            ),
            buildCustomField(
              hintText: AppStrings.businessKaName,
              maxLines: 3,
              maxLength: 100,
            ),
            InkWell(
              onTap: () {},
              child: Center(
                child: Container(
                  height: 70,
                  width: 325,
                  decoration: BoxDecoration(
                    color: Color(0xFF3462F3),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Center(
                    child: Text(
                      AppStrings.updateProfile,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
