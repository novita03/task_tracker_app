import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/router.dart';
import '../../../../core/widgets/app_empty.dart';

import '../models/task_model.dart';
import '../providers/task_provider.dart';
import 'task_card.dart';

class TaskTab extends ConsumerStatefulWidget {
  final List<TaskModel> tasks;

  const TaskTab({super.key, required this.tasks});

  @override
  ConsumerState<TaskTab> createState() => _TaskTabState();
}

class _TaskTabState extends ConsumerState<TaskTab> {
  late ScrollController _scrollController;

  bool _isLoadingMore = false;

  @override
  void initState() {
    super.initState();

    _scrollController = ScrollController();

    _scrollController.addListener(_onScroll);
  }

  void _onScroll() async {
    if (_isLoadingMore) return;

    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      _isLoadingMore = true;

      await ref.read(taskProvider.notifier).loadMore();

      _isLoadingMore = false;
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);

    _scrollController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.tasks.isEmpty) {
      return const AppEmpty(message: 'No Tasks Found');
    }

    return RefreshIndicator(
      onRefresh: () async {
        await ref.read(taskProvider.notifier).refresh();
      },

      child: ListView.separated(
        controller: _scrollController,

        padding: const EdgeInsets.only(top: 8, bottom: 100),

        itemCount: widget.tasks.length,

        separatorBuilder: (_, __) => const SizedBox(height: 4),

        itemBuilder: (context, index) {
          final task = widget.tasks[index];

          return TaskCard(
            task: task,

            onTap: () {
              Navigator.pushNamed(
                context,
                AppRouter.taskDetail,
                arguments: task,
              );
            },

            onToggle: () async {
              await ref.read(taskProvider.notifier).toggleStatus(task);
            },
          );
        },
      ),
    );
  }
}
