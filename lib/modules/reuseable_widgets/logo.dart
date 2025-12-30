import 'package:flutter/material.dart';
import '../../core/values/app_assets.dart';

// logo

Widget logo(double height,double width){
  return
    Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(width: 3, color: Colors.white),
        gradient: LinearGradient(
          colors: [Color(0xFF064992), Color(0xFF002B60)],
          begin: Alignment.topRight,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 1,
            // spreadRadius: 1,
            offset: Offset(1, 3),
          ),
        ],

      ),
      child: Center(
        child: ClipOval(
          child: Padding(
            padding: const EdgeInsets.all(
              8, // resize image (increase to make smaller)
            ),
            child: Image.asset(
              AppAssets.logo,
              fit: BoxFit.contain,
            ),
          ),
        ),
      ),
    );
}