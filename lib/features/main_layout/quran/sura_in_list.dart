import 'package:flutter/material.dart';
import 'package:islamii/core/resources/assets_manager.dart';
import 'package:islamii/core/resources/colors_manager.dart';
import 'package:islamii/core/resources/prefs_manager.dart';
import 'package:islamii/core/routes_manager/routes_manager.dart';
import 'package:islamii/features/main_layout/quran/most_recent_suras.dart';
import 'package:islamii/features/main_layout/quran/sura_details.dart';
import 'package:islamii/models/sura_model.dart';

class SuraInList extends StatelessWidget {
  SuraModel sura;
  GlobalKey<MostRecentSurasState> mostRecentKey;
  SuraInList({super.key,required this.sura,required this.mostRecentKey});


  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => {
        PrefsManager.addSuraIndex("${sura.suraNum}"),
        Navigator.pushNamed(context, RoutesManager.suraDetails,arguments: SuraDetailsArguments(sura: sura, mostRecentKey: mostRecentKey))
      },
      child: Row(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Image.asset(ImageManager.frameNumber),
              Text("${sura.suraNum}",style: TextStyle(color:ColorsManager.white ,fontSize:20 ,fontWeight:FontWeight.w700 ,),)
            ],
          ),
          SizedBox(
            width: 24,
          ),
          Column(
            children: [
              Text(sura.englishName,style: TextStyle(color:ColorsManager.white ,fontSize:20 ,fontWeight:FontWeight.w700 ,),),
              Text("${sura.verses} verses",style: TextStyle(color:ColorsManager.white ,fontSize:14 ,fontWeight:FontWeight.w700 ,),)

            ],
          ),
          Spacer(),
          Text(sura.arabicName,style: TextStyle(color:ColorsManager.white ,fontSize:20 ,fontWeight:FontWeight.w700 ,),)

        ],
      ),
    );
  }
}
