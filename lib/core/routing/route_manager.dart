import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_shortener_client/core/di/service_locator.dart';
import 'package:url_shortener_client/features/auth/presentation/auth_bloc.dart';
import 'package:url_shortener_client/features/auth/presentation/auth_gate_screen.dart';

// Centralize named route strings so navigation callers and RouteGenerator stay aligned.
class RouteManager {
  static const String initial = '/';
}

// Resolve named routes into MaterialPageRoute instances.
class RouteGenerator {
  static Route<dynamic>? onGenerate(RouteSettings route) {
    switch (route.name) {
      case RouteManager.initial:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => getIt<AuthBloc>()..add(const AuthSessionRequested()),
            child: const AuthGateScreen(),
          ),
        );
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
