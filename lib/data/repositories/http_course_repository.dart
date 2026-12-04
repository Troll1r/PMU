import '../../domain/models/course_search_result.dart';
import '../mappers/course_mapper.dart';
import '../remote/courses_api.dart';
import 'course_repository.dart';

/// Реализация репозитория через REST API.
class HttpCourseRepository implements CourseRepository {
  HttpCourseRepository(this._api, this._mapper);

  final CoursesApi _api;
  final CourseMapper _mapper;

  @override
  Future<CourseSearchResult> searchCourses({
    required String query,
    int page = 1,
    int size = 50,
  }) async {
    final pageDto = await _api.searchCourses(
      query: query,
      page: page,
      size: size,
    );

    return CourseSearchResult(
      courses: _mapper.toDomainList(pageDto.data),
      total: pageDto.items,
    );
  }
}
