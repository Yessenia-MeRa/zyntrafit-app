import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/bmi_record.dart';

class BMIStorage {
  static Future<List<BMIRecord>> loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString("bmi_history");

    if (data == null) return [];

    final List decoded = jsonDecode(data);

    return decoded
        .map(
          (e) => BMIRecord(
            bmi: e["bmi"],
            status: e["status"],
            date: DateTime.parse(e["date"]),
          ),
        )
        .toList();
  }

  static Future<void> saveHistory(List<BMIRecord> history) async {
    final prefs = await SharedPreferences.getInstance();

    final data = history
        .map(
          (e) => {
            "bmi": e.bmi,
            "status": e.status,
            "date": e.date.toIso8601String(),
          },
        )
        .toList();

    await prefs.setString("bmi_history", jsonEncode(data));
  }
}
