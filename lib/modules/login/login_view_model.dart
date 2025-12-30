import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class LoginViewModel extends GetxController{


  final mobileNoFormKey = GlobalKey<FormState>();

  final mobileNo = TextEditingController().obs;

}