import 'package:flutter/material.dart';

class GLoader extends StatelessWidget {
  const GLoader({super.key, this.strokeWidth = 2});

  final double strokeWidth;

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;

    return Center(
      child: CircularProgressIndicator(
        color: onSurface,
        strokeWidth: strokeWidth,
      ),
    );
  }
}
