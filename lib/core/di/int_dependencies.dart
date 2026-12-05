import 'package:appwrite/appwrite.dart';
import 'package:get_it/get_it.dart';
import 'package:grocify/config/env/env.dart';
import 'package:grocify/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:grocify/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:grocify/features/auth/domain/repository/auth_repository.dart';
import 'package:grocify/features/auth/domain/usecases/get_current_user.dart';
import 'package:grocify/features/auth/domain/usecases/sign_out.dart';
import 'package:grocify/features/auth/domain/usecases/signin_with_github.dart';
import 'package:grocify/features/auth/domain/usecases/signin_with_google.dart';
import 'package:grocify/features/auth/presentation/bloc/auth_cubit.dart';
import 'package:grocify/features/planner/data/datasources/grocery_remote_datasource.dart';
import 'package:grocify/features/planner/data/repositories/grocery_repository_impl.dart';
import 'package:grocify/features/planner/domain/repositories/grocery_repository.dart';
import 'package:grocify/features/planner/domain/usecases/create_grocery.dart';
import 'package:grocify/features/planner/presentation/bloc/grocery_bloc.dart';

part 'init_dependencies.main.dart';
