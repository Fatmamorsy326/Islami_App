import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islamii/core/resources/colors_manager.dart';
import 'package:islamii/models/hadith_model.dart';

import '../../../core/resources/assets_manager.dart';

class HadithItem extends StatefulWidget {
  int index;
  HadithItem({super.key,required this.index});

  @override
  State<HadithItem> createState() => _HadithItemState();
}

class _HadithItemState extends State<HadithItem> {
  HadithModel? hadith;
  Future<void> LoadHadithContent(int index) async {
    String path="assets/Hadeeth/h$index.txt";
    String fullContent=await rootBundle.loadString(path);
    List<String> lines=fullContent.trim().split("\n");
    String hadithName=lines[0];
    lines.remove(0);
    hadith=HadithModel(content: lines.join(), name: hadithName);
    setState(() {

    });
  }
  @override
  void initState() {
    // TODO: implement initState
    LoadHadithContent(widget.index);
  }
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          padding: EdgeInsets.only(top: 12, left: 12,right: 12,bottom: 50),
          decoration: BoxDecoration(
            image: DecorationImage(image: AssetImage(ImageManager.hadithCard_bg)),
            color: ColorsManager.gold,
            borderRadius: BorderRadius.circular(20)
          ),
          child: Column(
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Image.asset(ImageManager.leftCorner,color: ColorsManager.black,),
                      Image.asset(ImageManager.rightCorner,color: ColorsManager.black,)
                    ],
                  ),
                  Text(hadith?.name ?? "",style: TextStyle(fontSize: 24,fontWeight: FontWeight.w700),),
                ],
              ),

              Expanded(
                child: SingleChildScrollView(
                  child: hadith != null? Text(hadith!.content,style: TextStyle(fontWeight:FontWeight.w700 , fontSize: 16),textAlign: TextAlign.center,):
                  CircularProgressIndicator(color: ColorsManager.black,) ,
                ),
              )

            ],
          ),
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child:Image.asset(ImageManager.bottomDecoration,fit: BoxFit.fill,color: ColorsManager.black,),
        ),
      ],
    );
  }
}
