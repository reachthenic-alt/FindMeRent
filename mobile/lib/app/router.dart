import 'package:go_router/go_router.dart';

import '../features/admin/admin_page.dart';
import '../features/auth/login_page.dart';
import '../features/auth/register_page.dart';
import '../features/landlord/landlord_page.dart';
import '../features/student/student_page.dart';
import 'app_shell.dart';
import 'home_page.dart';

/// Central route path constants for the application.
abstract final class AppRoutes {
  static const String home = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String student = '/student';
  static const String landlord = '/landlord';
  static const String admin = '/admin';
}

/// Application router configured inside the app layer.
///
/// Auth routes (`/login`, `/register`) sit outside [ShellRoute] so they render
/// without the main application drawer/navigation shell.
final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.home,
  routes: [
    GoRoute(
      path: AppRoutes.login,
      name: 'login',
      builder: (context, state) => const LoginPage(),
    ),
    GoRoute(
      path: AppRoutes.register,
      name: 'register',
      builder: (context, state) => const RegisterPage(),
    ),
    ShellRoute(
      builder: (context, state, child) {
        return AppShell(
          location: state.uri.path,
          child: child,
        );
      },
      routes: [
        GoRoute(
          path: AppRoutes.home,
          name: 'home',
          builder: (context, state) => const HomePage(),
        ),
        GoRoute(
          path: AppRoutes.student,
          name: 'student',
          builder: (context, state) => const StudentPage(),
        ),
        GoRoute(
          path: AppRoutes.landlord,
          name: 'landlord',
          builder: (context, state) => const LandlordPage(),
        ),
        GoRoute(
          path: AppRoutes.admin,
          name: 'admin',
          builder: (context, state) => const AdminPage(),
        ),
      ],
    ),
  ],
);
