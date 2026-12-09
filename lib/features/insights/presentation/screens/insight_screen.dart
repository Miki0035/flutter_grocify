import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grocify/core/common/widgets/loader.dart';
import 'package:grocify/core/constants/sizes.dart';
import 'package:grocify/core/utils/show_snackbar.dart';
import 'package:grocify/features/auth/presentation/bloc/auth_cubit.dart';
import 'package:grocify/features/insights/presentation/widgets/insight_user_info_banner_card.dart';
import 'package:grocify/features/insights/presentation/widgets/insight_priority_card.dart';
import 'package:grocify/features/insights/presentation/widgets/insight_progress_bar.dart';
import 'package:grocify/features/insights/presentation/widgets/insight_progress_container.dart';
import 'package:grocify/features/insights/presentation/widgets/insight_stats_container.dart';
import 'package:grocify/features/planner/domain/entities/grocery.dart';
import 'package:grocify/features/planner/presentation/bloc/grocery_bloc.dart';

class InsightScreen extends StatelessWidget {
  const InsightScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Width Of Device
    final width = MediaQuery.sizeOf(context).width;

    final backgroundColor = Theme.of(
      context,
    ).colorScheme.outlineVariant.withValues(alpha: 0.2);

    final primary = Theme.of(context).colorScheme.primary;
    final onPrimary = Theme.of(context).colorScheme.onPrimary;

    // User
    final user = context.read<AuthCubit>().state.user;
    final groceryState = context.read<GroceryBloc>().state;
    final groceries = switch (groceryState) {
      GroceryGetAllGrocerySuccess(:final groceries) => groceries,
      _ => <Grocery>[],
    };

    final totalHighPriority = groceries
        .where(
          (grocery) =>
              grocery.priority == "high" && grocery.status == "pending",
        )
        .toList()
        .length;

    final completed = groceries
        .where((grocery) => grocery.status == "completed")
        .length;
    final pending = groceries
        .where((grocery) => grocery.status == "pending")
        .length;

    final completionRate = (completed / (completed + pending)) * 100;

    return SafeArea(
      child: SingleChildScrollView(
        child: Container(
          padding: .all(24),
          decoration: BoxDecoration(color: backgroundColor),
          child: Column(
            children: [
              GInsightUserInfo(username: user!.name, email: user.email),
              SizedBox(height: 24),

              GInsightStats(groceries: groceries),
              SizedBox(height: 20),

              GInsightProgressIndicator(
                progressColor: primary,
                amountColor: primary,
                type: 'Completion rate',
                amount: '$completionRate%',
                hasBorder: true,
                hasPadding: true,
                padding: 8,
                value: 0.4,
              ),

              SizedBox(height: 20),

              GInsightProgressCategoryContainer(groceries: groceries),

              SizedBox(height: 18),

              GInsightPriorityCard(totalHighPriority: totalHighPriority),

              // CLEAR BUTTON
              Container(
                width: width * 0.8,
                padding: .symmetric(vertical: 24),
                child: BlocConsumer<GroceryBloc, GroceryState>(
                  listener: (context, state) {
                    if (state is GroceryDeleteCompletedGroceriesFailure) {
                      GSnackbar.error(context, state.message);
                    } else if (state
                        is GroceryDeleteCompletedGroceriesSuccess) {
                      GSnackbar.success(
                        context,
                        "Cleared all completed groceries.",
                      );
                    }
                  },
                  builder: (context, state) {
                    return ElevatedButton(
                      onPressed: () {
                        final ownerId = context
                            .read<AuthCubit>()
                            .state
                            .user!
                            .id;

                        context.read<GroceryBloc>().add(
                          GroceryDeleteAllCompletedGroceries(ownerId: ownerId),
                        );

                        context.read<GroceryBloc>().add(
                          GroceryGetAllGroceries(ownerId: ownerId),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primary,
                        padding: .symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: .circular(14),
                        ),
                      ),
                      child: state is GroceryLoading
                          ? GLoader()
                          : Text(
                              'Clear completed items',
                              style: TextStyle(
                                color: onPrimary,
                                fontSize: GSize.fontMd,
                              ),
                            ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
