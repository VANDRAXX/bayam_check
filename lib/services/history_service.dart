import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/disease_model.dart';

class HistoryService {
  static const _storageKey = 'bayamcheck_history_v1';

  Future<List<ScanHistoryItem>> getHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_storageKey) ?? [];
    return raw
        .map((item) => ScanHistoryItem.fromJson(jsonDecode(item)))
        .toList()
        .reversed
        .toList();
  }

  Future<void> addHistory(ScanHistoryItem item) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_storageKey) ?? [];
    raw.add(jsonEncode(item.toJson()));
    await prefs.setStringList(_storageKey, raw);
  }

  Future<void> clearHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_storageKey);
  }
}