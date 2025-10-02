import 'package:flutter/material.dart';
import 'package:islamii/core/extentions/context_extention.dart';
import 'package:islamii/core/resources/colors_manager.dart';
import 'package:islamii/core/resources/prefs_manager.dart';
import 'package:islamii/features/main_layout/quran/most_recent_item.dart';
import 'package:islamii/models/sura_model.dart';

class MostRecentSuras extends StatefulWidget {
  const MostRecentSuras({super.key});

  @override
  State<MostRecentSuras> createState() => MostRecentSurasState();
}

class MostRecentSurasState extends State<MostRecentSuras> {
  List<SuraModel> mostRecentSuras=[];
  void fetchRecentSuras()async{
    mostRecentSuras=await PrefsManager.getMostRecentSuras();
    setState(() {

    });
  }
  @override
  void initState() {
    // TODO: implement initState
    fetchRecentSuras();
  }
  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: mostRecentSuras.isNotEmpty,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Most Recently ",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: ColorsManager.ofWhite,
            ),
          ),
          SizedBox(height: 10),
          SizedBox(
            height: context.getHeight * 0.174,
            child: ListView.separated(
              separatorBuilder: (context, index) => SizedBox(width: 10),
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) => MostRecentItem(sura: mostRecentSuras[mostRecentSuras.length-1-index],recentKey: widget.key as GlobalKey<MostRecentSurasState>,),
              itemCount: mostRecentSuras.length,
            ),
          ),
        ],
      ),
    );
  }
}
