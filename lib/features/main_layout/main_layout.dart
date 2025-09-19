import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:islamii/core/resources/assets_manager.dart';
import 'package:islamii/core/resources/colors_manager.dart';
import 'package:islamii/features/main_layout/hadith/hadith_tap.dart';
import 'package:islamii/features/main_layout/quran/quran_tap.dart';
import 'package:islamii/features/main_layout/radio/radio_tap.dart';
import 'package:islamii/features/main_layout/sibha/sibha_tap.dart';
import 'package:islamii/features/main_layout/time/time_tap.dart';

class mainLayout extends StatefulWidget {
  const mainLayout({super.key});

  @override
  State<mainLayout> createState() => _mainLayoutState();
}

class _mainLayoutState extends State<mainLayout> {
  List<Widget> taps=[
    QuranTap(),
    HadithTap(),
    SibhaTap(),
    TimeTap(),
    RadioTap(),
  ];
  int CurrentIndex=0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.black,
      body: taps[CurrentIndex] ,
      bottomNavigationBar:_bottomNavigationBar(),
    );
  }


  BottomNavigationBar _bottomNavigationBar(){
    return BottomNavigationBar(
        onTap: (value) {
          _onTap(value);
        },
        currentIndex: CurrentIndex,
        items: [
          BottomNavigationBarItem(icon: _buildIcon(isSelected: CurrentIndex==0,icon: IconsManager.quran),label:"Quran",),
          BottomNavigationBarItem(icon: _buildIcon(isSelected: CurrentIndex==1,icon: IconsManager.hadith), label: "Hadith",),
          BottomNavigationBarItem(icon: _buildIcon(isSelected: CurrentIndex==2,icon: IconsManager.sibha),label: "Sibha",),
          BottomNavigationBarItem(icon: _buildIcon(isSelected: CurrentIndex==3,icon: IconsManager.radio),label: "Radio",),
          BottomNavigationBarItem(icon: _buildIcon(isSelected: CurrentIndex==4,icon: IconsManager.time), label: "Time",),
        ]);
  }

  void _onTap(index){
    setState(() {
      CurrentIndex=index;
    });
  }

  Widget _buildIcon({required bool isSelected,required String icon}){
    return isSelected ?Container(
      padding: EdgeInsets.symmetric(vertical: 6,horizontal: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        color: ColorsManager.black.withOpacity(0.6),
      ),
      child: SvgPicture.asset(icon,color: ColorsManager.white,),
    ):Container(
        padding: EdgeInsets.symmetric(vertical: 6,horizontal: 20),
        child: SvgPicture.asset(icon),
    );
  }

}
