// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'course_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CourseDto _$CourseDtoFromJson(Map<String, dynamic> json) => CourseDto(
  id: json['id'] as String,
  title: json['title'] as String,
  level: json['level'] as String? ?? '',
  durationWeeks: (json['durationWeeks'] as num?)?.toInt() ?? 0,
  categoryId: json['categoryId'] as String? ?? '',
  teacherId: json['teacherId'] as String? ?? '',
  price: (json['price'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$CourseDtoToJson(CourseDto instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'level': instance.level,
  'durationWeeks': instance.durationWeeks,
  'categoryId': instance.categoryId,
  'teacherId': instance.teacherId,
  'price': instance.price,
};
