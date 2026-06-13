import 'package:flutter/material.dart';
import 'package:task_manager_app/ui/screens/splass.dart';
void main() {
  runApp(const TaskManager());
}

class TaskManager extends StatelessWidget {
  const TaskManager({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(

      debugShowCheckedModeBanner: false,

      title: 'Task Manager',

      home: const SplashScreen(),

    );

  }
}