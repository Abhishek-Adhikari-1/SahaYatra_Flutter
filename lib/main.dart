import 'package:material_ui/material_ui.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:sahayatra/app.dart';

Future<void> main() async {
  WidgetsBinding binding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: binding);

  await Future.delayed(const Duration(milliseconds: 1000));

  FlutterNativeSplash.remove();
  runApp(SahaYatraApp());
}
