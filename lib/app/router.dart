import 'package:flutter/material.dart';

import '../features/task/models/task_model.dart';
import '../features/task/pages/add_task_page.dart';
import '../features/task/pages/task_detail_page.dart';
import '../features/task/pages/task_list_page.dart';

class AppRouter {
  static const taskList = '/';
  static const addTask = '/add-task';
  static const taskDetail = '/task-detail';

  static Route<dynamic> generateRoute(
    RouteSettings settings,
  ) {
    switch (settings.name) {
      case taskList:
        return MaterialPageRoute(
          builder: (_) =>
              const TaskListPage(),
        );

      case addTask:
        return MaterialPageRoute(
          builder: (_) =>
              const AddTaskPage(),
        );

      case taskDetail:
        final task =
            settings.arguments
                as TaskModel;

        return MaterialPageRoute(
          builder: (_) =>
              TaskDetailPage(
            task: task,
          ),
        );

      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(
            body: Center(
              child:
                  Text('Page Not Found'),
            ),
          ),
        );
    }
  }
}