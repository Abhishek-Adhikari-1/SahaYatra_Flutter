import 'package:material_ui/material_ui.dart';
import 'package:sahayatra/core/theme/app_theme.dart';
import 'package:sahayatra/screens/onboarding/onboarding_screen.dart';

class SahaYatraApp extends StatelessWidget {
  const SahaYatraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "SahaYatra",
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: const OnboardingScreen(),
    );
  }
}
