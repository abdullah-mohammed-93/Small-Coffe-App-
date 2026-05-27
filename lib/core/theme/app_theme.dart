import 'package:flutter/material.dart';

class MyAppColor {
  static Color primaryColor =  Color(0xFFC67C4E);
  static Color titleBlackText =  Color(0xFF242424);
  static Color subTitleText =  Color(0xFFA2A2A2);
  static Color iconBlack =  Color(0xFF2A2A2A);
  static Color dividerColor =  Color(0xFFF9F2ED);
}


class MyTextStyle {

  static TextStyle normalTitleText({Color? color, double? size}) {
    return TextStyle(
    fontSize: size ?? 16,
    color: color ?? MyAppColor.titleBlackText,
    fontWeight: FontWeight.bold,
    );
  }

  static TextStyle smallTitleText({Color? color, double? size}) {
    return TextStyle(
    fontSize: size ?? 16,
    color: color ?? MyAppColor.titleBlackText,
    fontWeight: FontWeight.bold,
    );
  }

  static TextStyle subTitleText({Color? color, double? size}) {
    return TextStyle(
    fontSize: size ?? 12,
    color: color ?? MyAppColor.subTitleText,
    );
  }
}

