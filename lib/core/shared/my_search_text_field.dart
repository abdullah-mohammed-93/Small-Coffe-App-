import 'package:app_test_1/core/constant/image_constant.dart';
import 'package:app_test_1/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

class MySearchTextField extends StatelessWidget {
  const MySearchTextField({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        prefix: Container(
          padding: EdgeInsets.all(16),
          child: Image.asset(
            MyAppIcons.search,
            height: 20,
            width: 20,
            color: MyAppColor.subTitleText,
          ),
        ),
        hint: Text(
          "Search coffee",
          style: MyTextStyle.subTitleText(size: 14),
        ),
        fillColor: MyAppColor.iconBlack,
        filled: true,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.transparent),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: MyAppColor.primaryColor),
        ),
      ),
    );
  }
}
