import 'package:quran_app_abbas/models/sura_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PrefsManager {
  static const String _onboardingKey = "is_onboarding_seen";

  static Future<void> saveSuraIndex(String index) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> mostRecentSurasIndex = prefs.getStringList("mostRecentSurasKey") ?? [];

    if (mostRecentSurasIndex.contains(index)) {
      mostRecentSurasIndex.remove(index);
    }
    mostRecentSurasIndex.add(index);
    prefs.setStringList("mostRecentSurasKey", mostRecentSurasIndex);
  }

  static Future<List<SuraModel>> getMostRecentSuras() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> mostRecentSurasIndex = prefs.getStringList("mostRecentSurasKey") ?? [];
    List<SuraModel> mostRecentSuras = [];
    for (int i = 0; i < mostRecentSurasIndex.length; i++) {
      int index = int.parse(mostRecentSurasIndex[i]);
      SuraModel sura = SuraModel.suras[index - 1];
      mostRecentSuras.add(sura);
    }
    return mostRecentSuras.reversed.toList();
  }

  static Future<void> setOnboardingSeen() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_onboardingKey, true);
  }

  static Future<bool> isOnboardingSeen() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_onboardingKey) ?? false;
  }
}
