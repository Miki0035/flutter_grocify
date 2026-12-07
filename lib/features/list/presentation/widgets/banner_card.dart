import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:grocify/core/constants/colors.dart';
import 'package:grocify/core/constants/sizes.dart';

class GBannerCard extends StatelessWidget {
  const GBannerCard({
    super.key,
    required this.totalPending,
    required this.totalCompleted,
  });

  final int totalPending;
  final int totalCompleted;

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    final onPrimary = Theme.of(context).colorScheme.onPrimary;
    final progressBarColor = Theme.of(context).colorScheme.surface;

    return Container(
      width: .infinity,
      padding: .symmetric(horizontal: 14, vertical: 22),
      decoration: BoxDecoration(color: primary, borderRadius: .circular(18)),
      child: DefaultTextStyle(
        style: TextStyle(color: onPrimary),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Text(
              'TODAY',
              style: GoogleFonts.comfortaa(
                fontWeight: .w300,
                letterSpacing: 1.1,
                fontSize: GSize.fontSm,
              ),
            ),

            SizedBox(height: 8),

            Text(
              'Your Grocery Board',
              style: GoogleFonts.comfortaa(
                textStyle: TextStyle(fontWeight: .w900, fontSize: 28),
              ),
            ),

            SizedBox(height: 8),

            Text.rich(
              TextSpan(
                style: TextStyle(fontSize: GSize.fontSm),
                children: [
                  TextSpan(text: '$totalPending pending . '),
                  TextSpan(text: '$totalCompleted completed'),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: LinearProgressIndicator(
                value: 0.5,
                color: progressBarColor,
                borderRadius: .circular(50),
                minHeight: 10,
                backgroundColor: GrocifyBrand.greenSoft,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
