import 'package:islamii/models/sura_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PrefsManager {
  static Future<void> addSuraIndex(String suraIndex) async {
    SharedPreferences prefs=await SharedPreferences.getInstance();
    List<String> mostRecentSuraIndex= prefs.getStringList("most_recent_suras") ?? [];
    if(mostRecentSuraIndex.contains(suraIndex)){
      mostRecentSuraIndex.remove(suraIndex);
    }
    mostRecentSuraIndex.add(suraIndex);
    if(mostRecentSuraIndex.length>10){
      mostRecentSuraIndex.remove(mostRecentSuraIndex.first);
    }
    prefs.setStringList("most_recent_suras", mostRecentSuraIndex);
  }

  static Future<List<SuraModel>> getMostRecentSuras()  async {
    SharedPreferences prefs=await SharedPreferences.getInstance();
    List<String> mostRecentSurasIndex= prefs.getStringList("most_recent_suras") ?? [];
    List<SuraModel> mostRecentSuras=[];
    for(int i=0;i<mostRecentSurasIndex.length;i++){
      int suraIndex=int.parse(mostRecentSurasIndex[i]);
      mostRecentSuras.add(SuraModel.suras[suraIndex-1]);
    }
    return mostRecentSuras;
  }
}