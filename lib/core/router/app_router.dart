import 'package:go_router/go_router.dart';
import 'package:sahayatra/screens/onboarding/onboarding_screen.dart';
import 'package:sahayatra/screens/auth/login_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/onboarding',
  routes: [
    GoRoute(
      path: '/onboarding',
      name: 'onboarding',
      builder: (context, state) => OnboardingScreen(
        onCompleted: () => context.goNamed('login'),
      ),
    ),
    GoRoute(
      path: '/login',
      name: 'login',
      builder: (context, state) => const LoginScreen(),
    ),
  ],
);
