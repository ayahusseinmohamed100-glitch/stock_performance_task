import 'package:shared_preferences/shared_preferences.dart';

class PreferencesService {
  static Future<void> saveData(int performance, String period) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setInt('performance', performance);
    await prefs.setString('period', period);
  }

  static Future<int> getPerformance() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getInt('performance') ?? 5;
  }

  static Future<String> getPeriod() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getString('period') ?? 'Year';
  }
}
