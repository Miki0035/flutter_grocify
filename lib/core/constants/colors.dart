import 'package:flutter/material.dart';

/// Grocify brand colors shared across themes.
abstract final class GrocifyBrand {
  static const Color green = Color(0xFF248A49);
  static const Color greenDark = Color(0xFF0DD667);
  static const Color greenLight = Color(0xFF70DB92);
  static const Color greenSoft = Color(0xFFD3F7E4);

  static const Color white = Color(0xFFFFFFFF);
}

/// Grocify Dark Theme
abstract final class GrocifyDarkColors {
  // Backgrounds
  static const Color background = Color(0xFF171717);
  static const Color surface = Color(0xFF16271D);
  static const Color onSurface = Color(0xFFE1F2EA);
  static const Color primary = Color(0xFF39DC75);
  static const Color onPrimary = Color(0xFF000000);

  // Borders and dividers
  static const Color border = Color(0xFF263B30);
  static const Color divider = Color(0xFF263A32);
}

/// Grocify Light Theme
abstract final class GrocifyLightColors {
  // Backgrounds
  static const Color background = Color(0xFFFFFFFF);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);

  // Primary
  static const Color primary = Color(0xFF248A49);
  static const Color primaryLight = Color(0xFF18B355);

  // Borders and dividers
  static const Color border = Color(0xFFD3E9D9);
  static const Color divider = Color(0xFFE4F2E9);

  // progress indicators
  static const Color progressBlue = Color(0xFF7AA8F8);
  static const Color progressGreen = Color(0xFF57B87D);
  static const Color progressPink = Color(0xFFE68BA5);
  static const Color progressPurple = Color(0xFFA97CE8);
  static const Color progressAmber = Color(0xFFE8A66C);
}
