import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sahayatra/core/router/app_route.dart';
import 'package:sahayatra/core/widgets/app_navigation_shell.dart';
import 'package:sahayatra/screens/driver/home/driver_home_screen.dart';
import 'package:sahayatra/screens/driver/profile/driver_profile_screen.dart';
import 'package:sahayatra/screens/driver/route/driver_route_screen.dart';
import 'package:sahayatra/screens/driver/students/driver_students_screen.dart';

StatefulShellRoute driverRoutes(GlobalKey<NavigatorState> rootNavigatorKey) {
  final driverTabs = [
    (
      label: DriverHomeScreen.label,
      icon: DriverHomeScreen.icon,
      selectedIcon: DriverHomeScreen.selectedIcon,
      routes: [
        GoRoute(
          path: AppRoute.driverHome.path,
          name: AppRoute.driverHome.name,
          builder: (context, state) => const DriverHomeScreen(),
        ),
      ],
    ),

    (
      label: DriverStudentsScreen.label,
      icon: DriverStudentsScreen.icon,
      selectedIcon: DriverStudentsScreen.selectedIcon,
      routes: [
        GoRoute(
          path: AppRoute.driverStudents.path,
          name: AppRoute.driverStudents.name,
          builder: (context, state) => const DriverStudentsScreen(),
        ),
      ],
    ),

    (
      label: DriverRouteScreen.label,
      icon: DriverRouteScreen.icon,
      selectedIcon: DriverRouteScreen.selectedIcon,
      routes: [
        GoRoute(
          path: AppRoute.driverRoute.path,
          name: AppRoute.driverRoute.name,
          builder: (context, state) => const DriverRouteScreen(),
        ),
      ],
    ),

    (
      label: DriverProfileScreen.label,
      icon: DriverProfileScreen.icon,
      selectedIcon: DriverProfileScreen.selectedIcon,
      routes: [
        GoRoute(
          path: AppRoute.driverProfile.path,
          name: AppRoute.driverProfile.name,
          builder: (context, state) => const DriverProfileScreen(),
        ),
      ],
    ),
  ];

  return StatefulShellRoute.indexedStack(
    builder: (context, state, navigationShell) => AppNavigationShell(
      navigationShell: navigationShell,
      destinations: [
        for (final tab in driverTabs)
          NavigationDestination(
            icon: Icon(tab.icon),
            selectedIcon: Icon(tab.selectedIcon),
            label: tab.label,
          ),
      ],
    ),
    branches: [
      for (final tab in driverTabs) StatefulShellBranch(routes: tab.routes),
    ],
  );
}
