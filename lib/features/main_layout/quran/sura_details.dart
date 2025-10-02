import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islamii/core/resources/assets_manager.dart';
import 'package:islamii/core/resources/colors_manager.dart';
import 'package:islamii/models/sura_model.dart';

import 'most_recent_suras.dart';

class SuraDetails extends StatefulWidget {
  const SuraDetails({super.key});

  @override
  State<SuraDetails> createState() => _SuraDetailsState();
}

class _SuraDetailsState extends State<SuraDetails> {
  late SuraDetailsArguments suraArguments;
  String suraContent="";
  @override
  void didChangeDependencies() {
    // TODO: implement didChangeDependencies
    super.didChangeDependencies();
    suraArguments=ModalRoute.of(context)?.settings.arguments as SuraDetailsArguments;
    loadSuraContent(suraArguments);
  }
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    suraArguments.mostRecentKey.currentState?.fetchRecentSuras();
  }
  Future<void> loadSuraContent(SuraDetailsArguments suraArguments) async {
    String path="assets/Suras/${suraArguments.sura.suraNum}.txt";
    String content=  await rootBundle.loadString(path);
    // await Future.delayed(Duration(seconds: 1));
    List<String> lines=content.trim().split("\n");
    for(int i=0;i<lines.length;i++){
      lines[i]+="[${i+1}]";
    }
    suraContent=lines.join();
    setState(() {
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.black,
      appBar: AppBar(
        leading:IconButton(onPressed: () => {
          Navigator.pop(context),
        }, icon: Icon(Icons.arrow_back,color: ColorsManager.gold,)),
        title:  Text(suraArguments.sura.englishName,style: TextStyle(fontWeight: FontWeight.w700,fontSize: 20,color: ColorsManager.gold,),),
        backgroundColor: Colors.transparent,
        centerTitle: true,

      ),
      body: Stack(
        children: [
          Align(
            alignment: Alignment.bottomCenter,
              child: Image.asset(ImageManager.bottomDecoration,fit: BoxFit.fill,width: double.infinity,),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Image.asset(ImageManager.leftCorner),
                      Text(suraArguments.sura.arabicName,style: TextStyle(fontWeight: FontWeight.w700,fontSize: 20,color: ColorsManager.gold,),),
                      Image.asset(ImageManager.rightCorner)
                    ],
                  ),
                  suraContent.isNotEmpty?
                  Text(suraContent,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20,color: ColorsManager.gold,height: 2.5,letterSpacing: 0),textAlign: TextAlign.justify,textDirection: TextDirection.rtl,):
                  Center(child: CircularProgressIndicator(color: ColorsManager.gold,)),

                ],
              ),
            ),
          ),
        ],
      )
    );
  }
}
class SuraDetailsArguments{
  SuraModel sura;
  GlobalKey<MostRecentSurasState> mostRecentKey;
  SuraDetailsArguments({required this.sura, required this.mostRecentKey});


}