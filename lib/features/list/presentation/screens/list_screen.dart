import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grocify/core/common/widgets/loader.dart';
import 'package:grocify/core/constants/sizes.dart';
import 'package:grocify/core/utils/show_snackbar.dart';
import 'package:grocify/features/list/presentation/widgets/banner_card.dart';
import 'package:grocify/features/list/presentation/widgets/grocery_list_skeleton.dart';
import 'package:grocify/features/list/presentation/widgets/item_card.dart';
import 'package:grocify/features/planner/presentation/bloc/grocery_bloc.dart';

class ListScreen extends StatefulWidget {
  const ListScreen({super.key});

  @override
  State<ListScreen> createState() => _ListScreenState();
}

class _ListScreenState extends State<ListScreen> {
  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 24),
        child: BlocConsumer<GroceryBloc, GroceryState>(
          listener: (context, state) {
            if (state.errorMessage != null) {
              GSnackbar.error(context, state.errorMessage!);
            }
          },
          builder: (context, state) {
            final groceries = state.groceries;
            final totalGroceries = groceries.length;
            final totalPending = groceries
                .where((grocery) => grocery.status == "pending")
                .toList();

            final totalCompleted = groceries
                .where((grocery) => grocery.status == "completed")
                .toList()
                .length;

            // Still loading
            if (!state.hasLoadedGroceries) {
              return GroceryListSkeleton();
            }

            if (totalPending.isEmpty) {
              return Padding(
                padding: .symmetric(vertical: 14),
                child: Column(
                  children: [
                    // Banner
                    GBannerCard(totalPending: 0, totalCompleted: 0),
                    SizedBox(height: 14),
                    Text(
                      'You have no active groceries',
                      style: TextStyle(
                        fontSize: GSize.fontLg,
                        color: onSurface,
                      ),
                    ),
                  ],
                ),
              );
            }

            return Column(
              children: [
                // Banner
                GBannerCard(
                  totalPending: totalPending.length,
                  totalCompleted: totalCompleted,
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  child: DefaultTextStyle(
                    style: TextStyle(color: onSurface),
                    child: Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        Text('SHOPPING ITEMS', style: TextStyle(fontSize: 12)),

                        Text(
                          '$totalGroceries active',
                          style: TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ),

                Expanded(
                  child: ListView.separated(
                    shrinkWrap: true,

                    itemCount: totalPending.length,
                    separatorBuilder: (context, _) => SizedBox(height: 14),
                    itemBuilder: (context, index) {
                      final grocery = totalPending[index];
                      return GItemCard(grocery: grocery);
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
