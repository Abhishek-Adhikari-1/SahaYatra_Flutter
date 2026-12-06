import 'package:material_ui/material_ui.dart';
import 'package:sahayatra/screens/auth/login_screen.dart';
import 'package:sahayatra/screens/splash/splash_screen.dart';

class SahaYatraApp extends StatelessWidget {
  const SahaYatraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "SahaYatra",
      debugShowCheckedModeBanner: false,
      home: const LoginScreen(),
    );
  }
}
