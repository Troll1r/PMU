import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pmu/data/dto/course_dto.dart';
import 'package:pmu/data/mappers/course_mapper.dart';
import 'package:pmu/data/repositories/course_repository.dart';
import 'package:pmu/domain/models/course.dart';
import 'package:pmu/domain/models/course_search_result.dart';
import 'package:pmu/main.dart';

class _FakeCourseRepository implements CourseRepository {
  _FakeCourseRepository(this.courses);

  final List<Course> courses;
  String lastQuery = '';

  @override
  Future<CourseSearchResult> searchCourses({
    required String query,
    int page = 1,
    int size = 50,
  }) async {
    lastQuery = query;
    final normalized = query.toLowerCase();
    final filtered = courses
        .where(
          (Course course) => course.title.toLowerCase().contains(normalized),
        )
        .toList();
    return CourseSearchResult(courses: filtered, total: filtered.length);
  }
}

void main() {
  const courses = <Course>[
    Course(
      id: '1',
      title: 'Английский для начинающих',
      level: 'A1',
      durationWeeks: 12,
      categoryId: '1',
      teacherId: '1',
      price: 12900,
    ),
    Course(
      id: '2',
      title: 'Испанский в путешествии',
      level: 'A2',
      durationWeeks: 10,
      categoryId: '2',
      teacherId: '2',
      price: 11900,
    ),
  ];

  testWidgets('Поиск курсов отправляет запрос и показывает результат', (
    WidgetTester tester,
  ) async {
    final repository = _FakeCourseRepository(courses);

    await tester.pumpWidget(PmuApp(courseRepository: repository));
    await tester.pumpAndSettle();

    expect(find.text('Каталог курсов'), findsOneWidget);
    expect(find.text('Английский для начинающих'), findsOneWidget);
    expect(find.text('Испанский в путешествии'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Англ');
    await tester.tap(find.text('Найти'));
    await tester.pumpAndSettle();

    expect(repository.lastQuery, 'Англ');
    expect(find.text('Английский для начинающих'), findsOneWidget);
    expect(find.text('Испанский в путешествии'), findsNothing);
  });

  test('CourseDto.fromJson и CourseMapper работают', () {
    final dto = CourseDto.fromJson(<String, dynamic>{
      'id': '1',
      'title': 'Dart в действии',
      'level': 'A1',
      'durationWeeks': 12,
      'categoryId': 'cat',
      'teacherId': 'teacher',
      'price': 12900,
    });

    final course = const CourseMapper().toDomain(dto);
    expect(course.title, 'Dart в действии');
    expect(course.price, 12900);

    final withDefaults = CourseDto.fromJson(<String, dynamic>{
      'id': '2',
      'title': 'Без уровня',
    });
    expect(withDefaults.level, '');
    expect(withDefaults.price, 0);
  });
}
