library;

import 'package:material_ui/material_ui.dart';

abstract final class AppSpacing {
  static const xs = 4.0;
  static const sm = 8.0;
  static const md = 12.0;
  static const lg = 16.0;
  static const xl = 24.0;
  static const xxl = 32.0;

  // Horizontal page gutter.
  static const double page = lg;
}

// Corner radius shared by buttons, inputs, cards, chips, dialogs, sheets, etc
abstract final class AppRadius {
  static const value = 12.0; // the ONE radius for buttons, fields, cards
  static const hero = 24.0; // BrandHeader bottom corners
  static const BorderRadius all = BorderRadius.all(Radius.circular(value));
}

abstract final class AppSizes {
  static const control = 52.0; // button / field height
  static const border = 1.0;
  static const logo = 55.0;
}
