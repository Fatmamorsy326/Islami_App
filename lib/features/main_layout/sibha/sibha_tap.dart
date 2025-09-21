import 'package:flutter/material.dart';
import 'package:islamii/core/resources/assets_manager.dart';
import 'package:islamii/core/resources/colors_manager.dart';
class SibhaTap extends StatelessWidget {
  const SibhaTap({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 30),
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(ImageManager.sibha_bg),fit: BoxFit.fill),
      ),
      child: Column(
        children: [
          Image.asset(ImageManager.islami_logo),
          SizedBox(height: 16,),
          Text("سَبِّحِ اسْمَ رَبِّكَ الأعلى",style: TextStyle(fontSize:36 ,fontWeight: FontWeight.w700,color: ColorsManager.white),),
          Text("سَبِّحِ اسْمَ رَبِّكَ الأعلى",style: TextStyle(fontSize:20 ,fontWeight: FontWeight.w700,color: ColorsManager.white),),
        ],
      ),
    );
  }
}
