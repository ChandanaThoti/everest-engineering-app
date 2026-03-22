import 'package:shared_preferences/shared_preferences.dart';

class SharedPref {
  static Future get pref async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs;
  }
}
