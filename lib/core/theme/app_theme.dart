import 'package:material_ui/material_ui.dart';
import 'package:sahayatra/core/theme/app_icons.dart';
import 'package:sahayatra/core/theme/app_tokens.dart';

abstract final class AppPalette {
  static const Color brand = Color(0xFF1565C0);
}

abstract final class AppTheme {
  static const _fontFamily = 'Figtree';

  static ThemeData get lightTheme => _build(Brightness.light);
  static ThemeData get darkTheme => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final scheme =
        ColorScheme.fromSeed(
          seedColor: AppPalette.brand,
          brightness: brightness,
        ).copyWith(
          primary: brightness == Brightness.light ? AppPalette.brand : null,
        );
    const buttonShape = WidgetStatePropertyAll<OutlinedBorder>(
      RoundedRectangleBorder(borderRadius: AppRadius.all),
    );
    final pressColor = scheme.primary.withValues(alpha: 0.05);
    final pressOverlay = WidgetStateProperty.resolveWith<Color?>(
      (states) => states.contains(WidgetState.pressed) ? pressColor : null,
    );
    final pressStyle = ButtonStyle(overlayColor: pressOverlay);

    return ThemeData(
      useMaterial3: true,
      fontFamily: _fontFamily,
      brightness: brightness,
      colorScheme: scheme,
      splashColor: pressColor,
      highlightColor: scheme.primary.withValues(alpha: 0.04),

      actionIconTheme: ActionIconThemeData(
        backButtonIconBuilder: (context) => AppIcons.back,
      ),

      textButtonTheme: TextButtonThemeData(style: pressStyle),
      iconButtonTheme: IconButtonThemeData(style: pressStyle),
      filledButtonTheme: FilledButtonThemeData(
        style: ButtonStyle(
          minimumSize: const WidgetStatePropertyAll(Size(160, 50)),
          shape: buttonShape,
          overlayColor: WidgetStateProperty.resolveWith<Color?>(
            (states) => states.contains(WidgetState.pressed)
                ? scheme.primaryContainer.withValues(alpha: 0.12)
                : null,
          ),
        ),
      ),

      segmentedButtonTheme: SegmentedButtonThemeData(
        style: pressStyle.copyWith(shape: buttonShape),
      ),

      inputDecorationTheme: const InputDecorationThemeData(
        border: OutlineInputBorder(borderRadius: AppRadius.all),
      ),

      navigationBarTheme: NavigationBarThemeData(
        overlayColor: pressOverlay,
        backgroundColor: brightness == Brightness.light
            ? scheme.primary.withValues(alpha: 0.06)
            : scheme.surfaceContainer,
        indicatorColor: scheme.primaryContainer,
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            color: states.contains(WidgetState.selected)
                ? scheme.primary
                : scheme.onSurfaceVariant,
          ),
        ),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            color: selected ? scheme.primary : scheme.onSurfaceVariant,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            fontFamily: _fontFamily,
            fontSize: 12,
          );
        }),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      ),

      progressIndicatorTheme: const ProgressIndicatorThemeData(
        strokeCap: StrokeCap.round,
        strokeWidth: 3,
      ),
    );
  }
}
