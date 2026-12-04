import 'package:flutter/foundation.dart';

abstract final class AppConfig {
  static const String demoLogin = 'user';
  static const String demoPassword = 'user123';

  static String get baseUrl {
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      return 'http://10.0.2.2:3001';
    }
    return 'http://localhost:3001';
  }
}
