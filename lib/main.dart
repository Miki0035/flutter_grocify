import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grocify/app.dart';
import 'package:grocify/core/di/int_dependencies.dart';
import 'package:grocify/features/auth/presentation/bloc/auth_cubit.dart';
import 'package:grocify/features/planner/presentation/bloc/grocery_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initDependencies();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => serviceLocator<AuthCubit>()),
        BlocProvider(create: (_) => serviceLocator<GroceryBloc>()),
      ],
      child: const MyApp(),
    ),
  );
}
