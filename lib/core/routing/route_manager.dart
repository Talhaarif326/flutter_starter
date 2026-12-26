import 'package:flutter/material.dart';

// Centralize named route strings so navigation callers and RouteGenerator stay aligned.
class RouteManager {
  static const String initial = '/';
}

// Resolve named routes into MaterialPageRoute instances.
class RouteGenerator {
  static Route<dynamic>? onGenerate(RouteSettings route) {
    switch (route.name) {
      case RouteManager.initial:
        return MaterialPageRoute(builder: (_) => const _StarterLandingView());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            appBar: AppBar(title: const Text('Route Not Found')),
            body: Center(
              child: Text('No route defined for "${route.name ?? ''}"'),
            ),
          ),
        );
    }
  }
}

// Minimal placeholder until project-specific screens and routes are added.
class _StarterLandingView extends StatelessWidget {
  const _StarterLandingView();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter Starter')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Starter Ready', style: theme.textTheme.headlineLarge),
              const SizedBox(height: 12),
              Text(
                'Add your first feature under lib/features/ and wire its initial route in RouteManager.',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
