import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grocify/core/constants/colors.dart';
import 'package:grocify/core/constants/sizes.dart';
import 'package:grocify/core/utils/show_snackbar.dart';
import 'package:grocify/features/auth/presentation/bloc/auth_cubit.dart';
import 'package:grocify/features/auth/presentation/bloc/auth_state.dart';
import 'package:grocify/features/auth/presentation/screens/login_screen.dart';

class GInsightUserInfo extends StatelessWidget {
  const GInsightUserInfo({
    super.key,
    required this.username,
    required this.email,
  });
  final String username;
  final String email;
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
        borderRadius: .circular(20), //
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
                      username,
                      style: TextStyle(
                        fontWeight: .w600,
                        fontSize: GSize.fontLg,
                      ),
                    ),
                    SizedBox(height: 4),

                    Text(
                      email,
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
          BlocConsumer<AuthCubit, AuthState>(
            listener: (context, state) {
              if (state.status == AuthStatus.failure) {
                GSnackbar.error(
                  context,
                  state.errorMessage ??
                      'Something went wrong, please try again',
                );
              } else if (state.status == AuthStatus.unauthenticated) {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => LoginScreen()),
                  (route) => false,
                );
              }
            },
            builder: (context, state) {
              return IconButton(
                onPressed: () {
                  context.read<AuthCubit>().logout();
                },
                iconSize: GSize.iconMd,
                style: IconButton.styleFrom(
                  backgroundColor: iconBgColor,
                  shape: RoundedRectangleBorder(borderRadius: .circular(8)),
                  minimumSize: Size(32, 32),
                ),
                icon: state.status == AuthStatus.loading
                    ? CircularProgressIndicator(
                        color: onSurface,
                        constraints: BoxConstraints(
                          minWidth: GSize.iconLg,
                          minHeight: GSize.iconLg,
                        ),
                      )
                    : Icon(Icons.logout, color: GrocifyLightColors.darkRed),
              );
            },
          ),
        ],
      ),
    );
  }
}
