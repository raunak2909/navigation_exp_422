import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SettingPage extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Positioned(
            top: 70,
              left: 20,
              child: IconButton(onPressed: (){
                if(Navigator.canPop(context)){
                  Navigator.pop(context);
                }
              }, icon: Icon(Icons.arrow_back_ios, color: Colors.white,))),
          Center(
            child: Icon(Icons.settings, color: Colors.white12, size: 200,),
          ),
        ],
      ),
    );
  }
}