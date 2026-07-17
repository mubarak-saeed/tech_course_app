import 'package:flutter/material.dart';
import 'package:tech_app/screens/courses/my_courses_screen.dart';

import 'helper/routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const TechCourseApp());
}

class TechCourseApp extends StatelessWidget {
  const TechCourseApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TechCourse',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF080B0E)),
        useMaterial3: true,
        fontFamily: 'Cairo',
      ),
      routes: myRoutes,
      debugShowCheckedModeBanner: false,
      initialRoute: MyCoursesScreen.id,
    );
  }
}
