import 'package:flutter/cupertino.dart';
import 'package:islamii/features/main_layout/main_layout.dart';
import 'package:islamii/features/main_layout/quran/sura_details.dart';
import 'package:islamii/features/splash/splash_screen.dart';

abstract class RoutesManager{
  static const String splash="/splash";
  static const String layout="/layout";
  static const String suraDetails="/suraDetails";


  static Map<String,WidgetBuilder> routes={
    splash: (context)=> SplashScreen(),
    layout:(context)=> mainLayout(),
    suraDetails:(context)=> SuraDetails(),
  };
}