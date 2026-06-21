import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../features/task/models/task_model.dart';

class TaskCacheService {
  static const String cacheKey = 'tasks_cache';

  Future<void> saveTasks(
    List<TaskModel> tasks,
  ) async {
    final prefs =
        await SharedPreferences.getInstance();

    await prefs.setString(
      cacheKey,
      jsonEncode(
        tasks
            .map((e) => e.toJson())
            .toList(),
      ),
    );
  }

  Future<List<TaskModel>>
  getTasks() async {
    final prefs =
        await SharedPreferences.getInstance();

    final cachedData =
        prefs.getString(cacheKey);

    if (cachedData == null) {
      return [];
    }

    final List<dynamic> data =
        jsonDecode(cachedData);

    return data
        .map(
          (e) => TaskModel.fromJson(e),
        )
        .toList();
  }

  Future<void> clear() async {
    final prefs =
        await SharedPreferences.getInstance();

    await prefs.remove(cacheKey);
  }
}