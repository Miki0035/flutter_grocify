import 'package:grocify/features/auth/domain/entities/user.dart';
import 'package:grocify/features/auth/domain/repository/auth_repository.dart';

class GetCurrentUser {
  final AuthRepository authRepository;

  GetCurrentUser(this.authRepository);

  Future<AppUser?> call() {
    return authRepository.getCurrentUser();
  }
}
