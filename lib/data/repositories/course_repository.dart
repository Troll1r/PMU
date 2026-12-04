import '../../domain/models/course_search_result.dart';

/// Интерфейс репозитория: UI зависит от него, а не от HTTP.
abstract interface class CourseRepository {
  Future<CourseSearchResult> searchCourses({
    required String query,
    int page = 1,
    int size = 50,
  });
}
