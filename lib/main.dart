import 'package:flutter/material.dart';
import 'package:navigation_exp_422/app_routes.dart';
import 'package:navigation_exp_422/home_page.dart';
import 'package:navigation_exp_422/profile_page.dart';
import 'package:navigation_exp_422/setting_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      //home: HomePage(),
      initialRoute: AppRoutes.splash_page,
      routes: AppRoutes.mRoutes
    );
  }
}

