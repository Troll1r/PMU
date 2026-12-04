import '../../domain/models/course_search_result.dart';

abstract interface class CourseRepository {
  Future<CourseSearchResult> searchCourses({
    required String query,
    int page = 1,
    int size = 50,
  });
}
