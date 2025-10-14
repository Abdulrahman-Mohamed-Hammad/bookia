import 'package:shared_preferences/shared_preferences.dart';

class Pref {
  static String userKey = "user";
  static late SharedPreferences pref;

  static Future<void> init() async {
    pref = await SharedPreferences.getInstance();
  }

  static void postString(String key, dynamic data) async {
    await pref.setString(key, data);
  }

  static dynamic get(String key) {
    return pref.get(key);
  }
}
