import 'package:flutter/material.dart';
import 'package:grocify/core/common/widgets/reusable_shimmer.dart';

class GroceryListSkeleton extends StatelessWidget {
  const GroceryListSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return GShimmer(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 24),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Banner placeholder
            Container(
              height: 150,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
            ),

            const SizedBox(height: 20),

            // Section heading
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _placeholder(width: 110, height: 14),
                _placeholder(width: 65, height: 14),
              ],
            ),

            const SizedBox(height: 16),

            // Grocery item placeholders
            Expanded(
              child: ListView.separated(
                shrinkWrap: true,
                itemCount: 4,

                separatorBuilder: (context, _) => SizedBox(height: 14),

                itemBuilder: (context, index) => Container(
                  height: 120,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _placeholder({required double width, required double height}) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
      ),
    );
  }
}
