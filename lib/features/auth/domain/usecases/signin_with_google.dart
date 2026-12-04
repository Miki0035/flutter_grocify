import 'package:grocify/features/auth/domain/entities/user.dart';
import 'package:grocify/features/auth/domain/repository/auth_repository.dart';

class SignInWithGoogle {
  final AuthRepository authRepository;

  SignInWithGoogle(this.authRepository);

  Future<AppUser> call() {
    return authRepository.signInWithGoogle();
  }
}
