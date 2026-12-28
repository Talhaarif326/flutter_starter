import 'package:flutter_test/flutter_test.dart';
import 'package:url_shortener_client/core/constants/app_constants.dart';

void main() {
  test('builds public redirect links below the versioned API path', () {
    expect(
      AppConstants.redirectUrl('a/b'),
      'https://url-shortner-typscript.onrender.com/api/v1/urls/a%2Fb',
    );
  });
}
