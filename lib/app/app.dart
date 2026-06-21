import 'package:flutter/material.dart';

import 'router1.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner:
          false,
      title: 'Task Tracker',
      initialRoute:
          AppRouter.taskList,
      onGenerateRoute:
          AppRouter.generateRoute,
    );
  }
}