import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_starter/core/di/service_locator.dart';
import 'package:flutter_starter/core/routing/route_manager.dart';
import 'package:flutter_starter/core/theme/app_theme.dart';

// Initialize Flutter, load environment config, and register core dependencies.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: '.env');
  setUpLocator();
  runApp(const MyApp());
}

// Configure system-aware light/dark theming and named routing.

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Starter',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      initialRoute: RouteManager.initial,
      onGenerateRoute: RouteGenerator.onGenerate,
    );
  }
}
