import 'package:flutter/material.dart';
import 'package:grocify/core/constants/colors.dart';

class GSnackbar {
  static void success(BuildContext context, String content) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(content, style: TextStyle(color: GrocifyBrand.white)),
          backgroundColor: GrocifyBrand.darkGreen,
        ),
      );
  }

  static void error(BuildContext context, String content) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(content, style: TextStyle(color: GrocifyBrand.white)),
          backgroundColor: GrocifyBrand.darkRed,
        ),
      );
  }
}
