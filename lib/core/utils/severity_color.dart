import 'package:flutter/material.dart';
import 'package:grocify/core/constants/colors.dart';

enum SeverityLevel { low, medium, high }

@immutable
class ButtonColorPair {
  final Color background;
  final Color foreground;

  const ButtonColorPair({required this.background, required this.foreground});
}

@immutable
class AdaptiveSeverityColors {
  final ButtonColorPair lightMode;
  final ButtonColorPair darkMode;

  const AdaptiveSeverityColors({
    required this.lightMode,
    required this.darkMode,
  });

  ButtonColorPair resolve(Brightness brightness) {
    return brightness == Brightness.dark ? darkMode : lightMode;
  }
}

abstract final class SeverityPalette {
  static const low = AdaptiveSeverityColors(
    lightMode: ButtonColorPair(
      background: GrocifyLightColors.greenSoft, // Soft green container
      foreground: GrocifyLightColors
          .darkGreen, // Dark green icon (Colors.green.shade900)
    ),
    darkMode: ButtonColorPair(
      background: GrocifyDarkColors.greenSoft, // Deep muted green container
      foreground: GrocifyDarkColors
          .darkGreen, // Bright green icon (Colors.green.shade300)
    ),
  );

  static const medium = AdaptiveSeverityColors(
    lightMode: ButtonColorPair(
      background: Color(0xFFFFF8E1), // Soft amber/yellow container
      foreground: Color(
        0xFFE65100,
      ), // Deep amber/orange icon for readable contrast
    ),
    darkMode: ButtonColorPair(
      background: Color(0xFF33260D), // Deep muted amber container
      foreground: Color(0xFFFFD54F), // Bright amber icon
    ),
  );

  static const high = AdaptiveSeverityColors(
    lightMode: ButtonColorPair(
      background: GrocifyLightColors.lightRed, // Soft red container
      foreground: GrocifyLightColors.darkRed, // Dark red icon
    ),
    darkMode: ButtonColorPair(
      background: GrocifyDarkColors.darkRed, // Deep muted red container
      foreground:
          GrocifyDarkColors.lightRed, // Bright red icon (Colors.red.shade300)
    ),
  );

  static ButtonColorPair of(
    BuildContext context, {
    required SeverityLevel level,
  }) {
    final brightness = Theme.of(context).brightness;
    return switch (level) {
      SeverityLevel.low => low.resolve(brightness),
      SeverityLevel.medium => medium.resolve(brightness),
      SeverityLevel.high => high.resolve(brightness),
    };
  }
}
