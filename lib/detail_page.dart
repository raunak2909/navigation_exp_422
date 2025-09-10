import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget{
  String selectedUrl = "";



  @override
  Widget build(BuildContext context) {

    //if(ModalRoute.of(context)!=null) {
      selectedUrl = ModalRoute
          .of(context)!
          .settings
          .arguments as String;
    //}
    return Scaffold(
      body: Stack(
        children: [
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(image: NetworkImage(selectedUrl), fit: BoxFit.cover)
            ),
          ),
          Positioned(
              top: 70,
              left: 20,
              child: IconButton(onPressed: (){
                if(Navigator.canPop(context)){
                  Navigator.pop(context);
                }
              }, icon: Icon(Icons.arrow_back_ios, color: Colors.white,))),
        ],
      ),
    );
  }
}