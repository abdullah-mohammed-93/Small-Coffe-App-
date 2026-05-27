import 'package:app_test_1/core/constant/image_constant.dart';
import 'package:app_test_1/core/shared/buttons.dart';
import 'package:app_test_1/core/theme/app_theme.dart';
import 'package:app_test_1/features/home/views/home_view.dart';
import 'package:flutter/material.dart';

class WelocmeViewPage extends StatefulWidget {
  const WelocmeViewPage({super.key});

  @override
  State<WelocmeViewPage> createState() => _WelocmeViewPageState();
}

class _WelocmeViewPageState extends State<WelocmeViewPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            child: Column(
              children: [
                Expanded(
                  flex: 2,
                  child: Container(
                    width: double.infinity,
                    child: Image.asset(MyAppImage.welcome, fit: BoxFit.cover),
                  ),
                ),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(color: Colors.black),
                  ),
                ),
              ],
            ),
          ),

          Container(
            child: Column(
              children: [
                Expanded(flex: 9, child: Container()),
                Expanded(
                  flex: 6,
                  child: Container(
                    padding: EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black,
                          Colors.black,
                        ],
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Fall in Love with \nCoffee in Blissful Delight!',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 16),
                        Text(
                          'Welcome to our cozy coffee corner, where every cup is a delightful for you.',
                          style: TextStyle(
                            color: MyAppColor.subTitleText,
                            fontSize: 14,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 24),
                        MyGenralButton(
                          name: 'Get Started',
                          onPressed: () {
                            Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(
                                builder: (context) => HomeView(),
                              ),
                              (context) => false,
                            );
                          },
                        ),
                      ],
                    ),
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
