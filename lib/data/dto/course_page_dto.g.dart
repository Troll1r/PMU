// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'course_page_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CoursePageDto _$CoursePageDtoFromJson(Map<String, dynamic> json) =>
    CoursePageDto(
      data:
          (json['data'] as List<dynamic>?)
              ?.map((e) => CourseDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      pages: (json['pages'] as num?)?.toInt() ?? 0,
      items: (json['items'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$CoursePageDtoToJson(CoursePageDto instance) =>
    <String, dynamic>{
      'data': instance.data.map((e) => e.toJson()).toList(),
      'pages': instance.pages,
      'items': instance.items,
    };
