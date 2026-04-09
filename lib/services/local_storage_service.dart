import 'dart:convert';

import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/task_item.dart';

class LocalStorageService {
  static const String _userKey = 'saved_user';
  static const String _loggedKey = 'is_logged';
  static const String _tasksKey = 'tasks_by_date';

  static String formatDateKey(DateTime date) {
    return DateFormat('yyyy-MM-dd').format(date);
  }

  static Future<void> saveUser({
    required String name,
    required String ra,
    required String email,
    required String password,
  }) async {
    final prefs = await SharedPreferences.getInstance();

    final user = {
      'name': name,
      'ra': ra,
      'email': email,
      'password': password,
    };

    await prefs.setString(_userKey, jsonEncode(user));
  }

  static Future<Map<String, dynamic>?> getUser() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_userKey);

    if (saved == null || saved.isEmpty) {
      return null;
    }

    return Map<String, dynamic>.from(jsonDecode(saved));
  }

  static Future<bool> login({
    required String email,
    required String password,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final user = await getUser();

    if (user == null) {
      return false;
    }

    final bool isValid =
        user['email'] == email.trim() && user['password'] == password.trim();

    await prefs.setBool(_loggedKey, isValid);
    return isValid;
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_loggedKey, false);
  }

  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_loggedKey) ?? false;
  }

  static Future<Map<String, List<TaskItem>>> getTasksByDate() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_tasksKey);

    if (saved == null || saved.isEmpty) {
      return {};
    }

    final decoded = Map<String, dynamic>.from(jsonDecode(saved));
    final Map<String, List<TaskItem>> tasks = {};

    for (final entry in decoded.entries) {
      final list = List<Map<String, dynamic>>.from(entry.value);
      tasks[entry.key] = list.map(TaskItem.fromMap).toList();
    }

    return tasks;
  }

  static Future<void> saveTasksByDate(Map<String, List<TaskItem>> tasks) async {
    final prefs = await SharedPreferences.getInstance();

    final data = <String, dynamic>{};
    for (final entry in tasks.entries) {
      data[entry.key] = entry.value.map((task) => task.toMap()).toList();
    }

    await prefs.setString(_tasksKey, jsonEncode(data));
  }
}
