import 'package:flutter_dotenv/flutter_dotenv.dart';

// Read environment-specific configuration loaded from .env at startup.
class AppConstants {
  static String get baseUrl => dotenv.isInitialized
      ? dotenv.get('BASE_URL', fallback: 'http://localhost:8000/api/v1')
      : 'http://localhost:8000/api/v1';
}
