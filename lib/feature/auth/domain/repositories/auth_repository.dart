import 'package:bazar_app/core/error/failure.dart';
import 'package:bazar_app/feature/auth/domain/entities/auth_entities.dart';
import 'package:dartz/dartz.dart';

/// Abstract repository for authentication
abstract class AuthRepository {
  /// Login with email and password
  Future<Either<Failure, User>> login({
    required String email,
    required String password,
  });

  /// Register new user
  Future<Either<Failure, User>> register({
    required String name,
    required String email,
    required String password,
    String? phoneNumber,
  });

  /// Logout
  Future<Either<Failure, void>> logout();

  /// Check authentication status
  Future<Either<Failure, bool>> isLoggedIn();
}
