import 'package:flutter/material.dart';
import 'objectbox_helper.dart';
import 'task_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final objectBox = await ObjectBoxHelper.create();
  runApp(MyApp(objectBox: objectBox));
}

class MyApp extends StatelessWidget {
  final ObjectBoxHelper objectBox;
  const MyApp({super.key, required this.objectBox});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: TaskPage(objectBox: objectBox),
    );
  }
}
