import 'package:flutter/material.dart';
import '../../core/values/app_colours.dart';

Widget customButton(String buttonName,GestureTapCallback onTap){
  return InkWell(
    onTap: onTap,
    child: Container(
      height: 60,
      width: 325,
      decoration: BoxDecoration(
        color: AppColours.appWidely,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Center(
        child: Text(
          buttonName,
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    ),
  );
}