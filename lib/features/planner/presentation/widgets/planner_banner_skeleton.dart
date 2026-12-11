import 'package:flutter/material.dart';
import 'package:grocify/core/common/widgets/reusable_shimmer.dart';

class GPlannerBannerSkeleton extends StatelessWidget {
  const GPlannerBannerSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final surface = Theme.of(context).colorScheme.surface;

    return Container(
      height: 220,
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: .spaceBetween,
            crossAxisAlignment: .start,
            children: [
              Column(
                spacing: 8,
                mainAxisAlignment: .start,
                children: [
                  _placeholder(width: 110, height: 20),
                  _placeholder(width: 110, height: 30),
                  _placeholder(width: 110, height: 20),
                ],
              ),
              _placeholder(width: 50, height: 50),
            ],
          ),

          SizedBox(height: 12),

          Expanded(
            child: Row(
              mainAxisSize: .max,
              spacing: 8,
              children: [
                _placeholder(width: 120, height: 90),
                _placeholder(width: 120, height: 90),
                _placeholder(width: 120, height: 90),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _placeholder({required double width, required double height}) {
    return GShimmer(
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(6),
        ),
      ),
    );
  }
}
