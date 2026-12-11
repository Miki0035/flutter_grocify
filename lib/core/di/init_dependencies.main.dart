part of 'int_dependencies.dart';

final serviceLocator = GetIt.instance;

Future<void> initDependencies() async {
  _initAuth();
  final client = Client().setEndpoint(Env.endpoint).setProject(Env.projectId);
  final account = Account(client);
  final TablesDB db = TablesDB(client);

  // Register Appwrite Auth
  serviceLocator.registerLazySingleton<Account>(() => account);
  // Register Appwrite Database
  serviceLocator.registerLazySingleton<TablesDB>(() => db);
  // Register datasoruce
  // Register auth usecase
}

void _initAuth() {
  // Register auth repository
  serviceLocator
    ..registerFactory<AuthRemoteDatasource>(
      () => AuthRemoteDataSourceImpl(serviceLocator()),
    )
    ..registerFactory<AuthRepository>(
      () => AuthRepositoryImpl(serviceLocator()),
    )
    // Register grocery repository
    ..registerFactory<GroceryRemoteDatasource>(
      () => GroceryRemoteDataSourceImpl(serviceLocator()),
    )
    ..registerFactory<GroceryRepository>(
      () => GroceryRepositoryImpl(serviceLocator()),
    )
    // Register auth usecase
    ..registerFactory(() => SignInWithGoogle(serviceLocator()))
    ..registerFactory(() => SignInWithGithub(serviceLocator()))
    ..registerFactory(() => GetCurrentUser(serviceLocator()))
    ..registerFactory(() => SignOut(serviceLocator()))
    // Register grocery usecase
    ..registerFactory(() => CreateGrocery(serviceLocator()))
    ..registerFactory(() => GetAllUserGroceries(serviceLocator()))
    ..registerFactory(() => DeleteAllCompletedGroceries(serviceLocator()))
    ..registerFactory(() => UpdateGroceryStatusById(serviceLocator()))
    // Register auth cubit
    ..registerLazySingleton(
      () => AuthCubit(
        signInWithGoogle: serviceLocator(),
        signInWithGithub: serviceLocator(),
        getCurrentUser: serviceLocator(),
        signOut: serviceLocator(),
      ),
    )
    // Register grocery bloc
    ..registerLazySingleton(
      () => GroceryBloc(
        createGrocery: serviceLocator(),
        getAllUserGroceries: serviceLocator(),
        deleteAllCompletedGroceries: serviceLocator(),
        updateGroceryStatusById: serviceLocator(),
      ),
    );
}
