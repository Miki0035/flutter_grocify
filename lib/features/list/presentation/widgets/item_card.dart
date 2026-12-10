import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grocify/core/common/widgets/loader.dart';
import 'package:grocify/core/constants/colors.dart';
import 'package:grocify/core/constants/sizes.dart';
import 'package:grocify/core/utils/converters.dart';
import 'package:grocify/core/utils/severity_color.dart';
import 'package:grocify/core/utils/show_snackbar.dart';
import 'package:grocify/features/auth/presentation/bloc/auth_cubit.dart';
import 'package:grocify/features/list/presentation/widgets/add_remove_button.dart';
import 'package:grocify/core/common/widgets/chip.dart';
import 'package:grocify/features/planner/domain/entities/grocery.dart';
import 'package:grocify/features/planner/presentation/bloc/grocery_bloc.dart';

class GItemCard extends StatelessWidget {
  const GItemCard({super.key, required this.grocery});

  final Grocery grocery;

  @override
  Widget build(BuildContext context) {
    final borderColor = Theme.of(context).colorScheme.outlineVariant;
    final surface = Theme.of(context).colorScheme.surface;
    final onSurface = Theme.of(context).colorScheme.onSurface;

    return Container(
      padding: .symmetric(vertical: 18, horizontal: 14),
      decoration: BoxDecoration(
        color: surface,
        border: .all(color: borderColor, width: 2),
        borderRadius: .circular(20),
      ),
      child: DefaultTextStyle(
        style: TextStyle(color: onSurface),
        child: Row(
          mainAxisAlignment: .spaceBetween,
          crossAxisAlignment: .start,
          children: [
            // LEFT
            Row(
              crossAxisAlignment: .start,
              children: [
                Container(
                  width: 25,
                  height: 25,
                  decoration: BoxDecoration(
                    borderRadius: .circular(50),
                    color: surface,
                    border: .all(color: borderColor, width: 2),
                  ),
                ),

                SizedBox(width: 10),

                Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      grocery.name,
                      style: TextStyle(
                        fontSize: GSize.fontMd,
                        fontWeight: .w600,
                      ),
                    ),
                    SizedBox(height: 10),
                    GChip(
                      backgroundColor: borderColor.withValues(alpha: 0.5),
                      child: Text(
                        grocery.category,
                        style: TextStyle(fontSize: 12, fontWeight: .w700),
                      ),
                    ),

                    SizedBox(height: 10),
                    Row(
                      crossAxisAlignment: .center,
                      children: [
                        GAddRemoveIconButton(icon: Icons.remove),
                        SizedBox(width: 14),
                        Text(
                          '${grocery.quantity}',
                          style: TextStyle(fontWeight: .w700),
                        ),
                        SizedBox(width: 14),

                        GAddRemoveIconButton(icon: Icons.add),
                      ],
                    ),
                  ],
                ),
              ],
            ),

            // LEFT PRIORITY + DELETE
            GSeverityIndicatorContainer(
              level: getSeverityLevel(priority: grocery.priority.toLowerCase()),
              id: grocery.id,
            ),
          ],
        ),
      ),
    );
  }
}

class GSeverityIndicatorContainer extends StatelessWidget {
  const GSeverityIndicatorContainer({
    super.key,
    required this.level,
    required this.id,
  });

  final SeverityLevel level;
  final String id;

  @override
  Widget build(BuildContext context) {
    final colors = SeverityPalette.of(context, level: level);
    final iconBgColor = Theme.of(context).brightness == Brightness.dark
        ? GrocifyDarkColors.darkRed
        : GrocifyLightColors.lightRed;
    return Row(
      crossAxisAlignment: .start,
      children: [
        GChip(
          backgroundColor: colors.background,
          child: Text(
            level.name.toUpperCase(),
            style: TextStyle(
              color: colors.foreground,
              fontSize: GSize.fontSm,
              fontWeight: .w900,
            ),
          ),
        ),

        SizedBox(width: 10),

        BlocConsumer<GroceryBloc, GroceryState>(
          listener: (context, state) {
            if (state.errorMessage != null) {
              GSnackbar.error(context, state.errorMessage!);
            } else if (state.successMessage != null) {
              GSnackbar.success(context, state.successMessage!);
            }
          },
          builder: (context, state) {
            final isUpdating = state.updatingGroceryId == id;

            return IconButton(
              onPressed: isUpdating
                  ? null
                  : () {
                      context.read<GroceryBloc>().add(
                        GroceryUpdateUserGroceryStatus(id: id),
                      );
                    },
              iconSize: GSize.iconMd,
              alignment: .center,
              style: IconButton.styleFrom(
                backgroundColor: iconBgColor,
                foregroundColor: GrocifyLightColors.darkRed,
                minimumSize: Size(32, 32),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                shape: RoundedRectangleBorder(borderRadius: .circular(8)),
              ),
              icon: isUpdating
                  ? SizedBox(
                      width: GSize.iconSm,
                      height: GSize.iconSm,
                      child: GLoader(),
                    )
                  : Icon(Icons.delete),
            );
          },
        ),
      ],
    );
  }
}
