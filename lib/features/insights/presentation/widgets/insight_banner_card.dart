import 'package:flutter/material.dart';
import 'package:grocify/core/constants/colors.dart';
import 'package:grocify/core/constants/sizes.dart';

class GInsightUserInfo extends StatelessWidget {
  const GInsightUserInfo({super.key});

  @override
  Widget build(BuildContext context) {
    final surface = Theme.of(context).colorScheme.surface;
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final outlineVariant = Theme.of(context).colorScheme.outlineVariant;
    final iconBgColor = Theme.of(context).brightness == Brightness.dark
        ? GrocifyDarkColors.darkRed
        : GrocifyLightColors.lightRed;
    return Container(
      padding: .symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: surface,
        border: .all(color: outlineVariant),
        borderRadius: .circular(20),
      ),
      child: Row(
        mainAxisAlignment: .spaceBetween,
        children: [
          // PROFILE AVATAR + PROFILE DATA
          Row(
            children: [
              // PROFILE AVATAR
              Container(
                width: 48,
                height: 48,
                padding: .all(8),
                decoration: BoxDecoration(
                  color: Colors.blue.shade900,
                  borderRadius: .circular(18),
                ),
                child: Center(
                  child: Text(
                    'B',
                    style: TextStyle(
                      color: GrocifyBrand.white,
                      fontWeight: .w900,
                      fontSize: GSize.fontLg,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 14),
              // PROFILE DATA
              DefaultTextStyle(
                style: TextStyle(color: onSurface),
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      'SIGNED IN AS',
                      style: TextStyle(
                        letterSpacing: 1.9,
                        fontSize: GSize.fontXs,
                      ),
                    ),
                    SizedBox(height: 4),

                    Text(
                      'Mikiyas Kebede',
                      style: TextStyle(
                        fontWeight: .w600,
                        fontSize: GSize.fontLg,
                      ),
                    ),
                    SizedBox(height: 4),

                    Text(
                      'testemail@gmail.com',
                      style: TextStyle(
                        fontSize: GSize.fontSm,
                        color: onSurface,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          // LOGOUT BUTTON
          IconButton(
            onPressed: () {},
            iconSize: GSize.iconMd,
            style: IconButton.styleFrom(
              backgroundColor: iconBgColor,
              shape: RoundedRectangleBorder(borderRadius: .circular(8)),
              minimumSize: Size(32, 32),
            ),
            icon: Icon(Icons.logout, color: GrocifyLightColors.darkRed),
          ),
        ],
      ),
    );
  }
}
