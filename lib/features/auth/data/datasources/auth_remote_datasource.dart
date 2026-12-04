import 'package:appwrite/appwrite.dart';
import 'package:appwrite/enums.dart';
import 'package:appwrite/models.dart' hide Account;

abstract class AuthRemoteDatasource {
  Future<User> signInWithGoogle();
  Future<User> signInWithGithub();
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
    // Just For Web
    // final origin = Uri.base.origin;

    await account.createOAuth2Session(
      provider: OAuthProvider.google,
      // JUST FOR WEB
      // success: '$origin/auth.html',
      // failure: '$origin/auth.html',
    );
    return await account.get();
  }

  @override
  Future<void> signOut() async {
    await account.deleteSession(sessionId: 'current');
  }

  @override
  Future<User> signInWithGithub() async {
    // Just For Web
    // final origin = Uri.base.origin;

    await account.createOAuth2Session(
      provider: OAuthProvider.github,
      // JUST FOR WEB
      // success: '$origin/auth.html',
      // failure: '$origin/auth.html',
    );
    return await account.get();
  }
}
