import 'package:grocify/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:grocify/features/auth/data/models/user_model.dart';
import 'package:grocify/features/auth/domain/entities/user.dart';
import 'package:grocify/features/auth/domain/repository/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDatasource remoteDatasource;

  AuthRepositoryImpl(this.remoteDatasource);

  @override
  Future<AppUser?> getCurrentUser() async {
    final user = await remoteDatasource.getCurrentUser();
    if (user == null) return null;
    return UserModel.fromJson(user);
  }

  @override
  Future<AppUser> signInWithGoogle() async {
    final user = await remoteDatasource.signInWithGoogle();
    return UserModel.fromJson(user);
  }

  @override
  Future<void> signOut() async {
    await remoteDatasource.signOut();
  }

  @override
  Future<AppUser> signInWithGithub() async {
    final user = await remoteDatasource.signInWithGithub();
    return UserModel.fromJson(user);
  }
}
