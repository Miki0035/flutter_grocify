import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grocify/core/constants/sizes.dart';
import 'package:grocify/core/utils/show_snackbar.dart';
import 'package:grocify/features/list/presentation/widgets/banner_card.dart';
import 'package:grocify/features/list/presentation/widgets/item_card.dart';
import 'package:grocify/features/planner/presentation/bloc/grocery_bloc.dart';

class ListScreen extends StatelessWidget {
  @Preview(name: 'List screen')
  const ListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 24),
        child: BlocConsumer<GroceryBloc, GroceryState>(
          listener: (context, state) {
            if (state is GroceryGetAllGroceryFailure) {
              GSnackbar.error(context, state.message);
            }
          },
          builder: (context, state) {
            if (state is GroceryLoading) {
              return Center(child: CircularProgressIndicator(color: onSurface));
            } else if (state is GroceryGetAllGrocerySuccess) {
              final totalGroceries = state.groceries.length;

              return Column(
                children: [
                  // Banner
                  GBannerCard(),

                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    child: DefaultTextStyle(
                      style: TextStyle(color: onSurface),
                      child: Row(
                        mainAxisAlignment: .spaceBetween,
                        children: [
                          Text(
                            'SHOPPING ITEMS',
                            style: TextStyle(fontSize: 12),
                          ),

                          Text(
                            '$totalGroceries active',
                            style: TextStyle(fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  ),

                  totalGroceries == 0
                      ? Text(
                          'You have no active grocieries',
                          style: TextStyle(
                            fontSize: GSize.fontLg,
                            color: onSurface,
                          ),
                        )
                      : ListView.builder(
                          itemCount: totalGroceries,
                          itemBuilder: (context, index) {
                            final grocery = state.groceries[index];
                            return GItemCard(grocery: grocery);
                          },
                        ),
                ],
              );
            } else {
              return Column(
                children: [
                  // Banner
                  GBannerCard(),

                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    child: DefaultTextStyle(
                      style: TextStyle(color: onSurface),
                      child: Row(
                        mainAxisAlignment: .spaceBetween,
                        children: [
                          Text(
                            'SHOPPING ITEMS',
                            style: TextStyle(fontSize: 12),
                          ),

                          Text('0 active', style: TextStyle(fontSize: 12)),
                        ],
                      ),
                    ),
                  ),

                  Text(
                    'You have no active grocieries',
                    style: TextStyle(fontSize: GSize.fontLg, color: onSurface),
                  ),
                ],
              );
            }
          },
        ),
      ),
    );
  }
}
