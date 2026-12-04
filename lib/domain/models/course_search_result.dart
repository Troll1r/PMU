import 'course.dart';

class CourseSearchResult {
  const CourseSearchResult({required this.courses, required this.total});

  final List<Course> courses;
  final int total;
}
