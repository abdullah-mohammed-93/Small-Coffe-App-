import 'package:app_test_1/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

class HomeBackGround extends StatelessWidget {
  const HomeBackGround({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Expanded(child: Container(color: MyAppColor.titleBlackText)),
          Expanded(flex: 2, child: Container()),
        ],
      ),
    );
  }
}


