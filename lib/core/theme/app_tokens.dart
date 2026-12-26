library;

import 'package:material_ui/material_ui.dart';

// Design tokens: the one place to change spacing, radius, sizes, opacity, motion and assets.

abstract final class AppAssets {
  static const String logo = 'assets/images/sahayatra_logo.svg';
  static const String logoImg = 'assets/images/sahayatra_logo.png';
  static const String logoLong = 'assets/images/sahayatra_logo_long.png';
  static const String school = 'assets/images/school.svg';

  static const AssetImage logoLongImage = AssetImage(logoLong);
  static const AssetImage logoImage = AssetImage(logoImg);
}

// Spacing scale (4 dp grid).
abstract final class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;

  // Horizontal page gutter.
  static const double page = md;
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
  static const double logo = 100;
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

  static const splashEntrance = Duration(milliseconds: 700);
  static const splashHold = Duration(milliseconds: 2000);

  static const mediumAnimation = Duration(milliseconds: 350);
}
