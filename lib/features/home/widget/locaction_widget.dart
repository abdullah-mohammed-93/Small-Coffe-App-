import 'package:app_test_1/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

class LocactionWidget extends StatelessWidget {
  const LocactionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 60),
        Text("The Location", style: MyTextStyle.subTitleText()),
        SizedBox(height: 8),
        Text(
          "Tema , Sohag",
          style: MyTextStyle.smallTitleText(color: Colors.white),
        ),
      ],
    );
  }
}