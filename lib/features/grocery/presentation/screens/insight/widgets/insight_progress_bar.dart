import 'package:flutter/material.dart';
import 'package:grocify/core/constants/colors.dart';
import 'package:grocify/core/constants/sizes.dart';

class GInsightProgressIndicator extends StatelessWidget {
  const GInsightProgressIndicator({
    super.key,
    required this.progressColor,
    required this.type,
    required this.amount,
    this.hasPadding = false,
    this.hasBorder = false,
    this.padding = 4,
    required this.value,
    this.amountColor,
  });

  final String type;
  final String amount;
  final num value;

  final Color progressColor;
  final Color? amountColor;

  final bool hasPadding;
  final bool hasBorder;

  final double padding;

  @override
  Widget build(BuildContext context) {
    final surface = Theme.of(context).colorScheme.surface;
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final outlineVariant = Theme.of(context).colorScheme.outlineVariant;

    return Padding(
      padding: .symmetric(vertical: padding),
      child: Container(
        padding: hasPadding ? .all(12) : null,
        decoration: hasBorder
            ? BoxDecoration(
                color: surface,
                border: .all(color: outlineVariant, width: 2),
                borderRadius: .circular(18),
              )
            : null,
        child: Column(
          children: [
            Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                Text(type, style: TextStyle(color: onSurface)),

                Text(
                  amount,
                  style: TextStyle(
                    fontSize: GSize.fontMd,
                    color: amountColor ?? onSurface,
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),
            LinearProgressIndicator(
              value: value.toDouble(),
              color: progressColor,
              borderRadius: .circular(50),
              minHeight: 10,
              backgroundColor: GrocifyBrand.greenSoft,
            ),
          ],
        ),
      ),
    );
  }
}
