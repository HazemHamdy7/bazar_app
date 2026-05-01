import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/auth_usecases.dart';
import 'auth_state.dart';

/// Cubit for managing authentication state with dartz Either
class AuthCubit extends Cubit<AuthState> {
  final LoginUseCase loginUseCase;
  final RegisterUseCase registerUseCase;
  final LogoutUseCase logoutUseCase;
  final CheckLoggedInUseCase checkLoggedInUseCase;

  AuthCubit({
    required this.loginUseCase,
    required this.registerUseCase,
    required this.logoutUseCase,
    required this.checkLoggedInUseCase,
  }) : super(AuthInitial());

  /// Check if user is already logged in
  Future<void> checkAuthStatus() async {
    emit(AuthLoading());
    final result = await checkLoggedInUseCase.call();
    result.fold((failure) => emit(AuthUnauthenticated()), (isLoggedIn) {
      if (isLoggedIn == true) {
      } else {
        emit(AuthUnauthenticated());
      }
    });
  }

  /// Login user
  Future<void> login({required String email, required String password}) async {
    emit(AuthLoading());
    final result = await loginUseCase.call(email: email, password: password);
    result.fold(
      (failure) => emit(AuthError(message: failure.message)),
      (user) => emit(AuthAuthenticated(userId: user.id.toString())),
    );
  }

  /// Register new user
  Future<void> register({
    required String name,
    required String email,
    required String password,
    String? phoneNumber,
  }) async {
    emit(AuthLoading());
    final result = await registerUseCase.call(
      name: name,
      email: email,
      password: password,
      phoneNumber: phoneNumber,
    );
    result.fold(
      (failure) => emit(AuthError(message: failure.message)),
      (user) => emit(AuthAuthenticated(userId: user.id.toString())),
    );
  }

  /// Logout user
  Future<void> logout() async {
    emit(AuthLoading());
    final result = await logoutUseCase.call();
    result.fold(
      (failure) => emit(AuthError(message: failure.message)),
      (_) => emit(AuthUnauthenticated()),
    );
  }
}
