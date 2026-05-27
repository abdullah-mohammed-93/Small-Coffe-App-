import 'package:app_test_1/core/constant/image_constant.dart';
import 'package:flutter/material.dart';

class MyHomeBanner extends StatelessWidget {
  const MyHomeBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150,
      child: Image.asset(MyAppImage.banner, fit: BoxFit.cover),
    );
  }
}