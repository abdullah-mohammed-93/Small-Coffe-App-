import 'package:app_test_1/features/home/views/welocme_view_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        fontFamily: "Sora",
      ),
     // debugShowCheckedModeBanner: false,
      home: WelocmeViewPage(),
    );
  }
}
