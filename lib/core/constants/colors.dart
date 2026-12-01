import 'package:flutter/material.dart';

/// Grocify brand colors shared across themes.
abstract final class GrocifyBrand {
  // progress indicators
  static const Color progressBlue = Color(0xFF7AA8F8);
  static const Color progressGreen = Color(0xFF57B87D);
  static const Color progressPink = Color(0xFFE68BA5);
  static const Color progressPurple = Color(0xFFA97CE8);
  static const Color progressAmber = Color(0xFFE8A66C);

  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);

  static const Color darkRed = Color(0xFFF44336);
  static const Color lightRed = Color(0xFFFFCDD2);
  static const Color greenSoft = Color(0xFFD3F7E4);
  static const Color darkGreen = Color(0xFF4CAF50);
}

/// Grocify Dark Theme
abstract final class GrocifyDarkColors {
  // Backgrounds
  static const Color background = Color(0xFF171717);
  static const Color surface = Color(0xFF16271D);
  static const Color onSurface = Color(0xFFE1F2EA);
  static const Color primary = Color(0xFF39DC75);

  // Borders and dividers
  static const Color border = Color(0xFF263B30);
  static const Color divider = Color(0xFF263A32);

  // Dark Icon Colors
  static const Color darkRed = Color(0xFF542D2A);
  static const Color lightRed = Color(0xFFFFCDD2);
  static const Color greenSoft = Color(0xFFA7DBB9);
  static const Color darkGreen = Color(0xFF244C37);
}

/// Grocify Light Theme
abstract final class GrocifyLightColors {
  // Backgrounds
  static const Color background = Color(0xFFFFFFFF);
  static const Color surface = Color(0xFFFFFFFF);

  // Primary
  static const Color primary = Color(0xFF248A49);
  static const Color primaryLight = Color(0xFF18B355);

  // Borders and dividers
  static const Color border = Color(0xFFD3E9D9);
  static const Color divider = Color(0xFFE4F2E9);

  // Light Icon Colors
  static const Color darkRed = Color(0xFFF44336);
  static const Color lightRed = Color(0xFFFFCDD2);
  static const Color greenSoft = Color(0xFFD3F7E4);
  static const Color darkGreen = Color(0xFF4CAF50);
}
