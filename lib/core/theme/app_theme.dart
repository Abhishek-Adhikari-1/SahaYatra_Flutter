import 'package:material_ui/material_ui.dart';

abstract final class AppPalette {
  static const Color brand = Color(0xFF1565C0); //#1565C0
}

abstract final class AppTheme {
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
    );
  }
}
