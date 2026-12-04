import '../../domain/models/course.dart';
import '../dto/course_dto.dart';

/// Преобразует DTO (JSON) в доменную модель (удобную для UI).
class CourseMapper {
  const CourseMapper();

  Course toDomain(CourseDto dto) {
    return Course(
      id: dto.id,
      title: dto.title,
      level: dto.level,
      durationWeeks: dto.durationWeeks,
      categoryId: dto.categoryId,
      teacherId: dto.teacherId,
      price: dto.price,
    );
  }

  List<Course> toDomainList(List<CourseDto> dtos) {
    return dtos.map(toDomain).toList(growable: false);
  }
}
