import 'package:app_test_1/core/constant/image_constant.dart';
import 'package:app_test_1/core/models/category_model.dart';
import 'package:app_test_1/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

class MyGenralButton extends StatelessWidget {
  final String name;
  final Function()? onPressed;
  const MyGenralButton({super.key, required this.name, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 55,
      width: 340,
      child: MaterialButton(
        color: MyAppColor.primaryColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        onPressed: onPressed,
        child: Text(
          "$name",
          style: MyTextStyle.normalTitleText(color: Colors.white),
        ),
      ),
    );
  }
}

class MyIconButton extends StatelessWidget {
  final String icon;
  final Function()? onTap;
  const MyIconButton({super.key, required this.icon, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        height: 52,
        width: 52,
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: MyAppColor.primaryColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Image.asset(icon, color: Colors.white, height: 20, width: 20),
      ),
    );
  }
}


class MyCategoryButton extends StatelessWidget {
  final bool isSelected;
  final Function() onTap;
  const MyCategoryButton({
    super.key,
    required this.category,
    required this.isSelected,
    required this.onTap,
  });

  final CategoryModel category;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        padding: EdgeInsets.all(5),
        decoration: BoxDecoration(
          color: isSelected
              ? MyAppColor.primaryColor
              : Color(0xffEDEDED).withAlpha(300),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Text(
          category.name,
          style: isSelected
              ? MyTextStyle.normalTitleText(color: Colors.white)
              : MyTextStyle.normalTitleText(size: 14),
        ),
      ),
    );
  }
}
