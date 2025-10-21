import 'package:flutter/material.dart';
import 'screens/task_list_screen.dart';

void main() => runApp(const TaskApp());

class TaskApp extends StatefulWidget {
  const TaskApp({super.key});
  @override
  State<TaskApp> createState() => _TaskAppState();
}

class _TaskAppState extends State<TaskApp> {
  bool isDark = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: isDark ? ThemeData.dark() : ThemeData.light(),
      home: TaskListScreen(
        toggleTheme: () => setState(() => isDark = !isDark),
        isDark: isDark,
      ),
    );
  }
}
