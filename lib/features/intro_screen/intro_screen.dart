import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:islamii/core/resources/assets_manager.dart';
import 'package:islamii/core/resources/colors_manager.dart';
import 'package:islamii/core/routes_manager/routes_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  void _onIntroEnd(BuildContext context) async {
     final prefs = await SharedPreferences.getInstance();
     await prefs.setBool("seenOnboarding", true);
    Navigator.of(context).pushReplacementNamed(RoutesManager.splash);
  }

  @override
  Widget build(BuildContext context) {
    return IntroductionScreen(
      globalHeader: Align(
        alignment: Alignment.topCenter,
        child:  Image.asset(ImageManager.islami_logo),

      ),
      globalBackgroundColor: ColorsManager.black,
      next: Text("Next",style: TextStyle(fontWeight: FontWeight.w700,fontSize: 16,color: ColorsManager.gold),),
      done: Text("Finish",style: TextStyle(fontWeight: FontWeight.w700,fontSize: 16,color: ColorsManager.gold),),
      back: Text("Back",style: TextStyle(fontWeight: FontWeight.w700,fontSize: 16,color: ColorsManager.gold),),
      showBackButton: true,
      onDone: () {
        _onIntroEnd(context);
      },
      pages: [
        PageViewModel(
          titleWidget: Text("Welcome To Islmi App",style: TextStyle(color: ColorsManager.gold,fontSize:24 ,fontWeight: FontWeight.w700),),
          bodyWidget: Text("",style: TextStyle(color: ColorsManager.gold,fontSize:24 ,fontWeight: FontWeight.w700),),
          image: Image.asset(ImageManager.marhaba),
          decoration: PageDecoration(
            bodyFlex:1 ,
            imageFlex:8 ,
          )
        ),
        PageViewModel(
          titleWidget: Text("Welcome To Islami",style: TextStyle(color: ColorsManager.gold,fontSize:24 ,fontWeight: FontWeight.w700),),
          bodyWidget:Text("We Are Very Excited To Have You In Our Community",style: TextStyle(color: ColorsManager.gold,fontSize:24 ,fontWeight: FontWeight.w700),textAlign: TextAlign.center,) ,
          image: Image.asset(ImageManager.kobba),
            decoration: PageDecoration(
              bodyFlex:2 ,
              imageFlex:7 ,
            )
        ),
        PageViewModel(
            titleWidget: Text("Reading the Quran",style: TextStyle(color: ColorsManager.gold,fontSize:24 ,fontWeight: FontWeight.w700),),
            bodyWidget:Text("Read, and your Lord is the Most Generous",style: TextStyle(color: ColorsManager.gold,fontSize:24 ,fontWeight: FontWeight.w700),textAlign: TextAlign.center,) ,
            image: Image.asset(ImageManager.reading_quran),
            decoration: PageDecoration(
              bodyFlex:2 ,
              imageFlex:7 ,
            )
        ),
        PageViewModel(
            titleWidget: Text("Bearish",style: TextStyle(color: ColorsManager.gold,fontSize:24 ,fontWeight: FontWeight.w700),),
            bodyWidget:Text("Praise the name of your Lord, the Most High",style: TextStyle(color: ColorsManager.gold,fontSize:24 ,fontWeight: FontWeight.w700),textAlign: TextAlign.center,) ,
            image: Image.asset(ImageManager.bearish),
            decoration: PageDecoration(
              bodyFlex:2 ,
              imageFlex:7 ,
            )
        ),
        PageViewModel(
            titleWidget: Text("Holy Quran Radio",style: TextStyle(color: ColorsManager.gold,fontSize:24 ,fontWeight: FontWeight.w700),),
            bodyWidget:Text("You can listen to the Holy Quran Radio through the application for free and easily",style: TextStyle(color: ColorsManager.gold,fontSize:24 ,fontWeight: FontWeight.w700),textAlign: TextAlign.center,) ,
            image: Image.asset(ImageManager.radio),
            decoration: PageDecoration(
              bodyFlex:2 ,
              imageFlex:7 ,
            )
        ),
      ],
      dotsDecorator: DotsDecorator(
        activeColor: ColorsManager.gold,
        color: ColorsManager.grey,
        activeSize:Size(18, 7),
        activeShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(27)
        )
      ),
    );
  }
}
