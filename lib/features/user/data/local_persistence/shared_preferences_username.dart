import 'package:daily_tasks_companion/core/shared_preferences/app_preferences.dart' ;

class SharedPreferencesUsername 

{
 static Future<void> saveUsername(String name) async
  {
    await AppPreferences.prefs.setString('username', name);
  }

  static Future<String?> loadUsername() async
  {
    String? userName=await AppPreferences.prefs.getString('username');
    return  userName;
  }

}