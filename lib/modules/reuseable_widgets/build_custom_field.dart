import 'package:flutter/material.dart';

Widget buildCustomField({
  required String hintText,
  String? labelText,
  Widget? prefixWidget,
  Widget? suffixWidget,
  TextEditingController? controller,
  TextInputType? keyboardType,
  int maxLines = 1,
  int? maxLength,
}) {
  return SizedBox(
    width: 310,
    child: TextField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      maxLength: maxLength,
      decoration: InputDecoration(
        hintText: hintText,
        labelText: labelText ?? hintText,
        labelStyle: TextStyle(color: Colors.black87),
        alignLabelWithHint: maxLines > 1,
        hintStyle: TextStyle(color: Colors.grey),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.black12, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey, width: 2),
        ),
        prefixIcon: prefixWidget,
        prefixIconConstraints: prefixWidget != null
            ? BoxConstraints(maxHeight: 30)
            : null,
        suffixIcon: suffixWidget != null
            ? Padding(padding: EdgeInsets.only(right: 7), child: suffixWidget)
            : null,
        suffixIconConstraints: suffixWidget != null
            ? BoxConstraints(maxHeight: 30)
            : null,
      ),
    ),
  );
}