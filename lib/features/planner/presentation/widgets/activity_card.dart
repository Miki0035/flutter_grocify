import 'package:flutter/material.dart';
import 'package:grocify/core/constants/sizes.dart';

class GActivityCard extends StatelessWidget {
  const GActivityCard({
    super.key,
    required this.type,
    required this.amount,
    this.icon,
    this.amountfontSize = GSize.fontMd,
    this.typeLetterSpacing = 1.2,
    this.typeFontColor,
  });

  final String type;
  final int amount;
  final IconData? icon;
  final double amountfontSize;
  final double? typeLetterSpacing;
  final Color? typeFontColor;

  @override
  Widget build(BuildContext context) {
    final surface = Theme.of(context).colorScheme.surface;
    final outlineVariant = Theme.of(context).colorScheme.outlineVariant;
    final onSurface = Theme.of(context).colorScheme.onSurface;

    return Expanded(
      child: Container(
        padding: .all(12),
        decoration: BoxDecoration(
          color: surface,
          border: .all(color: outlineVariant, width: 2),
          borderRadius: .circular(18),
        ),
        child: DefaultTextStyle(
          style: TextStyle(color: onSurface),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              if (icon != null)
                Padding(
                  padding: .symmetric(vertical: 8),
                  child: Container(
                    padding: .all(8),
                    decoration: BoxDecoration(
                      color: outlineVariant,
                      border: .all(color: surface),
                      borderRadius: .circular(50),
                    ),
                    child: Icon(icon, color: onSurface, size: 18),
                  ),
                ),
              Text(
                type,
                style: TextStyle(
                  fontSize: GSize.fontXs,
                  letterSpacing: typeLetterSpacing,
                ),
              ),
              SizedBox(height: 12),
              Text(
                '$amount',
                style: TextStyle(fontSize: amountfontSize, fontWeight: .w600),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
