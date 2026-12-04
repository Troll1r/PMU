/// Доменная модель курса — удобна для UI и не зависит от JSON.
class Course {
  const Course({
    required this.id,
    required this.title,
    required this.level,
    required this.durationWeeks,
    required this.categoryId,
    required this.teacherId,
    required this.price,
  });

  final String id;
  final String title;
  final String level;
  final int durationWeeks;
  final String categoryId;
  final String teacherId;
  final int price;
}
