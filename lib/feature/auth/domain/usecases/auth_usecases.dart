import 'package:bazar_app/feature/auth/domain/entities/auth_entities.dart';
import 'package:bazar_app/feature/auth/domain/repositories/auth_repository.dart';
import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';

/// Login use case
class LoginUseCase {
  final AuthRepository _repository;

  const LoginUseCase(this._repository);

  Future<Either<Failure, User>> call({
    required String email,
    required String password,
  }) {
    return _repository.login(email: email, password: password);
  }
}

/// Register use case
class RegisterUseCase {
  final AuthRepository _repository;

  const RegisterUseCase(this._repository);

  Future<Either<Failure, User>> call({
    required String name,
    required String email,
    required String password,
    String? phoneNumber,
  }) {
    return _repository.register(
      name: name,
      email: email,
      password: password,
      phoneNumber: phoneNumber,
    );
  }
}

/// Logout use case
class LogoutUseCase {
  final AuthRepository _repository;

  const LogoutUseCase(this._repository);

  Future<Either<Failure, void>> call() {
    return _repository.logout();
  }
}

/// Check if logged in use case
class CheckLoggedInUseCase {
  final AuthRepository _repository;

  const CheckLoggedInUseCase(this._repository);

  Future<Either<Failure, bool>> call() {
    return _repository.isLoggedIn();
  }
}
