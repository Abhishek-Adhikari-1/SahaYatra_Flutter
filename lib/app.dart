import 'package:material_ui/material_ui.dart';
import 'package:sahayatra/core/router/app_router.dart';
import 'package:sahayatra/core/theme/app_theme.dart';

class SahaYatraApp extends StatelessWidget {
  const SahaYatraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: "SahaYatra",
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      routerConfig: appRouter,
    );
  }
}
