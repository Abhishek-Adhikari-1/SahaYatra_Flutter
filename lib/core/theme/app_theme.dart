import 'package:material_ui/material_ui.dart';
import 'package:sahayatra/core/theme/app_icons.dart';

abstract final class AppPalette {
  static const Color brand = Color(0xFF1565C0); //#1565C0
}

abstract final class AppTheme {
  static final _actionIcons = ActionIconThemeData(
    backButtonIconBuilder: (context) => AppIcons.back,
  );

  // Light theme
  static ThemeData get lightTheme {
    final scheme =
        ColorScheme.fromSeed(
          seedColor: AppPalette.brand,
          brightness: Brightness.light,
        ).copyWith(
          primary: AppPalette.brand,
        );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: scheme,
      actionIconTheme: _actionIcons,
    );
  }

  // Dark theme
  static ThemeData get darkTheme {
    final scheme = ColorScheme.fromSeed(
      seedColor: AppPalette.brand,
      brightness: Brightness.dark,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: scheme,
      actionIconTheme: _actionIcons,
    );
  }
}
