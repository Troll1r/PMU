import '../../core/config/app_config.dart';
import '../../core/network/api_client.dart';
import '../dto/course_page_dto.dart';

/// Работа с конкретным эндпоинтом `/api/courses`.
class CoursesApi {
  CoursesApi(this._apiClient);

  final ApiClient _apiClient;

  Future<CoursePageDto> searchCourses({
    required String query,
    int page = 1,
    int size = 50,
  }) async {
    final uri = Uri.parse('${AppConfig.baseUrl}/api/courses').replace(
      queryParameters: <String, String>{
        'page': '$page',
        'size': '$size',
        if (query.trim().isNotEmpty) 'search': query.trim(),
      },
    );

    final json = await _apiClient.getJson(uri);
    return CoursePageDto.fromJson(json);
  }
}
