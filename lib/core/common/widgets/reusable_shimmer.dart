import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class GShimmer extends StatelessWidget {
  final Widget child;

  const GShimmer({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Shimmer.fromColors(
      baseColor: isDark ? Colors.grey.shade800 : Colors.grey.shade300,
      highlightColor: isDark ? Colors.grey.shade700 : Colors.grey.shade100,
      period: const Duration(milliseconds: 1500),
      child: child,
    );
  }
}
