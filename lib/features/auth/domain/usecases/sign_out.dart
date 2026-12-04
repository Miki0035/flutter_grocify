import 'package:grocify/features/auth/domain/repository/auth_repository.dart';

class SignOut {
  final AuthRepository authRepository;

  SignOut(this.authRepository);

  Future<void> call() {
    return authRepository.signOut();
  }
}
