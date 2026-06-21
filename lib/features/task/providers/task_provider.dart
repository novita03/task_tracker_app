import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/task_model.dart';
import '../repositories/task_repository.dart';
import '../../../core/services/task_cache_service.dart';

final taskRepositoryProvider = Provider<TaskRepository>((ref) {
  return TaskRepository(Supabase.instance.client, TaskCacheService());
});

final taskProvider = AsyncNotifierProvider<TaskNotifier, List<TaskModel>>(
  TaskNotifier.new,
);

class TaskNotifier extends AsyncNotifier<List<TaskModel>> {
  int _page = 1;
  bool hasMore = true;

  @override
  Future<List<TaskModel>> build() async {
    return _loadTasks();
  }

  Future<List<TaskModel>> _loadTasks() async {
    return ref.read(taskRepositoryProvider).getTasks(page: _page);
  }

  Future<void> loadMore() async {
    if (!hasMore) return;

    _page++;

    final newTasks = await ref
        .read(taskRepositoryProvider)
        .getTasks(page: _page);

    if (newTasks.isEmpty) {
      hasMore = false;
      return;
    }

    state = AsyncData([...state.value ?? [], ...newTasks]);
  }

  Future<void> refresh() async {
    _page = 1;
    hasMore = true;

    state = const AsyncLoading();

    state = await AsyncValue.guard(_loadTasks);
  }

  Future<void> createTask({
    required String title,
    required String description,
  }) async {
    await ref
        .read(taskRepositoryProvider)
        .createTask(title: title, description: description);

    await refresh();
  }

  Future<void> toggleStatus(TaskModel task) async {
    await ref
        .read(taskRepositoryProvider)
        .updateStatus(id: task.id, isDone: !task.isDone);

    await refresh();
  }

  Future<void> updateStatus({required int id, required bool isDone}) async {
    await ref.read(taskRepositoryProvider).updateStatus(id: id, isDone: isDone);

    await refresh();
  }

  Future<void> deleteTask(int id) async {
    await ref.read(taskRepositoryProvider).deleteTask(id);

    await refresh();
  }

  Future<void> updateTask({
    required int id,
    required String title,
    required String description,
  }) async {
    await ref
        .read(taskRepositoryProvider)
        .updateTask(id: id, title: title, description: description);

    await refresh();
  }

  Future<TaskModel> getTask(int id) async {
    return ref.read(taskRepositoryProvider).getTask(id);
  }
}
