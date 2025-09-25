import 'package:flutter/material.dart';
import 'package:islamii/core/resources/assets_manager.dart';
import 'package:islamii/core/resources/colors_manager.dart';
class SibhaTap extends StatefulWidget {
  const SibhaTap({super.key});

  @override
  State<SibhaTap> createState() => _SibhaTapState();
}

class _SibhaTapState extends State<SibhaTap> {
  List<String> Tasbeh=["سبحان الله","أسْتَغْفِرُ اللهَ وَأتُوبُ إلَيْهِ","الحمد لله","لا اله الا الله","الله اكبر","لا حول ولا قوه الا بالله","حسبي الله","اللهم اجرني من النار"];
  int currentTasbeh=0;
  double turns = 0.0;
  int counter=0;
  void _changeRotation() {
    if(counter==33){
      counter=1;
      if(currentTasbeh==Tasbeh.length-1){
        currentTasbeh=0;
      }else{
        currentTasbeh++;
      }
    }else{
      counter++;
    }
    setState(() => turns += 1.0 / 33.0);
  }
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      // padding: EdgeInsets.symmetric(vertical: 30),
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(ImageManager.sibha_bg),fit: BoxFit.fill),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Image.asset(ImageManager.islami_logo),
          Text("سَبِّحِ اسْمَ رَبِّكَ الأعلى",style: TextStyle(fontSize:36 ,fontWeight: FontWeight.w700,color: ColorsManager.white),),
          Column(
            children: [
              Image.asset(ImageManager.head_of_sibha,color: ColorsManager.gold,),
              Stack(
                alignment: Alignment.center,
                children: [
                  AnimatedRotation(
                    turns: turns,
                    duration: const Duration(milliseconds: 300),
                    child: Image.asset(ImageManager.sibha_body),
                  ),
                  InkWell(
                    child: Column(
                      children: [
                        Text(Tasbeh[currentTasbeh],style: TextStyle(fontSize:36 ,fontWeight: FontWeight.w700,color: ColorsManager.white),),
                        Text("$counter",style: TextStyle(fontSize:36 ,fontWeight: FontWeight.w700,color: ColorsManager.white),),
                      ],
                    ),
                    onTap: () {
                      _changeRotation();
                    },
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
