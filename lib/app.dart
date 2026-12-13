import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grocify/features/grocery/presentation/bottom_nav.dart';
import 'package:grocify/core/themes/theme.dart';
import 'package:grocify/features/auth/presentation/bloc/auth_cubit.dart';
import 'package:grocify/features/auth/presentation/bloc/auth_state.dart';
import 'package:grocify/features/auth/presentation/screens/login_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: GrocifyTheme.light,
      darkTheme: GrocifyTheme.dark,
      themeMode: ThemeMode.system,
      debugShowCheckedModeBanner: false,
      home: BlocBuilder<AuthCubit, AuthState>(
        builder: (context, state) {
          switch (state.status) {
            case AuthStatus.authenticated:
              return BottomNav();
            default:
              return LoginScreen();
          }
        },
      ),
    );
  }
}
