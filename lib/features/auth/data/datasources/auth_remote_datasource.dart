import 'package:appwrite/appwrite.dart';
import 'package:appwrite/enums.dart';
import 'package:appwrite/models.dart' hide Account;

abstract class AuthRemoteDatasource {
  Future<User> signInWithGoogle();
  Future<User?> getCurrentUser();
  Future<void> signOut();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDatasource {
  final Account account;

  AuthRemoteDataSourceImpl(this.account);

  @override
  Future<User?> getCurrentUser() async {
    try {
      return await account.get();
    } on AppwriteException catch (e) {
      if (e.code == 401) {
        return null;
      }
      rethrow;
    }
  }

  @override
  Future<User> signInWithGoogle() async {
    await account.createOAuth2Session(provider: OAuthProvider.google);
    return await account.get();
  }

  @override
  Future<void> signOut() async {
    await account.deleteSession(sessionId: 'current');
  }
}
