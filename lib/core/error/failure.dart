/// Ошибка, которую можно показать пользователю.
class Failure implements Exception {
  const Failure(this.message);

  final String message;

  @override
  String toString() => message;
}
