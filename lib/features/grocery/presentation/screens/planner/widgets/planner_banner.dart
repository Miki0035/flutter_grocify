import 'package:flutter/material.dart';
import 'package:grocify/core/constants/colors.dart';
import 'package:grocify/core/constants/sizes.dart';
import 'package:grocify/features/grocery/presentation/screens/planner/widgets/activity_card.dart';

class GPlannerBanner extends StatelessWidget {
  const GPlannerBanner({
    super.key,
    required this.pending,
    required this.highPriority,
    required this.total,
  });

  final int pending;
  final int highPriority;
  final int total;

  @override
  Widget build(BuildContext context) {
    final surface = Theme.of(context).colorScheme.surface;
    final outlineVariant = Theme.of(context).colorScheme.outlineVariant;
    final primary = Theme.of(context).colorScheme.primary;
    final white = GrocifyBrand.white;
    final onSurface = Theme.of(context).colorScheme.onSurface;

    return Container(
      padding: .symmetric(vertical: 24, horizontal: 12),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: .circular(20),
        border: .all(color: outlineVariant, width: 2),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: .spaceBetween,
            crossAxisAlignment: .start,
            children: [
              // LEFT
              Expanded(
                child: DefaultTextStyle(
                  style: TextStyle(color: onSurface),
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Text(
                        'GROCERY PLANNER',
                        style: TextStyle(fontWeight: .w300, letterSpacing: 1.5),
                      ),
                      SizedBox(height: 8),

                      Text(
                        'Plan smarter, shop \ncalmer.',
                        style: TextStyle(
                          fontWeight: .w900,
                          fontSize: GSize.fontXl,
                          letterSpacing: 1.2,
                        ),
                      ),
                      SizedBox(height: 12),
                      Text(
                        'Organize your next grocery run with categories,\n'
                        'quantities,and priority in one place',
                        style: TextStyle(fontSize: GSize.fontSm),
                      ),
                    ],
                  ),
                ),
              ),

              // RIGHT
              IconButton(
                iconSize: 24,
                constraints: BoxConstraints(minWidth: 24),
                style: IconButton.styleFrom(
                  backgroundColor: primary,
                  padding: .all(8),
                  shape: RoundedRectangleBorder(borderRadius: .circular(8)),
                ),
                onPressed: () {},
                icon: Icon(Icons.auto_fix_high, color: white),
              ),
            ],
          ),

          SizedBox(height: 12),

          // CARD COTNAINER
          Row(
            spacing: 8,
            children: [
              GActivityCard(type: 'PENDING', amount: pending),
              GActivityCard(type: 'HIGH PRIORITY', amount: highPriority),

              GActivityCard(type: 'UNITS', amount: total),
            ],
          ),
        ],
      ),
    );
  }
}
