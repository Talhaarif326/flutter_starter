import 'package:flutter/material.dart';
import 'package:url_shortener_client/core/routing/route_manager.dart';
import 'package:url_shortener_client/core/theme/app_theme.dart';
import 'package:url_shortener_client/core/di/service_locator.dart';
import 'package:url_shortener_client/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('MyApp configures system theme mode and renders initial route', (
    tester,
  ) async {
    setUpLocator();
    await tester.pumpWidget(const MyApp());

    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.themeMode, ThemeMode.system);
    expect(app.theme, AppTheme.light);
    expect(app.darkTheme, AppTheme.dark);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('RouteGenerator renders fallback screen for unknown routes', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        initialRoute: '/does-not-exist',
        onGenerateRoute: RouteGenerator.onGenerate,
      ),
    );

    expect(find.text('Route Not Found'), findsOneWidget);
  });
}
