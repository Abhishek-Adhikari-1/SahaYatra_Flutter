final class AppRoute {
  const AppRoute._({
    required this.name,
    required this.path,
  });

  final String name;
  final String path;

  static const splash = AppRoute._(name: 'splash', path: '/splash');
  static const onboarding = AppRoute._(name: 'onboarding', path: '/onboarding');
  static const login = AppRoute._(name: 'login', path: '/login');

  static const parentHome = AppRoute._(
    name: 'parentHome',
    path: '/parent/home',
  );
  static const parentTrack = AppRoute._(
    name: 'parentTrack',
    path: '/parent/track',
  );
  static const parentAlerts = AppRoute._(
    name: 'parentAlerts',
    path: '/parent/alerts',
  );
  static const parentProfile = AppRoute._(
    name: 'parentProfile',
    path: '/parent/profile',
  );

  static const parentProfileEdit = AppRoute._(
    name: 'parentProfileEdit',
    path: 'edit',
  );

  static const driverHome = AppRoute._(
    name: 'driverHome',
    path: '/driver/home',
  );

  static const driverStudents = AppRoute._(
    name: 'driverStudents',
    path: '/driver/students',
  );

  static const driverRoute = AppRoute._(
    name: 'driverRoute',
    path: '/driver/route',
  );

  static const driverProfile = AppRoute._(
    name: 'driverProfile',
    path: '/driver/profile',
  );
}
