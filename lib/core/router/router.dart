import 'package:clean_architecture_bloc_pattern/features/auth/presentation/pages/reset_password.dart';
import 'package:clean_architecture_bloc_pattern/features/auth/presentation/pages/sign_in.dart';
import 'package:clean_architecture_bloc_pattern/features/auth/presentation/pages/sign_up.dart';
import 'package:clean_architecture_bloc_pattern/features/navigation_bar/presentation/pages/home_page.dart';
import 'package:go_router/go_router.dart';

final GoRouter router = GoRouter(
  initialLocation: '/signIn',
  routes: [
    GoRoute(path: '/signIn', builder: (context, state) => SignInPage()),
    GoRoute(path: '/signUp', builder: (context, state) => SignUpPage()),
    GoRoute(path: '/resetPassword', builder: (context, state) => ResetPasswordPage()),
    GoRoute(
      path: '/home',
      builder: (context, state) {
        final userId = state.extra as String;
        return HomePage(userId: userId);
      },
    ),
  ],
);
