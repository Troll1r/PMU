import 'package:json_annotation/json_annotation.dart';

import 'course_dto.dart';

part 'course_page_dto.g.dart';

/// DTO страницы: `{ data, pages, items }`.
@JsonSerializable(explicitToJson: true)
class CoursePageDto {
  const CoursePageDto({
    this.data = const <CourseDto>[],
    this.pages = 0,
    this.items = 0,
  });

  @JsonKey(defaultValue: <CourseDto>[])
  final List<CourseDto> data;

  @JsonKey(defaultValue: 0)
  final int pages;

  @JsonKey(defaultValue: 0)
  final int items;

  factory CoursePageDto.fromJson(Map<String, dynamic> json) =>
      _$CoursePageDtoFromJson(json);

  Map<String, dynamic> toJson() => _$CoursePageDtoToJson(this);
}
