import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sahayatra/core/router/app_route.dart';
import 'package:sahayatra/core/theme/app_icons.dart';
import 'package:sahayatra/core/widgets/app_navigation_shell.dart';
import 'package:sahayatra/screens/parent/alerts/parent_alerts_screen.dart';
import 'package:sahayatra/screens/parent/home/parent_home_screen.dart';
import 'package:sahayatra/screens/parent/profile/edit_profile_screen.dart';
import 'package:sahayatra/screens/parent/profile/parent_profile_screen.dart';
import 'package:sahayatra/screens/parent/track/parent_track_screen.dart';

StatefulShellRoute parentRoutes(GlobalKey<NavigatorState> rootNavigatorKey) {
  final parentTabs = [
    (
      label: "Home",
      icon: AppIcons.home,
      selectedIcon: AppIcons.homeSelected,

      routes: [
        GoRoute(
          path: AppRoute.parentHome.path,
          name: AppRoute.parentHome.name,
          builder: (context, state) => const ParentHomeScreen(),
        ),
      ],
    ),

    (
      label: "Track",
      icon: AppIcons.track,
      selectedIcon: AppIcons.trackSelected,

      routes: [
        GoRoute(
          path: AppRoute.parentTrack.path,
          name: AppRoute.parentTrack.name,
          builder: (context, state) => const ParentTrackScreen(),
        ),
      ],
    ),

    (
      label: "Alerts",
      icon: AppIcons.alerts,
      selectedIcon: AppIcons.alertsSelected,

      routes: [
        GoRoute(
          path: AppRoute.parentAlerts.path,
          name: AppRoute.parentAlerts.name,
          builder: (context, state) => const ParentAlertsScreen(),
        ),
      ],
    ),

    (
      label: "Profile",
      icon: AppIcons.profile,
      selectedIcon: AppIcons.profileSelected,

      routes: [
        GoRoute(
          path: AppRoute.parentProfile.path,
          name: AppRoute.parentProfile.name,
          builder: (context, state) => const ParentProfileScreen(),

          routes: [
            GoRoute(
              path: AppRoute.parentProfileEdit.path,
              name: AppRoute.parentProfileEdit.name,
              parentNavigatorKey: rootNavigatorKey,
              builder: (context, state) => const EditProfileScreen(),
            ),
          ],
        ),
      ],
    ),
  ];

  return StatefulShellRoute.indexedStack(
    builder: (context, state, navigationShell) => AppNavigationShell(
      navigationShell: navigationShell,
      destinations: [
        for (final tab in parentTabs)
          NavigationDestination(
            icon: tab.icon,
            selectedIcon: tab.selectedIcon,
            label: tab.label,
          ),
      ],
    ),

    branches: [
      for (final tab in parentTabs) StatefulShellBranch(routes: tab.routes),
    ],
  );
}
