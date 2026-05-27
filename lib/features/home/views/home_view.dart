import 'package:app_test_1/core/constant/image_constant.dart';
import 'package:app_test_1/core/models/category_model.dart';
import 'package:app_test_1/core/shared/buttons.dart';
import 'package:app_test_1/core/theme/app_theme.dart';
import 'package:app_test_1/features/home/data/home_data_soruce.dart';
import 'package:app_test_1/features/home/widget/home_back_ground.dart';
import 'package:app_test_1/features/home/widget/locaction_widget.dart';
import 'package:app_test_1/features/home/widget/my_home_banner.dart';
import 'package:app_test_1/features/home/widget/my_search_widget.dart';
import 'package:flutter/material.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final HomeDataSoruce homeDataSoruce = HomeDataSoruce();
  int selectedCategory = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          HomeBackGround(),
          // -- content
          Container(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // -- locaction widget
                LocactionWidget(),

                SizedBox(height: 24),

                // -- search widget
                MySearchWidget(),

                SizedBox(height: 24),
                // -- Banner widget
                MyHomeBanner(),
                // -- category list
                SizedBox(height: 24),
                SizedBox(
                  height: 35,
                  child: ListView.separated(
                    separatorBuilder: (context, index) {
                      return SizedBox(width: 16);
                    },
                    scrollDirection: Axis.horizontal,
                    itemCount: homeDataSoruce.categories.length,
                    itemBuilder: (context, index) {
                      final category = homeDataSoruce.categories[index];
                      return MyCategoryButton(
                        isSelected: category.id == selectedCategory,
                        onTap: () {
                          setState(() {
                            selectedCategory = category.id;
                          });
                        },
                        category: category,
                      );
                    },
                  ),
                ),

                // -- products list
                SizedBox(height: 24),
                Expanded(
                  child: GridView.builder(
                    itemCount: homeDataSoruce.products.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 1 / 2,
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 16,
                    ),
                    itemBuilder: (context, index) {
                      final prodcuts = homeDataSoruce.products[index];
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
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
