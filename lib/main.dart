import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jai_bhim_again/routes/app_pages.dart';
import 'package:jai_bhim_again/routes/app_routes.dart';

void main() => runApp(MyApp());


class MyApp extends GetView{
  @override
  Widget build(BuildContext context) => GetMaterialApp(
    debugShowCheckedModeBanner: false,
    initialRoute: Routes.splash,
    getPages: AppPages.routes,
  );
}