import 'dart:convert';
import 'dart:developer';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:jai_bhim_again/modules/home/home_model.dart';

class HomeViewModel extends GetxController{

  @override
  void onInit() {
    super.onInit();
    fetchData();
  }


  var userData = <HomeModel>[].obs;

  String baseUrl = "https://raw.githubusercontent.com/JohannesMilke/futurebuilder_example/master/assets/users.json";

  void fetchData() async{

    final response = await http.get(Uri.parse(baseUrl));

    if(response.statusCode == 200){
      List<dynamic> rawList = jsonDecode(response.body);

      userData.value = rawList.map((e) => HomeModel.fromJson(e)).toList();

    }else{
      log("Error occurred${response.body}",name:"Error");
    }
  }


  RxInt selectedIndex = 1.obs;

  List homeButtonList = ["All","Good Morning", "Good Night", "Suvichar", "Quotes", "Birthday"];


}