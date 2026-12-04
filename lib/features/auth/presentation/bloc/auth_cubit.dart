import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grocify/features/auth/domain/usecases/get_current_user.dart';
import 'package:grocify/features/auth/domain/usecases/sign_out.dart';
import 'package:grocify/features/auth/domain/usecases/signin_with_github.dart';
import 'package:grocify/features/auth/domain/usecases/signin_with_google.dart';
import 'package:grocify/features/auth/presentation/bloc/auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  // USECASES
  final SignInWithGoogle signInWithGoogle;
  final SignInWithGithub signInWithGithub;
  final GetCurrentUser getCurrentUser;
  final SignOut signOut;

  AuthCubit({
    required this.signInWithGoogle,
    required this.signInWithGithub,
    required this.getCurrentUser,
    required this.signOut,
  }) : super(const AuthState());

  Future<void> loginWithGoogle() async {
    emit(state.copyWith(status: .loading, errorMessage: null));
    try {
      final user = await signInWithGoogle();
      emit(state.copyWith(status: .authenticated, user: user));
    } catch (e) {
      emit(
        state.copyWith(
          status: .failure,
          errorMessage: 'Google sign-in failed. Please try again',
        ),
      );
    }
  }

  Future<void> check() async {
    emit(state.copyWith(status: .loading));

    try {
      final user = await getCurrentUser();

      if (user != null) {
        emit(state.copyWith(status: .authenticated, user: user));
      } else {
        emit(state.copyWith(status: .unauthenticated));
      }
    } catch (e) {
      emit(
        state.copyWith(
          status: .failure,
          errorMessage: 'Unable to verify your session.',
        ),
      );
    }
  }

  Future<void> logout() async {
    emit(state.copyWith(status: .loading));

    try {
      await signOut();

      emit(const AuthState(status: .unauthenticated));
    } catch (e) {
      emit(
        state.copyWith(status: .failure, errorMessage: 'Unable to sign out.'),
      );
    }
  }

  Future<void> loginWithGithub() async {
    emit(state.copyWith(status: .loading));
    try {
      final user = await signInWithGithub();
      emit(state.copyWith(status: .authenticated, user: user));
    } catch (e) {
      emit(
        state.copyWith(
          status: .failure,
          errorMessage: 'Github sign-in failed. Please try again',
        ),
      );
    }
  }
}
