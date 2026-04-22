import 'package:flutter/material.dart';
import 'package:grocery_app/cart.dart';
import 'package:grocery_app/intro_page.dart';
import 'package:grocery_app/item_detiels.dart';
import 'package:grocery_app/items_page.dart';
import 'package:grocery_app/login_page.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:grocery_app/splash.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844), // حجم الشاشة اللي صممت عليه UI
      minTextAdapt: true, // لتعديل الخطوط تلقائيًا حسب حجم الشاشة
      builder: (context, child) {
        return MaterialApp(debugShowCheckedModeBanner: false, home: LoginPage());
      },
    );
  }
}
