import 'package:flutter/cupertino.dart';
import 'package:islamii/features/intro_screen/intro_screen.dart';
import 'package:islamii/features/main_layout/main_layout.dart';
import 'package:islamii/features/main_layout/quran/sura_details.dart';
import 'package:islamii/features/splash/splash_screen.dart';

abstract class RoutesManager{
  static const String splash="/splash";
  static const String layout="/layout";
  static const String suraDetails="/suraDetails";
  static const String introPage="/introPage";


  static Map<String,WidgetBuilder> routes={
    splash: (context)=> SplashScreen(),
    layout:(context)=> mainLayout(),
    suraDetails:(context)=> SuraDetails(),
    introPage:(context)=> IntroScreen(),
  };
}