import 'package:flutter/material.dart';
import 'package:grocify/core/constants/sizes.dart';
import 'package:grocify/features/grocery/domain/entities/grocery.dart';
import 'package:grocify/features/grocery/presentation/screens/planner/widgets/activity_card.dart';

class GInsightStats extends StatelessWidget {
  const GInsightStats({super.key, required this.groceries});

  final List<Grocery> groceries;

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(
      context,
    ).colorScheme.onSurface.withValues(alpha: 0.6);

    //
    final pending = groceries
        .where((grocery) => grocery.status == "pending")
        .toList()
        .length;

    final completed = groceries
        .where((grocery) => grocery.status == "completed")
        .toList()
        .length;

    final total = groceries.length;

    return Row(
      spacing: 8,
      mainAxisAlignment: .spaceBetween,
      children: [
        GActivityCard(
          type: 'PENDING',
          typeFontColor: onSurface,
          typeLetterSpacing: 2,
          amountfontSize: GSize.fontLg,
          amount: pending,
          icon: Icons.watch_later_outlined,
        ),
        GActivityCard(
          type: 'COMPLETED',
          typeFontColor: onSurface,
          typeLetterSpacing: 2,
          amount: completed,
          icon: Icons.check,
          amountfontSize: GSize.fontLg,
        ),

        GActivityCard(
          type: 'TOTAL',
          typeFontColor: onSurface,
          typeLetterSpacing: 2,
          amount: total,
          icon: Icons.layers,
          amountfontSize: GSize.fontLg,
        ),
      ],
    );
  }
}
