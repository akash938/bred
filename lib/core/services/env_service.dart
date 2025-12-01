import 'package:flutter_dotenv/flutter_dotenv.dart';

class EnvService {
  static Future<void> load(String fileName) async {
    await dotenv.load(fileName: fileName);
  }

  static String get(String key, {String fallback = ''}) {
    return dotenv.maybeGet(key) ?? fallback;
  }

  static bool getBool(String key, {bool fallback = false}) {
    final value = dotenv.maybeGet(key);
    if (value == null) return fallback;
    return value.toLowerCase() == 'true';
  }
}
