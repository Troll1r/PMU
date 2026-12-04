import 'package:flutter/material.dart';

import 'core/network/api_client.dart';
import 'data/mappers/course_mapper.dart';
import 'data/remote/courses_api.dart';
import 'data/repositories/course_repository.dart';
import 'data/repositories/http_course_repository.dart';
import 'screens/courses_screen.dart';

void main() {
  final apiClient = ApiClient();
  final courseRepository = HttpCourseRepository(
    CoursesApi(apiClient),
    const CourseMapper(),
  );

  runApp(PmuApp(courseRepository: courseRepository));
}

class PmuApp extends StatelessWidget {
  const PmuApp({super.key, required this.courseRepository});

  final CourseRepository courseRepository;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ПМУ — лабораторные работы',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: CoursesScreen(repository: courseRepository),
    );
  }
}
