import 'package:flutter/material.dart';
import 'package:grocify/core/constants/colors.dart';

abstract final class GBottomNavigationBarTheme {
  static final lightBottomNavigationBarTheme = NavigationBarThemeData(
    backgroundColor: GrocifyLightColors.background,
    indicatorColor: GrocifyLightColors.primary.withValues(alpha: 0.15),
    iconTheme: WidgetStateProperty.resolveWith<IconThemeData?>((
      Set<WidgetState> states,
    ) {
      if (states.contains(WidgetState.selected)) {
        return IconThemeData(color: GrocifyLightColors.primary);
      }
      return IconThemeData(color: GrocifyLightColors.black);
    }),
    labelTextStyle: WidgetStateProperty.resolveWith<TextStyle?>((
      Set<WidgetState> states,
    ) {
      if (states.contains(WidgetState.selected)) {
        return TextStyle(color: GrocifyLightColors.primary);
      }

      return TextStyle(color: GrocifyLightColors.black);
    }),
  );

  static final darkBottomNavigationBarTheme = NavigationBarThemeData(
    backgroundColor: GrocifyDarkColors.background,
    indicatorColor: Colors.white12,
    iconTheme: WidgetStateProperty.resolveWith<IconThemeData?>((
      Set<WidgetState> states,
    ) {
      if (states.contains(WidgetState.selected)) {
        return IconThemeData(color: GrocifyDarkColors.primary);
      }
      return IconThemeData(color: GrocifyDarkColors.onSurface);
    }),
    labelTextStyle: WidgetStateProperty.resolveWith<TextStyle?>((
      Set<WidgetState> states,
    ) {
      if (states.contains(WidgetState.selected)) {
        return TextStyle(color: GrocifyDarkColors.onSurface);
      }

      return TextStyle(color: GrocifyDarkColors.onSurface);
    }),
  );
}
