import 'package:json_annotation/json_annotation.dart';

part 'course_dto.g.dart';

/// DTO курса — повторяет структуру JSON от бэкенда.
@JsonSerializable()
class CourseDto {
  const CourseDto({
    required this.id,
    required this.title,
    this.level = '',
    this.durationWeeks = 0,
    this.categoryId = '',
    this.teacherId = '',
    this.price = 0,
  });

  final String id;
  final String title;

  @JsonKey(defaultValue: '')
  final String level;

  @JsonKey(defaultValue: 0)
  final int durationWeeks;

  @JsonKey(defaultValue: '')
  final String categoryId;

  @JsonKey(defaultValue: '')
  final String teacherId;

  @JsonKey(defaultValue: 0)
  final int price;

  factory CourseDto.fromJson(Map<String, dynamic> json) =>
      _$CourseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$CourseDtoToJson(this);
}
