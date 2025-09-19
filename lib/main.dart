import 'package:flutter/material.dart';
import 'package:islamii/core/resources/colors_manager.dart';
import 'package:islamii/core/routes_manager/routes_manager.dart';

void main() {
  runApp(IslamiApp());
}
class IslamiApp extends StatelessWidget {
  const IslamiApp({super.key});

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
      initialRoute:RoutesManager.splash ,
    );
  }
}
