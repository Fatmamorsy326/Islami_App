import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islamii/core/extentions/context_extention.dart';
import 'package:islamii/core/resources/assets_manager.dart';
import 'package:islamii/features/main_layout/hadith/hadith_item.dart';
import 'package:islamii/models/hadith_model.dart';

class HadithTap extends StatefulWidget {
  const HadithTap({super.key});

  @override
  State<HadithTap> createState() => _HadithTapState();
}

class _HadithTapState extends State<HadithTap> {

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(top: 30,bottom: 20),
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(ImageManager.hadith_bg),alignment: Alignment.topCenter),

      ),
      child: Column(
        children: [
          Image.asset(ImageManager.islami_logo),
          SizedBox(height: 50,),
          CarouselSlider(
            options: CarouselOptions(height: context.getHeight*0.6,enlargeCenterPage: true,enlargeFactor: 0.2),
            items: List.generate(50, (index)=>index).map((i) {
              return Builder(
                builder: (BuildContext context) {
                  return  HadithItem(index: i+1);
                },
              );
            }).toList(),
          )
        ],
      ),
    );
  }
}
