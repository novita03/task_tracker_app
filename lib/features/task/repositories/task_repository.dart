import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/services/task_cache_service.dart';
import '../models/task_model.dart';

class TaskRepository {
  final SupabaseClient client;
  final TaskCacheService cache;

  TaskRepository(this.client, this.cache);

  Future<List<TaskModel>> getTasks({int page = 1}) async {
    try {
      const limit = 10;

      final start = (page - 1) * limit;

      final end = start + limit - 1;

      final response = await client
          .from('tasks')
          .select()
          .order('created_at', ascending: false)
          .range(start, end);

      final tasks = (response as List)
          .map((e) => TaskModel.fromJson(e))
          .toList();

      if (page == 1) {
        await cache.saveTasks(tasks);
      }

      return tasks;
    } catch (_) {
      return cache.getTasks();
    }
  }

  Future<TaskModel> getTask(int id) async {
    final response = await client.from('tasks').select().eq('id', id).single();

    return TaskModel.fromJson(response);
  }

  Future<void> createTask({
    required String title,
    required String description,
  }) async {
    await client.from('tasks').insert({
      'title': title,
      'description': description,
      'created_at': DateTime.now().toLocal().toIso8601String(),
      'updated_at': DateTime.now().toLocal().toIso8601String(),
    });
  }

  Future<void> updateStatus({required int id, required bool isDone}) async {
    await client
        .from('tasks')
        .update({
          'is_done': isDone,
          'updated_at': DateTime.now().toIso8601String(),
        })
        .eq('id', id);
  }

  Future<void> updateTask({
    required int id,
    required String title,
    required String description,
  }) async {
    await client
        .from('tasks')
        .update({
          'title': title,
          'description': description,
          'updated_at': DateTime.now().toLocal().toIso8601String(),
        })
        .eq('id', id);
  }

  Future<void> deleteTask(int id) async {
    await client.from('tasks').delete().eq('id', id);
  }
}
