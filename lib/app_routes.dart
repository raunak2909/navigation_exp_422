import 'package:flutter/cupertino.dart';
import 'package:navigation_exp_422/detail_page.dart';
import 'package:navigation_exp_422/profile_page.dart';
import 'package:navigation_exp_422/setting_page.dart';
import 'package:navigation_exp_422/splash_page.dart';

import 'home_page.dart';

class AppRoutes{

  static const String splash_page = "/";
  static const String home_page = "/home";
  static const String profile_page = "/profile";
  static const String setting_page = "/settings";
  static const String detail_page = "/detail";


  static Map<String, WidgetBuilder> mRoutes = {
    AppRoutes.splash_page : (_) => SplashPage(),
    AppRoutes.home_page : (_) => HomePage(),
    AppRoutes.profile_page : (_) => ProfilePage(),
    AppRoutes.setting_page : (_) => SettingPage(),
    AppRoutes.detail_page : (_) => DetailPage(),
  };

}