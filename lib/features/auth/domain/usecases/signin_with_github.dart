import 'package:grocify/features/auth/domain/entities/user.dart';
import 'package:grocify/features/auth/domain/repository/auth_repository.dart';

class SignInWithGithub {
  final AuthRepository authRepository;

  SignInWithGithub(this.authRepository);

  Future<AppUser> call() {
    return authRepository.signInWithGithub();
  }
}
