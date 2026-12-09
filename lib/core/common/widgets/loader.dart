import 'package:flutter/material.dart';

class GLoader extends StatelessWidget {
  const GLoader({super.key});

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;

    return Center(child: CircularProgressIndicator(color: onSurface));
  }
}
