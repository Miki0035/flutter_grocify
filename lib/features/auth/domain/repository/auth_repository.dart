import 'package:grocify/features/auth/domain/entities/user.dart';

abstract interface class AuthRepository {
  Future<AppUser> signInWithGoogle();
  Future<AppUser?> getCurrentUser();
  Future<void> signOut();
}
