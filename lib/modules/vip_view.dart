import 'package:flutter/material.dart';
import 'package:jai_bhim_again/core/values/app_assets.dart';
import 'package:jai_bhim_again/core/values/app_colours.dart';
import 'package:jai_bhim_again/core/values/app_strings.dart';
import 'package:jai_bhim_again/modules/reuseable_widgets/custom_button.dart';

class VipView extends StatelessWidget {
  const VipView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Image.asset(AppAssets.vipImage1),
          Text(
            AppStrings.vipText1,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            textAlign: TextAlign.center,
          ),
          buildFeatureTile(text: AppStrings.vipText2, iconPath: AppAssets.vipImage2),
          buildFeatureTile(text: AppStrings.vipText3, iconPath: AppAssets.vipImage2),
          buildFeatureTile(text: AppStrings.vipText4, iconPath: AppAssets.vipImage2),
          buildFeatureTile(text: AppStrings.vipText5, iconPath: AppAssets.vipImage2),
          SizedBox(
            width: 330,
            child: ListTile(
              minTileHeight: 60,
              leading: Image.asset(AppAssets.vipImage3, height: 30),
              title: Row(
                children: [
                  Text(
                    AppStrings.vipText6,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                  Container(
                    margin: EdgeInsets.only(left: 10),
                    padding: EdgeInsets.only(left: 8, right: 8, top: 3, bottom: 3),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadiusGeometry.circular(20),
                      gradient: LinearGradient(
                        colors: [Color(0xFF3462F3), Color(0xFF9734F3)],
                      ),
                    ),
                    child: Text(
                      AppStrings.vipEightyOff,
                      style: TextStyle(fontSize: 13, color: Colors.white),
                    ),
                  ),
                ],
              ),
              subtitle: Text(
                AppStrings.vipText7,
                style: TextStyle(color: Colors.black54),
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(20),
                side: BorderSide(color: AppColours.appWidely, width: 2.5),
              ),
            ),
          ),
          SizedBox(height: 10),
          customButton(AppStrings.vipSadasyaBne, () {}),
          Text(AppStrings.baadMe),
        ],
      ),
    );
  }
}



Widget buildFeatureTile({
  required String text,
  required String iconPath,
}) {
  return ListTile(
    leading: Image.asset(iconPath, height: 40),
    title: Text(text),
  );
}