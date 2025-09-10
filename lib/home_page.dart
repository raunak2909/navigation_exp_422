import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:navigation_exp_422/app_routes.dart';
import 'package:navigation_exp_422/detail_page.dart';
import 'package:navigation_exp_422/profile_page.dart';
import 'package:navigation_exp_422/setting_page.dart';

class HomePage extends StatelessWidget {

  List<String> mWallpaperUrl = [
    "https://images.pexels.com/photos/842711/pexels-photo-842711.jpeg?_gl=1*1o03htk*_ga*MjkyNTA0ODU2LjE3MDkyODkyMjI.*_ga_8JE65Q40S6*czE3NTczNDM5MjQkbzM1JGcxJHQxNzU3MzQzOTI5JGo1NSRsMCRoMA..",
    "https://images.pexels.com/photos/1213447/pexels-photo-1213447.jpeg?_gl=1*k8y81v*_ga*MjkyNTA0ODU2LjE3MDkyODkyMjI.*_ga_8JE65Q40S6*czE3NTczNDM5MjQkbzM1JGcxJHQxNzU3MzQ0MDU1JGo0NiRsMCRoMA..",
    "https://images.pexels.com/photos/325044/pexels-photo-325044.jpeg?_gl=1*1y1qa1y*_ga*MjkyNTA0ODU2LjE3MDkyODkyMjI.*_ga_8JE65Q40S6*czE3NTczNDM5MjQkbzM1JGcxJHQxNzU3MzQ0MTU3JGo2MCRsMCRoMA..",
    "https://images.pexels.com/photos/807598/pexels-photo-807598.jpeg?_gl=1*xjzr8c*_ga*MjkyNTA0ODU2LjE3MDkyODkyMjI.*_ga_8JE65Q40S6*czE3NTczNDM5MjQkbzM1JGcxJHQxNzU3MzQ0MTc0JGo0MyRsMCRoMA..",
    "https://images.pexels.com/photos/1229042/pexels-photo-1229042.jpeg?_gl=1*1q85g6g*_ga*MjkyNTA0ODU2LjE3MDkyODkyMjI.*_ga_8JE65Q40S6*czE3NTczNDM5MjQkbzM1JGcxJHQxNzU3MzQ0MTk2JGoyMSRsMCRoMA..",
    "https://images.pexels.com/photos/691668/pexels-photo-691668.jpeg?_gl=1*1ybylyp*_ga*MjkyNTA0ODU2LjE3MDkyODkyMjI.*_ga_8JE65Q40S6*czE3NTczNDM5MjQkbzM1JGcxJHQxNzU3MzQ0MjE0JGozJGwwJGgw",
    "https://images.pexels.com/photos/1183099/pexels-photo-1183099.jpeg?_gl=1*1ybylyp*_ga*MjkyNTA0ODU2LjE3MDkyODkyMjI.*_ga_8JE65Q40S6*czE3NTczNDM5MjQkbzM1JGcxJHQxNzU3MzQ0MjE0JGozJGwwJGgw",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        leading: InkWell(
          onTap: () {
            /*Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) {
                  return ProfilePage();
                },
              ),
            );*/

            Navigator.pushNamed(context, AppRoutes.profile_page);
          },
          child: Container(
            margin: EdgeInsets.all(5),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              image: DecorationImage(
                image: NetworkImage(
                  "https://m.media-amazon.com/images/M/MV5BMmU1YWU1NmMtMjAyMi00MjFiLWFmZmUtOTc1ZjI5ODkxYmQyXkEyXkFqcGc@._V1_FMjpg_UX1000_.jpg",
                ),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
        title: Text('Home'),
      ),
      body: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 9/16
        ),
        itemCount: mWallpaperUrl.length,
        itemBuilder: (_, index){
          return InkWell(
            onTap: (){
              ///Navigator.push(context, MaterialPageRoute(builder: (context) => DetailPage(selectedUrl: mWallpaperUrl[index],),));
              Navigator.pushNamed(
                  context,
                  AppRoutes.detail_page,
                  arguments: mWallpaperUrl[index]);
            },
            child: Card(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(11),
                  image: DecorationImage(image: NetworkImage(mWallpaperUrl[index]), fit: BoxFit.cover)
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
