import 'package:material_ui/material_ui.dart';
import 'package:sahayatra/core/theme/app_icons.dart';
import 'package:sahayatra/core/theme/app_tokens.dart';

abstract final class AppPalette {
  static const Color brand = Color(0xFF1565C0);
}

abstract final class AppTheme {
  static ThemeData get lightTheme => _build(Brightness.light);
  static ThemeData get darkTheme => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final scheme = ColorScheme.fromSeed(
      seedColor: AppPalette.brand,
      brightness: brightness,
    );
    const buttonShape = WidgetStatePropertyAll<OutlinedBorder>(
      RoundedRectangleBorder(borderRadius: AppRadius.all),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: brightness == Brightness.light
          ? scheme.copyWith(primary: AppPalette.brand)
          : scheme,

      actionIconTheme: ActionIconThemeData(
        backButtonIconBuilder: (context) => AppIcons.back,
      ),

      filledButtonTheme: const FilledButtonThemeData(
        style: ButtonStyle(
          minimumSize: WidgetStatePropertyAll(Size(160, 50)),
          shape: buttonShape,
        ),
      ),

      segmentedButtonTheme: const SegmentedButtonThemeData(
        style: ButtonStyle(shape: buttonShape),
      ),

      inputDecorationTheme: const InputDecorationThemeData(
        border: OutlineInputBorder(borderRadius: AppRadius.all),
      ),

      navigationBarTheme: const NavigationBarThemeData(
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      ),

      progressIndicatorTheme: const ProgressIndicatorThemeData(
        strokeCap: StrokeCap.round,
        strokeWidth: 3,
      ),
    );
  }
}
