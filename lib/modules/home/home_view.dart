import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jai_bhim_again/core/values/app_assets.dart';
import 'package:jai_bhim_again/core/values/app_colours.dart';
import 'package:jai_bhim_again/core/values/app_strings.dart';
import 'package:jai_bhim_again/modules/home/home_view_model.dart';
import 'package:share_plus/share_plus.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';
import '../../routes/app_routes.dart';

class HomeView extends GetView<HomeViewModel> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        actionsPadding: EdgeInsets.only(right: 15),
        title: GradientText(
          AppStrings.jaiBhim,
          colors: [Color(0xFF3462F3), Color(0xFF6121B4)],
        ),
        actions: [
          IconButton(onPressed: () {Get.toNamed(Routes.vip);},
        icon: Image.asset(AppAssets.getPremium, height: 33))],
        iconTheme: IconThemeData(color: AppColours.appWidely),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFF3F6FF), Color(0xFFD3DDFF), Color(0xFFFBFBFB)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      drawer: Drawer(
        backgroundColor: AppColours.drawerBackgroundColour,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Container(
              padding: EdgeInsets.only(top: 15),
              width: 270,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                image: DecorationImage(
                  image: AssetImage(AppAssets.drawerCardBackground),
                ),
              ),
              child: Column(
                children: [
                  ListTile(
                    leading: Image.asset(AppAssets.drawer2),
                    title: Text(
                      AppStrings.sachinKumar,
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                    subtitle: Image.asset(AppAssets.premiumMember),
                  ),
                  Divider(
                    height: 1,
                    color: Colors.white24,
                    indent: 16,
                    endIndent: 16,
                  ),
                  Padding(
                    padding: EdgeInsets.all(12.0),
                    child: Row(
                      children: [
                        Image.asset(AppAssets.crown, height: 24),
                        SizedBox(width: 8),
                        Text(
                          AppStrings.badhaeHoAapPremium,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Container(
              // My profile
              width: 270,
              height: 420,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.black12, width: 0.4),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  drawerButton("My Profile", () {
                    Get.toNamed(Routes.userProfile);
                    print("object");
                  }),
                  drawerButton("Language", () {}),
                  drawerButton("Political Party", () {}),
                  drawerButton("State", () {}),
                  drawerButton("Training video", () {}),
                  drawerButton("Support", () {}),
                ],
              ),
            ),
            Container(
              width: 270,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.black12, width: 0.4),
              ),
              child: Row(
                children: [
                  drawerButton2("Invoice"),
                  drawerButton2("Policy"),
                ],
              ),
            ),
          ],
        ),
      ),
      body: Obx(
        () => Column(
          children: [
            Wrap(
              spacing: 7,
              children: [
                for (
                  int i = 0;
                  i <= (controller.homeButtonList.length - 1);
                  i++
                )
                  homeButton(i, controller.homeButtonList[i], () {
                    controller.selectedIndex.value = i;
                  }),
              ],
            ),
            Container(
              height: Get.height * 0.77,
              child: PageView.builder(
                scrollDirection: Axis.vertical,
                itemCount: controller.userData.length,
                itemBuilder: (BuildContext context, int index) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      // Text("Name : " + "${controller.userData[index].username}"),
                      // Text("Email : " + "${controller.userData[index].email}"),
                      Container(
                        height: Get.height * 0.4,
                        width: Get.width - 90,
                        // child: CachedNetworkImage(
                        //   height: Get.height * 0.4,
                        //   width: Get.width - 90,
                        //   fit: BoxFit.cover,
                        //   imageUrl: controller.userData[index].urlAvatar ?? "",
                        //   placeholder: (context, url) =>
                        //       CircularProgressIndicator(),
                        //   errorWidget: (context, url, error) => Icon(Icons.error),
                        // ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.white, width: 10),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.60),
                              spreadRadius: 4,
                              blurRadius: 10,
                              offset: Offset(4, 4),
                            ),
                          ],
                          image: DecorationImage(
                            image: CachedNetworkImageProvider(
                              controller.userData[index].urlAvatar ?? "",
                            ),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          FilledButton(
                            onPressed: () {
                              SharePlus.instance.share(
                                ShareParams(
                                  text:
                                      "${controller.userData[index].urlAvatar}",
                                ),
                              );
                            },
                            child: Row(
                              children: [
                                Image.asset(
                                  AppAssets.whatsapp,
                                  height: 25,
                                  width: 25,
                                ),
                                SizedBox(width: 10),
                                Text(AppStrings.share),
                              ],
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            ),
                            style: FilledButton.styleFrom(
                              backgroundColor: AppColours.appWidely,
                            ),
                          ),
                          OutlinedButton(
                            onPressed: () {},
                            child: Row(
                              children: [
                                Icon(
                                  Icons.file_download_outlined,
                                  color: Colors.black,
                                  size: 25,
                                ),
                                Text(
                                  AppStrings.download,
                                  style: TextStyle(color: Colors.black),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                              mainAxisSize: MainAxisSize.min,
                            ),
                          ),
                        ],
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget homeButton(int index, String buttonName, VoidCallback onPressed) {
    var isSelected = controller.selectedIndex.value == index;
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: isSelected == true
            ? AppColours.appWidely
            : Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      ),
      child: Text(
        buttonName,
        style: TextStyle(
          color: isSelected == true ? Colors.white : Colors.black,
        ),
      ),
    );
  }
}

Widget drawerButton(String buttonName, GestureTapCallback onTap) {
  return ListTile(
    onTap: onTap,
    leading: Image.asset(AppAssets.person),
    title: Text(buttonName, style: TextStyle(fontWeight: FontWeight.bold)),
    trailing: Icon(Icons.arrow_forward_ios),
  );
}

Widget drawerButton2(String buttonName) {
  return Expanded(
    child: ListTile(
      contentPadding: EdgeInsets.all(14),
      leading: Image.asset(AppAssets.person, height: 35),
      title: Text(
        buttonName,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          decoration: TextDecoration.underline,
        ),
      ),
    ),
  );
}
