import 'package:flutter_dotenv/flutter_dotenv.dart';

// Read environment-specific configuration loaded from .env at startup.
class AppConstants {
  static String get baseUrl => dotenv.isInitialized
      ? dotenv.get(
          'BASE_URL',
          fallback: 'https://url-shortener-latest-l76p.onrender.com/api/v1',
        )
      : 'https://url-shortener-latest-l76p.onrender.com/api/v1';

  static String redirectUrl(String shortCode) {
    final baseUri = Uri.parse(baseUrl);
    final basePathSegments = baseUri.pathSegments
        .where((segment) => segment.isNotEmpty)
        .toList();
    return baseUri
        .replace(pathSegments: [...basePathSegments, 'urls', shortCode])
        .toString();
  }
}
