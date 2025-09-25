import 'package:flutter/material.dart';
import 'package:islamii/core/resources/colors_manager.dart';
import 'package:islamii/core/routes_manager/routes_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  final prefs =await SharedPreferences.getInstance();
  final seenOnBoarding=prefs.getBool("seenOnboarding") ?? false;
  runApp(IslamiApp(seenOnboarding: seenOnBoarding));
}
class IslamiApp extends StatelessWidget {
  final bool seenOnboarding;
  IslamiApp({super.key,required this.seenOnboarding});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        bottomNavigationBarTheme: BottomNavigationBarThemeData(
          backgroundColor: ColorsManager.gold,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: ColorsManager.white,
          unselectedItemColor: ColorsManager.black,
          showSelectedLabels: true,
          showUnselectedLabels: false,
        )
      ),
      darkTheme: ThemeData(
          bottomNavigationBarTheme: BottomNavigationBarThemeData(
            backgroundColor: ColorsManager.gold,
            type: BottomNavigationBarType.fixed,
            selectedItemColor: ColorsManager.black,
            unselectedItemColor: ColorsManager.black,
            showSelectedLabels: true,
            showUnselectedLabels: false,
          )
      ),
      themeMode: ThemeMode.light,
      debugShowCheckedModeBanner: false,
      routes: RoutesManager.routes,
      initialRoute:seenOnboarding?RoutesManager.splash :RoutesManager.introPage ,
    );
  }
}
