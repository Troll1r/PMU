import 'course.dart';

/// Результат поиска: список курсов и общее количество.
class CourseSearchResult {
  const CourseSearchResult({required this.courses, required this.total});

  final List<Course> courses;
  final int total;
}
