import 'package:flutter/material.dart';
import 'package:islamii/core/resources/assets_manager.dart';
import 'package:islamii/core/resources/colors_manager.dart';
import 'package:islamii/core/resources/prefs_manager.dart';
import 'package:islamii/core/routes_manager/routes_manager.dart';
import 'package:islamii/features/main_layout/quran/most_recent_suras.dart';
import 'package:islamii/features/main_layout/quran/sura_details.dart';
import 'package:islamii/models/sura_model.dart';

class MostRecentItem extends StatelessWidget {
  MostRecentItem({super.key,required this.sura,required this.recentKey});
  SuraModel sura;
  GlobalKey<MostRecentSurasState> recentKey=GlobalKey<MostRecentSurasState>();

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        PrefsManager.addSuraIndex("${sura.suraNum}");
        Navigator.pushNamed(context, RoutesManager.suraDetails,arguments: SuraDetailsArguments(sura: sura, mostRecentKey: recentKey));
      },
      child: Container(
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
                Text(sura.englishName,style: TextStyle(fontWeight:FontWeight.w700 ,fontSize:24 ,color:ColorsManager.black ),),
                Text(sura.arabicName,style: TextStyle(fontWeight:FontWeight.w700 ,fontSize:24 ,color:ColorsManager.black ),),
                Text("${sura.verses} Verses  ",style: TextStyle(fontWeight:FontWeight.w700 ,fontSize:14 ,color:ColorsManager.black ),),
              ],
            ),
            Image.asset(ImageManager.imgMostRecent)
          ],
        ),
      ),
    );
  }
}
