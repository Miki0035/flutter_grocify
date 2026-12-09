import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grocify/core/common/widgets/loader.dart';
import 'package:grocify/core/constants/images.dart';
import 'package:grocify/core/constants/sizes.dart';
import 'package:grocify/core/utils/show_snackbar.dart';
import 'package:grocify/features/planner/presentation/bloc/grocery_bloc.dart';
import 'package:grocify/features/planner/presentation/widgets/form/planner_form.dart';
import 'package:grocify/features/planner/presentation/widgets/planner_banner.dart';

class PlannerScreen extends StatelessWidget {
  @Preview()
  const PlannerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(
      context,
    ).colorScheme.onSurface.withValues(alpha: 0.8);

    return SafeArea(
      child: SingleChildScrollView(
        child: Padding(
          padding: .all(18),
          child: BlocConsumer<GroceryBloc, GroceryState>(
            listener: (context, state) {
              if (state is GroceryGetAllGroceryFailure) {
                GSnackbar.error(context, state.message);
              }
            },
            builder: (context, state) {
              if (state is GroceryLoading) {
                return GLoader();
              } else if (state is GroceryGetAllGrocerySuccess) {
                final pending = state.groceries
                    .where((grocery) => grocery.status == "pending")
                    .toList()
                    .length;

                final highPriority = state.groceries
                    .where((grocery) => grocery.priority == "high")
                    .toList()
                    .length;

                final total = state.groceries.length;

                return Column(
                  children: [
                    GPlannerBanner(
                      pending: pending,
                      highPriority: highPriority,
                      total: total,
                    ),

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
                );
              } else {
                return Column(
                  children: [
                    GPlannerBanner(pending: 0, highPriority: 0, total: 0),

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
                );
              }
            },
          ),
        ),
      ),
    );
  }
}
