import 'package:app_test_1/core/constant/image_constant.dart';
import 'package:app_test_1/core/models/proudects_model.dart';
import 'package:app_test_1/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

class MyProductsItem extends StatelessWidget {
  const MyProductsItem({
    super.key,
    required this.prodcuts,
  });

  final ProudctsModel prodcuts;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150,
      padding: EdgeInsets.all(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(prodcuts.image),
          ),
          SizedBox(height: 2),
          Text(
            prodcuts.name,
            style: MyTextStyle.normalTitleText(),
          ),
          SizedBox(height: 2),
    
          Text(
            prodcuts.type,
            style: MyTextStyle.normalTitleText(),
          ),
          SizedBox(height: 2),
          Row(
            children: [
              Text(
                prodcuts.price.toString(),
                style: MyTextStyle.normalTitleText(),
              ),
              Spacer(),
              IconButton(
                onPressed: () {},
                icon: Image.asset(
                  MyAppIcons.plus,
                  width: 33,
                  height: 33,
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
        ],
      ),
    );
  }
}
