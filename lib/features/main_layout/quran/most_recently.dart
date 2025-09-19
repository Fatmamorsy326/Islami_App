import 'package:flutter/material.dart';
import 'package:islamii/core/resources/assets_manager.dart';
import 'package:islamii/core/resources/colors_manager.dart';

class MostRecently extends StatelessWidget {
  const MostRecently({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: ColorsManager.gold,
      ),
      padding: EdgeInsets.symmetric(horizontal:17 ,vertical:12 ),
      child: Row(
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Text("Al-Anbiya",style: TextStyle(fontWeight:FontWeight.w700 ,fontSize:24 ,color:ColorsManager.black ),),
              Text("الأنبياء",style: TextStyle(fontWeight:FontWeight.w700 ,fontSize:24 ,color:ColorsManager.black ),),
              Text("A112 Verses  ",style: TextStyle(fontWeight:FontWeight.w700 ,fontSize:14 ,color:ColorsManager.black ),),
            ],
          ),
          Image.asset(ImageManager.imgMostRecent)
        ],
      ),
    );
  }
}
