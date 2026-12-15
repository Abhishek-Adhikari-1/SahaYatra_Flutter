import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sahayatra/screens/auth/login_screen.dart';
import 'package:sahayatra/screens/onboarding/onboarding_screen.dart';
import 'package:sahayatra/screens/parent/alerts/parent_alerts_screen.dart';
import 'package:sahayatra/screens/parent/home/parent_home_screen.dart';
import 'package:sahayatra/screens/parent/parent_shell.dart';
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
        path: '/parent',
        name: 'parent',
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
        path: '/parent/track',
        name: 'parentTrack',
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
        path: '/parent/alerts',
        name: 'parentAlerts',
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
        path: '/parent/profile',
        name: 'parentProfile',
        builder: (context, state) => const ParentProfileScreen(),
        routes: [
          GoRoute(
            path: 'edit',
            name: 'parentProfileEdit',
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

    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) => ParentShell(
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
