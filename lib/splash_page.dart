import 'dart:async';

import 'package:flutter/material.dart';
import 'package:navigation_exp_422/app_routes.dart';

class SplashPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {

    Timer(Duration(seconds: 4), (){
      Navigator.pushReplacementNamed(context, AppRoutes.home_page);
    });

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FlutterLogo(size: 200),
            SizedBox(height: 11),
            Text(
              'Walcano',
              style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
