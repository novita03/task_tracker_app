import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/router.dart';
import '../../../../core/widgets/app_error.dart';
import '../../../../core/widgets/app_loader.dart';

import '../providers/task_provider.dart';
import '../widgets/task_tab.dart';

class TaskListPage extends ConsumerWidget {
  const TaskListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasks = ref.watch(taskProvider);

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: const Color(0xFFF8F9FB),

        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.pushNamed(context, AppRouter.addTask);
          },
          child: const Icon(Icons.add, size: 32),
        ),

        body: SafeArea(
          child: tasks.when(
            data: (data) {
              final pending = data.where((e) => !e.isDone).toList();

              final done = data.where((e) => e.isDone).toList();

              return Padding(
                padding: const EdgeInsets.all(20),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    const Text(
                      'My Tasks',
                      style: TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      'Manage your tasks efficiently',
                      style: TextStyle(color: Colors.grey.shade600),
                    ),

                    const SizedBox(height: 24),

                    Container(
                      height: 56,

                      padding: const EdgeInsets.all(4),

                      decoration: BoxDecoration(
                        color: Colors.white,

                        borderRadius: BorderRadius.circular(16),
                      ),

                      child: TabBar(
                        indicatorSize: TabBarIndicatorSize.tab,
                        indicatorPadding: const EdgeInsets.all(4),
                        dividerColor: Colors.transparent,

                        indicator: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),

                          color: Theme.of(
                            context,
                          ).colorScheme.primary.withOpacity(.10),
                        ),

                        tabs: [
                          Tab(text: 'Pending (${pending.length})'),

                          Tab(text: 'Done (${done.length})'),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    Expanded(
                      child: TabBarView(
                        children: [
                          TaskTab(tasks: pending),

                          TaskTab(tasks: done),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },

            loading: () => const AppLoader(),

            error: (e, _) => AppError(message: e.toString()),
          ),
        ),
      ),
    );
  }
}
