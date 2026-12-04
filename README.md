# ПМУ — лабораторная работа №5

Flutter-приложение ищет курсы на бэкенде из лабораторных по
интернет-программированию (папка `ИП`).

- **Студент:** Кирюшин А.П.
- **Группа:** ПИбд-32

## Что реализовано

- клиент-серверное взаимодействие с REST API;
- поиск через параметр `search`;
- DTO + `json_serializable`;
- mapper DTO → доменная модель;
- интерфейс репозитория и его HTTP-реализация;
- отдельные слои `core`, `data`, `domain`, `screens`.

## Структура проекта

```text
lib/
├── core/
│   ├── config/
│   │   └── app_config.dart          // адрес API и демо-пользователь
│   ├── error/
│   │   └── failure.dart             // ошибка для UI
│   └── network/
│       └── api_client.dart          // HTTP + JWT
├── data/
│   ├── dto/
│   │   ├── course_dto.dart          // DTO курса + @JsonSerializable
│   │   ├── course_dto.g.dart        // сгенерировано build_runner
│   │   ├── course_page_dto.dart     // DTO страницы { data, pages, items }
│   │   ├── course_page_dto.g.dart
│   │   ├── login_response_dto.dart  // DTO ответа логина
│   │   └── login_response_dto.g.dart
│   ├── mappers/
│   │   └── course_mapper.dart       // DTO → Course
│   ├── remote/
│   │   └── courses_api.dart         // запрос к /api/courses
│   └── repositories/
│       ├── course_repository.dart   // интерфейс
│       └── http_course_repository.dart
├── domain/
│   └── models/
│       ├── course.dart              // модель для UI
│       └── course_search_result.dart
├── screens/
│   └── courses_screen.dart          // поиск и список карточек
└── main.dart                        // сборка зависимостей
```

## Как устроен код

Цепочка запроса:

```text
CoursesScreen
  → CourseRepository (интерфейс)
    → HttpCourseRepository (реализация)
      → CoursesApi (конкретный endpoint)
        → ApiClient (JWT + HTTP)
          → backend
```

Обратно:

```text
JSON → CoursePageDto.fromJson (сгенерирован json_serializable)
     → CourseMapper.toDomain
       → Course (domain)
         → UI
```

### DTO

`CourseDto` повторяет структуру JSON:

```dart
@JsonSerializable()
class CourseDto {
  final String id;
  final String title;

  @JsonKey(defaultValue: '')
  final String level;

  @JsonKey(defaultValue: 0)
  final int price;

  factory CourseDto.fromJson(Map<String, dynamic> json) =>
      _$CourseDtoFromJson(json);
}
```

`course_dto.g.dart` создаётся командой:

```bash
dart run build_runner build --delete-conflicting-outputs
```

В сгенерированном коде видны значения по умолчанию:

```dart
price: (json['price'] as num?)?.toInt() ?? 0,
```

### Mapper

`CourseMapper` превращает DTO в доменную модель:

```dart
Course toDomain(CourseDto dto) {
  return Course(
    id: dto.id,
    title: dto.title,
    level: dto.level,
    price: dto.price,
  );
}
```

Это нужно, чтобы UI не зависел от JSON и DTO можно было менять отдельно
от модели приложения.

### Repository

`CourseRepository` — интерфейс:

```dart
abstract interface class CourseRepository {
  Future<CourseSearchResult> searchCourses({
    required String query,
    int page = 1,
    int size = 50,
  });
}
```

`HttpCourseRepository` — реализация через `CoursesApi` и `CourseMapper`.
UI принимает интерфейс, поэтому его можно заменить на фейк в тестах.

## Запуск

### 1. Бэкенд

```powershell
cd C:\Users\kiral\StudioProjects\PMU\ИП\backend
.\gradlew.bat bootRun
```

API слушает `http://localhost:3001`, нужен JDK 17+.

### 2. Приложение

```powershell
cd C:\Users\kiral\StudioProjects\PMU
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run -d emulator-5554
```

На Android-эмуляторе используется адрес `http://10.0.2.2:3001`.

Авторизация — под демо-пользователем `user / user123`; access-JWT
получается автоматически в `ApiClient`.

## Что показывать при сдаче

1. **`lib/data/dto/course_dto.dart`**
   - `@JsonSerializable()`;
   - `part 'course_dto.g.dart';`;
   - `@JsonKey(defaultValue: ...)`;
   - `factory CourseDto.fromJson(...)`.

2. **`lib/data/dto/course_dto.g.dart`**
   - показать, что `fromJson` и `toJson` сгенерированы;
   - показать `?? ''` и `?? 0` — значения по умолчанию.

3. **`lib/data/mappers/course_mapper.dart`**
   - `CourseMapper.toDomain(dto)`;
   - объяснить, зачем DTO отдельно от модели.

4. **`lib/data/remote/courses_api.dart`**
   - запрос `GET /api/courses?page=1&size=50&search=...`;
   - показать, что поисковый запрос уходит на сервер.

5. **`lib/data/repositories/course_repository.dart`**
   - интерфейс репозитория.

6. **`lib/data/repositories/http_course_repository.dart`**
   - реализация: API → DTO → mapper → domain.

7. **`lib/core/network/api_client.dart`**
   - логин, получение `accessToken`, заголовок `Authorization: Bearer ...`.

8. **Запуск приложения**
   - открыть список курсов;
   - ввести `Англ` → остаётся «Английский для начинающих»;
   - ввести `Исп` → остаётся «Испанский в путешествии»;
   - ввести `zzz` → пустой экран;
   - очистить поиск → снова три курса.

## Проверка

```bash
flutter analyze
flutter test
```

Оба теста проходят: виджет-тест поиска и тест `CourseDto.fromJson` +
`CourseMapper`.
