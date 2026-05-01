import 'package:bazar_app/feature/auth/domain/entities/auth_entities.dart';
import 'package:dartz/dartz.dart';
import 'package:bazar_app/core/error/exception.dart';
import 'package:bazar_app/core/error/failure.dart';
import 'package:bazar_app/feature/auth/domain/repositories/auth_repository.dart';
import 'package:bazar_app/feature/auth/data/datasources/auth_remote_data_source.dart';
import 'package:bazar_app/feature/auth/data/datasources/auth_local_data_source.dart';
import 'package:bazar_app/feature/auth/data/models/auth_models.dart';

/// Implementation of AuthRepository using dartz Either
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, User>> login({
    required String email,
    required String password,
  }) async {
    try {
      // Call remote API for login
      final loginRequest = LoginRequest(email: email, password: password);
      final loginResponse = await remoteDataSource.login(loginRequest);

      // Save tokens locally
      await localDataSource.saveTokens(loginResponse);

      // Create user from response
      final now = DateTime.now();
      final userResponse = UserResponse(
        id: now.millisecondsSinceEpoch,
        email: email,
        name: email.split('@')[0],
        createdAt: now,
        isVerified: false,
      );

      await localDataSource.saveUser(userResponse);

      // Convert to domain entity
      final user = User(
        id: userResponse.id,
        email: userResponse.email,
        name: userResponse.name,
        phoneNumber: userResponse.phoneNumber,
        profileImageUrl: userResponse.profileImageUrl,
        isVerified: userResponse.isVerified,
        createdAt: userResponse.createdAt,
      );

      return Right(user);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, code: e.code) as Failure);
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message, code: e.code) as Failure);
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), code: -1) as Failure);
    }
  }

  @override
  Future<Either<Failure, User>> register({
    required String name,
    required String email,
    required String password,
    String? phoneNumber,
  }) async {
    try {
      // Register user
      final registerRequest = RegisterRequest(
        name: name,
        email: email,
        password: password,
        phoneNumber: phoneNumber,
      );
      final userResponse = await remoteDataSource.register(registerRequest);

      // Auto-login after registration
      final loginRequest = LoginRequest(email: email, password: password);
      final loginResponse = await remoteDataSource.login(loginRequest);

      await localDataSource.saveTokens(loginResponse);
      await localDataSource.saveUser(userResponse);

      // Convert to domain entity
      final user = User(
        id: userResponse.id,
        email: userResponse.email,
        name: userResponse.name,
        phoneNumber: userResponse.phoneNumber,
        profileImageUrl: userResponse.profileImageUrl,
        isVerified: userResponse.isVerified,
        createdAt: userResponse.createdAt,
      );

      return Right(user);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, code: e.code) as Failure);
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message, code: e.code) as Failure);
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), code: -1) as Failure);
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await localDataSource.clearAuthData();
      return Right(null);
    } catch (e) {
      return Left(CacheFailure(message: e.toString(), code: -1) as Failure);
    }
  }

  @override
  Future<Either<Failure, bool>> isLoggedIn() async {
    try {
      final isLoggedIn = localDataSource.isLoggedIn();
      return Right(isLoggedIn);
    } catch (e) {
      return Left(CacheFailure(message: e.toString(), code: -1) as Failure);
    }
  }
}

class CacheFailure {
  final String message;
  final int code;

  CacheFailure({required this.message, required this.code});
}

class AuthFailure {
  final String message;
  final int code;

  AuthFailure({required this.message, required this.code});
}

class ServerFailure {
  final String message;
  final int code;

  ServerFailure({required this.message, required this.code});
}
