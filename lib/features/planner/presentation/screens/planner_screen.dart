import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';
import 'package:grocify/core/constants/images.dart';
import 'package:grocify/core/constants/sizes.dart';
import 'package:grocify/features/planner/presentation/widgets/form/planner_form.dart';
import 'package:grocify/features/planner/presentation/widgets/planner_banner.dart';

class PlannerScreen extends StatelessWidget {
  @Preview()
  const PlannerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final surface = Theme.of(context).colorScheme.surface;

    final onSurface = Theme.of(
      context,
    ).colorScheme.onSurface.withValues(alpha: 0.8);

    return SafeArea(
      child: SingleChildScrollView(
        child: Container(
          decoration: BoxDecoration(color: surface),
          padding: .all(24),
          child: Column(
            children: [
              GPlannerBanner(),

              // IMAGE CONTAINER
              SizedBox(height: 24),

              ClipRRect(
                borderRadius: .circular(24),
                child: Image.asset(GImages.groceries, fit: .cover),
              ),

              SizedBox(height: 24),

              Row(
                children: [
                  DefaultTextStyle(
                    style: TextStyle(color: onSurface),
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Text(
                          'BUILD YOUR LIST',
                          style: TextStyle(
                            fontSize: GSize.fontMd,
                            letterSpacing: 1.1,
                            fontWeight: .w900,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Add Items with the right quality, category and urgency.',
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              SizedBox(height: 16),

              GPlanForm(),
            ],
          ),
        ),
      ),
    );
  }
}
