import 'package:flutter/material.dart';
import 'package:grocify/core/constants/colors.dart';
import 'package:grocify/core/constants/sizes.dart';
import 'package:grocify/core/common/widgets/chip.dart';

class GInsightPriorityCard extends StatelessWidget {
  const GInsightPriorityCard({super.key, required this.totalHighPriority});

  final int totalHighPriority;

  @override
  Widget build(BuildContext context) {
    final outlineVariant = Theme.of(context).colorScheme.outlineVariant;
    final surface = Theme.of(context).colorScheme.surface;
    final onSurface = Theme.of(context).colorScheme.onSurface;
    // ICON COLOR
    final iconBgColor = Theme.of(context).brightness == Brightness.dark
        ? GrocifyDarkColors.darkRed
        : GrocifyLightColors.lightRed;
    return Container(
      padding: .symmetric(vertical: 18, horizontal: 14),
      decoration: BoxDecoration(
        color: surface,
        border: .all(color: outlineVariant, width: 2),
        borderRadius: .circular(20),
      ),
      child: Row(
        mainAxisAlignment: .spaceBetween,
        crossAxisAlignment: .start,
        children: [
          // RIGHT
          DefaultTextStyle(
            style: TextStyle(color: onSurface),
            child: Column(
              spacing: 5,
              crossAxisAlignment: .start,
              children: [
                Text(
                  'High priority remanining',
                  style: TextStyle(fontSize: GSize.fontMd, fontWeight: .w600),
                ),

                Text(
                  '$totalHighPriority',
                  style: TextStyle(
                    fontSize: GSize.fontXl * 1.3,
                    fontWeight: .w800,
                  ),
                ),
                Text(
                  'Handle these first for a smoother trip.',
                  style: TextStyle(
                    fontSize: GSize.fontSm,
                    fontWeight: .w200,
                    color: onSurface,
                  ),
                ),
              ],
            ),
          ),

          // RIGHT
          GChip(
            backgroundColor: iconBgColor,
            child: Text(
              "ACTION",
              style: TextStyle(
                color: GrocifyLightColors.darkRed,
                fontSize: GSize.fontXs,
                fontWeight: .w900,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
