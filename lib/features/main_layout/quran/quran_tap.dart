import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:islamii/core/extentions/context_extention.dart';
import 'package:islamii/core/resources/assets_manager.dart';
import 'package:islamii/core/resources/colors_manager.dart';
import 'package:islamii/features/main_layout/quran/most_recently.dart';
import 'package:islamii/features/main_layout/quran/sura_in_list.dart';
import 'package:islamii/models/sura_model.dart';

class QuranTap extends StatefulWidget {
  const QuranTap({super.key});

  @override
  State<QuranTap> createState() => _QuranTapState();
}

class _QuranTapState extends State<QuranTap> {
  List<SuraModel> filterdSuras=SuraModel.suras;
  void searchOnSura(String value) {
    filterdSuras=SuraModel.suras.where((sura) => sura.englishName.toLowerCase().contains(value.toLowerCase()) ||sura.arabicName.contains(value)).toList();
    setState(() {

    });
  }
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.asset(
          ImageManager.quranBg,
          width: double.infinity,
          fit: BoxFit.fill,
        ),
        Container(
          height: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                ColorsManager.brown.withOpacity(0.7),
                ColorsManager.brown,
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.only(top: 75),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(ImageManager.mosque),
                    ),
                  ),
                  child: Image.asset(ImageManager.islami),
                ),
                TextField(
                  onChanged:  (value) =>searchOnSura(value) ,
                  cursorColor: ColorsManager.gold,
                  style: TextStyle(
                    color: ColorsManager.ofWhite,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                  decoration: InputDecoration(
                    fillColor: ColorsManager.brown.withOpacity(0.7),
                    filled: true,
                    hintText: "Sura Name",
                    hintStyle: TextStyle(
                      color: ColorsManager.ofWhite,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                    prefixIcon: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 15),
                      child: SvgPicture.asset(
                        IconsManager.quran,
                        color: ColorsManager.gold,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                        color: ColorsManager.gold,
                        width: 1,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                        color: ColorsManager.gold,
                        width: 1,
                      ),
                    ),
                    disabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                        color: ColorsManager.gold,
                        width: 1,
                      ),
                    ),
                    contentPadding: EdgeInsets.all(14),
                  ),
                ),
                SizedBox(height: 20),
                Text(
                  "Most Recently ",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: ColorsManager.ofWhite,
                  ),
                ),
                SizedBox(height: 10),
                SizedBox(
                  height: context.getHeight * 0.174,
                  child: ListView.separated(
                    separatorBuilder: (context, index) => SizedBox(width: 10),
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) => MostRecently(),
                    itemCount: 10,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  "Suras List",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: ColorsManager.ofWhite,
                  ),
                ),
                SizedBox(height: 10),
                ListView.separated(
                  physics: NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  padding: EdgeInsets.all(0),
                  itemBuilder: (context, index) => SuraInList(sura: filterdSuras[index],),
                  separatorBuilder: (context, index) => Divider(
                    indent: context.getWidth * 0.148,
                    endIndent: context.getWidth * 0.148,
                    thickness: 1,
                  ),
                  itemCount: filterdSuras.length,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}


