import 'package:flutter/material.dart';
import 'package:grocify/core/constants/colors.dart';
import 'package:grocify/core/utils/utils.dart';
import 'package:grocify/features/grocery/presentation/screens/insight/widgets/insight_progress_bar.dart';
import 'package:grocify/features/grocery/domain/entities/grocery.dart';

class GInsightProgressCategoryContainer extends StatelessWidget {
  const GInsightProgressCategoryContainer({super.key, required this.groceries});
  final List<Grocery> groceries;

  int getCompletedCategoryCount(String category) {
    return groceries
        .where((grocery) => grocery.category == category)
        .toList()
        .length;
  }

  int getPendingCategoryCount(String category) {
    return groceries
        .where(
          (grocery) =>
              grocery.category == category && grocery.status == "pending",
        )
        .toList()
        .length;
  }

  @override
  Widget build(BuildContext context) {
    final outlineVariant = Theme.of(context).colorScheme.outlineVariant;
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final surface = Theme.of(context).colorScheme.surface;
    // DATA

    final totalDairy = getCompletedCategoryCount("dairy");
    final diaryPending = getPendingCategoryCount("dairy");

    final totalProduce = getCompletedCategoryCount("produce");
    final producePending = getPendingCategoryCount("produce");

    final totalSnacks = getCompletedCategoryCount("snacks");
    final snacksPending = getPendingCategoryCount("snacks");

    final totalPantry = getCompletedCategoryCount("pantry");
    final pantryPending = getPendingCategoryCount("pantry");

    final totalBakery = getCompletedCategoryCount("bakery");
    final bakeryPending = getPendingCategoryCount("bakery");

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
            amount: '$totalDairy',
            // value: diaryPending / totalDairy,
            value: calculateCompletionRate(
              completed: totalDairy,
              pending: diaryPending,
            ),
          ),
          // PRODUCE
          GInsightProgressIndicator(
            progressColor: GrocifyBrand.progressGreen,
            type: 'Produce',
            amount: '$totalProduce',
            // value: producePending / totalProduce,
            value: calculateCompletionRate(
              completed: totalProduce,
              pending: producePending,
            ),
          ),

          // SNACKS
          GInsightProgressIndicator(
            progressColor: GrocifyBrand.progressPink,
            type: 'Snacks',
            amount: '$totalSnacks',
            // value: snacksPending / totalSnacks,
            value: calculateCompletionRate(
              completed: totalSnacks,
              pending: snacksPending,
            ),
          ),
          // PANTRY
          GInsightProgressIndicator(
            progressColor: GrocifyBrand.progressPurple,
            type: 'Pantry',
            amount: '$totalPantry',
            // value: pantryPending / totalPantry,
            value: calculateCompletionRate(
              completed: totalPantry,
              pending: pantryPending,
            ),
          ),
          // BACKERY
          GInsightProgressIndicator(
            progressColor: GrocifyBrand.progressAmber,
            type: 'Bakery',
            amount: '$totalBakery',
            // value: bakeryPending / totalBakery,
            value: calculateCompletionRate(
              completed: totalBakery,
              pending: bakeryPending,
            ),
          ),
        ],
      ),
    );
  }
}
