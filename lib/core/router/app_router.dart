import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sahayatra/core/router/app_route.dart';
import 'package:sahayatra/core/widgets/app_navigation_shell.dart';
import 'package:sahayatra/screens/auth/login_screen.dart';
import 'package:sahayatra/screens/onboarding/onboarding_screen.dart';
import 'package:sahayatra/screens/parent/alerts/parent_alerts_screen.dart';
import 'package:sahayatra/screens/parent/home/parent_home_screen.dart';
import 'package:sahayatra/screens/parent/profile/edit_profile_screen.dart';
import 'package:sahayatra/screens/parent/profile/parent_profile_screen.dart';
import 'package:sahayatra/screens/parent/track/parent_track_screen.dart';
import 'package:sahayatra/screens/splash/splash_screen.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();

final _parentTabs = [
  (
    label: ParentHomeScreen.label,
    icon: ParentHomeScreen.icon,
    selectedIcon: ParentHomeScreen.selectedIcon,

    routes: [
      GoRoute(
        path: AppRoute.parentHome.path,
        name: AppRoute.parentHome.name,
        builder: (context, state) => const ParentHomeScreen(),
      ),
    ],
  ),

  (
    label: ParentTrackScreen.label,
    icon: ParentTrackScreen.icon,
    selectedIcon: ParentTrackScreen.selectedIcon,

    routes: [
      GoRoute(
        path: AppRoute.parentTrack.path,
        name: AppRoute.parentTrack.name,
        builder: (context, state) => const ParentTrackScreen(),
      ),
    ],
  ),

  (
    label: ParentAlertsScreen.label,
    icon: ParentAlertsScreen.icon,
    selectedIcon: ParentAlertsScreen.selectedIcon,

    routes: [
      GoRoute(
        path: AppRoute.parentAlerts.path,
        name: AppRoute.parentAlerts.name,
        builder: (context, state) => const ParentAlertsScreen(),
      ),
    ],
  ),

  (
    label: ParentProfileScreen.label,
    icon: ParentProfileScreen.icon,
    selectedIcon: ParentProfileScreen.selectedIcon,

    routes: [
      GoRoute(
        path: AppRoute.parentProfile.path,
        name: AppRoute.parentProfile.name,
        builder: (context, state) => const ParentProfileScreen(),

        routes: [
          GoRoute(
            path: AppRoute.parentProfileEdit.path,
            name: AppRoute.parentProfileEdit.name,
            parentNavigatorKey: _rootNavigatorKey,
            builder: (context, state) => const EditProfileScreen(),
          ),
        ],
      ),
    ],
  ),
];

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

    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) => AppNavigationShell(
        navigationShell: navigationShell,
        destinations: [
          for (final tab in _parentTabs)
            NavigationDestination(
              icon: Icon(tab.icon),
              selectedIcon: Icon(tab.selectedIcon),
              label: tab.label,
            ),
        ],
      ),

      branches: [
        for (final tab in _parentTabs) StatefulShellBranch(routes: tab.routes),
      ],
    ),
  ],
);
