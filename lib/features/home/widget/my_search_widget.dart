import 'package:app_test_1/core/constant/image_constant.dart';
import 'package:app_test_1/core/shared/buttons.dart';
import 'package:app_test_1/core/shared/my_search_text_field.dart';
import 'package:flutter/material.dart';

class MySearchWidget extends StatelessWidget {
  const MySearchWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: MySearchTextField(),
        ),
        SizedBox(width: 16),
        MyIconButton(icon: MyAppIcons.filter, onTap: () {}),
      ],
    );
  }
}

