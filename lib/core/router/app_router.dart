import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sahayatra/core/router/app_route.dart';
import 'package:sahayatra/core/router/routes/driver_routes.dart';
import 'package:sahayatra/core/router/routes/parent_routes.dart';
import 'package:sahayatra/screens/auth/login_screen.dart';
import 'package:sahayatra/screens/onboarding/onboarding_screen.dart';
import 'package:sahayatra/screens/splash/splash_screen.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();

final appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: AppRoute.splash.path,

  routes: [
    GoRoute(
      path: AppRoute.onboarding.path,
      name: AppRoute.onboarding.name,
      builder: (context, state) => OnboardingScreen(
        onCompleted: () => context.goNamed(AppRoute.login.name),
      ),
    ),

    GoRoute(
      path: AppRoute.splash.path,
      name: AppRoute.splash.name,
      builder: (context, state) => SplashScreen(
        onCompleted: () => context.goNamed(AppRoute.onboarding.name),
      ),
    ),

    GoRoute(
      path: AppRoute.login.path,
      name: AppRoute.login.name,
      builder: (context, state) => const LoginScreen(),
    ),

    parentRoutes(_rootNavigatorKey),

    // Keep existing driver links working.
    GoRoute(
      path: '/driver',
      redirect: (context, state) =>
          state.uri.replace(path: AppRoute.driverHome.path).toString(),
    ),

    driverRoutes(_rootNavigatorKey),
  ],
);
