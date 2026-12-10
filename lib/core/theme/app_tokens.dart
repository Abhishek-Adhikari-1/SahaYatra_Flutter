library;

import 'package:material_ui/material_ui.dart';

// Design tokens: the one place to change spacing, radius, sizes, opacity and motion.

// Spacing scale (4 dp grid).
abstract final class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;

  // Horizontal page gutter.
  static const double page = xl;
}

// Corner radius shared by buttons, inputs, cards, chips, dialogs and sheets.
abstract final class AppRadius {
  static const double value = 12;

  // Bottom corners of the brand header.
  static const double hero = 24;

  static const BorderRadius all = BorderRadius.all(Radius.circular(value));
}

abstract final class AppSizes {
  // Height of every button and input, so they line up in a row.
  static const double control = 52;

  // Outline width of inputs and outlined buttons.
  static const double border = 1;

  // Icon inside a button, and the spinner that replaces the label.
  static const double icon = 20;
  static const double iconStroke = 2;

  // App logo on the brand header.
  static const double logo = 55;
}

abstract final class AppOpacity {
  // Faint oversized icons behind the brand header content.
  static const double headerGlyph = 0.08;

  // The tinted box around the logo: its fill and its outline.
  static const double logoFill = 0.1;
  static const double logoBorder = 0.2;

  // Secondary line (tagline) on the brand colour.
  static const double onBrandSecondary = 0.85;
}

abstract final class AppDurations {
  // The login form fading between parent and driver.
  static const modeSwitch = Duration(milliseconds: 200);

  // Page transitions in onboarding.
  static const onboarding = Duration(milliseconds: 300);
}
