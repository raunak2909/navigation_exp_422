import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:navigation_exp_422/app_routes.dart';
import 'package:navigation_exp_422/setting_page.dart';

class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('My Profile')),
      body: ListView(
        children: [
          ListTile(
            title: Row(
              children: [
                Icon(Icons.dark_mode),
                SizedBox(width: 11),
                Text('Dark mode'),
              ],
            ),
          ),
          ListTile(
            onTap: () {
              /*Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => SettingPage()),
              );*/

              Navigator.pushNamed(context, AppRoutes.setting_page);
            },
            title: Row(
              children: [
                Icon(Icons.settings),
                SizedBox(width: 11),
                Text('Settings'),
              ],
            ),
          ),
          ListTile(
            title: Row(
              children: [
                Icon(Icons.logout),
                SizedBox(width: 11),
                Text('Logout'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
