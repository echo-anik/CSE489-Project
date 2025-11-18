import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/bloc/auth_bloc.dart';
import '../../features/auth/bloc/auth_state.dart';
import '../../features/auth/screens/login_screen.dart';
import '../../features/auth/screens/register_screen.dart';
import '../../features/components/screens/components_screen.dart';
import '../../features/components/screens/component_detail_screen.dart';
import '../../features/build_configurator/screens/build_configurator_screen.dart';
import '../../features/saved_builds/screens/saved_builds_screen.dart';
import '../../features/saved_builds/screens/build_detail_screen.dart';
import '../../features/profile/screens/profile_screen.dart';
import '../navigation/main_navigation.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/login',
    redirect: (context, state) {
      final authState = context.read<AuthBloc>().state;
      final isAuthenticated = authState is Authenticated;
      final isAuthRoute = state.matchedLocation == '/login' ||
          state.matchedLocation == '/register';

      // If authenticated and on auth screen, redirect to home
      if (isAuthenticated && isAuthRoute) {
        return '/';
      }

      // If not authenticated and not on auth screen, redirect to login
      if (!isAuthenticated && !isAuthRoute) {
        return '/login';
      }

      return null;
    },
    routes: [
      // Auth Routes
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterScreen(),
      ),

      // Main App Routes (with bottom navigation)
      ShellRoute(
        builder: (context, state, child) {
          return MainNavigation(child: child);
        },
        routes: [
          // Components Tab
          GoRoute(
            path: '/',
            builder: (context, state) => const ComponentsScreen(),
          ),
          GoRoute(
            path: '/component/:id',
            builder: (context, state) {
              final id = state.pathParameters['id']!;
              return ComponentDetailScreen(componentId: id);
            },
          ),

          // Build Configurator Tab
          GoRoute(
            path: '/configurator',
            builder: (context, state) => const BuildConfiguratorScreen(),
          ),

          // Saved Builds Tab
          GoRoute(
            path: '/builds',
            builder: (context, state) => const SavedBuildsScreen(),
          ),
          GoRoute(
            path: '/build/:id',
            builder: (context, state) {
              final id = state.pathParameters['id']!;
              return BuildDetailScreen(buildId: id);
            },
          ),

          // Profile Tab
          GoRoute(
            path: '/profile',
            builder: (context, state) => const ProfileScreen(),
          ),
        ],
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      appBar: AppBar(title: const Text('Error')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 48, color: Colors.red),
            const SizedBox(height: 16),
            Text('Page not found: ${state.uri}'),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => context.go('/'),
              child: const Text('Go Home'),
            ),
          ],
        ),
      ),
    ),
  );
}
