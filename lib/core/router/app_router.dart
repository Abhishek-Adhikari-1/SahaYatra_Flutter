import 'package:go_router/go_router.dart';
import 'package:sahayatra/screens/onboarding/onboarding_screen.dart';
import 'package:sahayatra/screens/auth/login_screen.dart';
import 'package:sahayatra/screens/splash/splash_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(
      path: '/onboarding',
      name: 'onboarding',
      builder: (context, state) => OnboardingScreen(
        onCompleted: () => context.goNamed('login'),
      ),
    ),
    GoRoute(
      path: '/splash',
      name: 'splash',
      builder: (context, state) => SplashScreen(
        onCompleted: () => context.goNamed('onboarding'),
      ),
    ),
    GoRoute(
      path: '/login',
      name: 'login',
      builder: (context, state) => const LoginScreen(),
    ),
  ],
);
