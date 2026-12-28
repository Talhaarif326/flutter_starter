import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_shortener_client/core/di/service_locator.dart';
import 'package:url_shortener_client/features/auth/presentation/auth_bloc.dart';
import 'package:url_shortener_client/features/auth/presentation/auth_screen.dart';
import 'package:url_shortener_client/features/urls/presentation/urls_bloc.dart';
import 'package:url_shortener_client/features/urls/presentation/urls_dashboard_screen.dart';

class AuthGateScreen extends StatelessWidget {
  const AuthGateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        switch (state.status) {
          case AuthStatus.checking:
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          case AuthStatus.authenticated:
            return BlocProvider(
              create: (_) => getIt<UrlsBloc>()..add(const UrlsLoadRequested()),
              child: const UrlsDashboardScreen(),
            );
          case AuthStatus.unauthenticated:
          case AuthStatus.submitting:
            return const AuthScreen();
        }
      },
    );
  }
}
