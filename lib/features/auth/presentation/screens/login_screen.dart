import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grocify/core/common/widgets/bottom_nav.dart';
import 'package:grocify/core/constants/colors.dart';
import 'package:grocify/core/constants/images.dart';
import 'package:grocify/core/constants/sizes.dart';
import 'package:grocify/core/utils/show_snackbar.dart';
import 'package:grocify/features/auth/presentation/bloc/auth_cubit.dart';
import 'package:grocify/features/auth/presentation/bloc/auth_state.dart';
import 'package:grocify/features/auth/presentation/widgets/login_button.dart';

class LoginScreen extends StatelessWidget {
  @Preview(name: 'Login Screen')
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final surface = Theme.of(context).colorScheme.surface;
    final outlineVariant = Theme.of(context).colorScheme.outlineVariant;
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final white = GrocifyBrand.white;

    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(isDark ? GImages.darkBg : GImages.lightBg),
          fit: .cover,
        ),
      ),
      child: Scaffold(
        extendBody: true,
        backgroundColor: Colors.transparent,

        body: SafeArea(
          child: BlocConsumer<AuthCubit, AuthState>(
            listener: (context, state) {
              if (state.status == AuthStatus.failure) {
                GSnackbar.error(
                  context,
                  state.errorMessage ??
                      'Something went wrong, please try again',
                );
              } else if (state.status == AuthStatus.authenticated) {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => BottomNav()),
                  (route) => false,
                );
              }
            },
            builder: (context, state) {
              return state.status == AuthStatus.loading
                  ? Center(child: CircularProgressIndicator(color: onSurface))
                  : Column(
                      children: [
                        Padding(
                          padding: .all(24),
                          child: DefaultTextStyle(
                            style: TextStyle(color: white),
                            child: Column(
                              children: [
                                Text(
                                  'Grocify App',
                                  textAlign: .center,
                                  style: TextStyle(
                                    fontSize: GSize.fontXl * 1.3,
                                  ),
                                ),
                                SizedBox(height: 8),

                                Text(
                                  'Plan smarter. Shope happier than ever before.',
                                  textAlign: .center,
                                ),

                                SizedBox(height: 12),
                                Container(
                                  width: 420,
                                  height: 280,
                                  padding: .all(10),
                                  decoration: BoxDecoration(
                                    color: Colors.white12,
                                    border: Border.all(color: outlineVariant),
                                    borderRadius: .circular(20),
                                  ),
                                  child: Image.asset(
                                    GImages.loginBanner,
                                    fit: .contain,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        // LOWER SECTION
                        Expanded(
                          child: ClipRRect(
                            borderRadius: .only(
                              topLeft: .circular(40),
                              topRight: .circular(40),
                            ),
                            child: Container(
                              width: .infinity,
                              decoration: BoxDecoration(color: surface),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 24,
                                vertical: 12,
                              ),
                              child: Column(
                                crossAxisAlignment: .center,
                                children: [
                                  Padding(
                                    padding: .symmetric(vertical: 14),
                                    child: Container(
                                      padding: .symmetric(
                                        vertical: 4,
                                        horizontal: 12,
                                      ),
                                      decoration: BoxDecoration(
                                        color: outlineVariant,
                                        borderRadius: .circular(100),
                                      ),
                                      child: Text(
                                        'Welcome Back'.toUpperCase(),
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: onSurface,
                                        ),
                                      ),
                                    ),
                                  ),

                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 8,
                                    ),
                                    child: Text(
                                      'Choose a social provider and jump right into your personalized grocery experience.',
                                      textAlign: .center,
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: onSurface,
                                      ),
                                    ),
                                  ),

                                  Padding(
                                    padding: .symmetric(vertical: 8),
                                    child: Column(
                                      children: [
                                        GLoginButton(
                                          buttonText: 'Continue with Google',
                                          icon: GImages.google,
                                          onTap: () {
                                            context
                                                .read<AuthCubit>()
                                                .loginWithGoogle();
                                          },
                                        ),

                                        SizedBox(height: 16.0),
                                        GLoginButton(
                                          buttonText: 'Continue with Github',
                                          icon: GImages.github,
                                          onTap: () {
                                            context
                                                .read<AuthCubit>()
                                                .loginWithGithub();
                                          },
                                        ),
                                      ],
                                    ),
                                  ),

                                  SizedBox(height: 12),
                                  Text(
                                    'By continuing, you agree to our Terms and Privacy Policy.',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: onSurface,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
            },
          ),
        ),
      ),
    );
  }
}
