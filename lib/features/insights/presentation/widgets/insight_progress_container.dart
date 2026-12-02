import 'package:flutter/material.dart';
import 'package:grocify/core/constants/colors.dart';
import 'package:grocify/features/insights/presentation/widgets/insight_progress_bar.dart';

class GInsightProgressCategoryContainer extends StatelessWidget {
  const GInsightProgressCategoryContainer({super.key});

  @override
  Widget build(BuildContext context) {
    final outlineVariant = Theme.of(context).colorScheme.outlineVariant;
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final surface = Theme.of(context).colorScheme.surface;
    return Container(
      padding: .all(12),
      decoration: BoxDecoration(
        color: surface,
        border: .all(color: outlineVariant, width: 2),
        borderRadius: .circular(18),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: .spaceBetween,
            children: [
              Text('Items by category', style: TextStyle(color: onSurface)),

              Text(
                '5 GROUPS',
                style: TextStyle(color: onSurface, letterSpacing: 1.1),
              ),
            ],
          ),
          SizedBox(height: 8),

          // DAIRY
          GInsightProgressIndicator(
            progressColor: GrocifyBrand.progressBlue,
            type: 'Dairy',
            amount: '3',
            value: 0.5,
          ),
          // PRODUCE
          GInsightProgressIndicator(
            progressColor: GrocifyBrand.progressGreen,
            type: 'Produce',
            amount: '2',
            value: 0.3,
          ),

          // SNACKS
          GInsightProgressIndicator(
            progressColor: GrocifyBrand.progressPink,
            type: 'Snacks',
            amount: '2',
            value: 0.7,
          ),
          // PANTRY
          GInsightProgressIndicator(
            progressColor: GrocifyBrand.progressPurple,
            type: 'Pantry',
            amount: '2',
            value: 0.6,
          ),
          // BACKERY
          GInsightProgressIndicator(
            progressColor: GrocifyBrand.progressAmber,
            type: 'Bakery',
            amount: '2',
            value: 0.3,
          ),
        ],
      ),
    );
  }
}
