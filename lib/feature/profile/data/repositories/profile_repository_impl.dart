import 'package:bazar_app/core/error/failure.dart';
import 'package:bazar_app/feature/profile/data/datasources/profile_remote_data_source.dart';
import 'package:bazar_app/feature/profile/domain/entities/profile_user.dart';
import 'package:bazar_app/feature/profile/domain/repositories/profile_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource remoteDataSource;

  ProfileRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<ProfileUser>>> getUsers() async {
    try {
      final users = await remoteDataSource.getUsers();
      return Right(users);
    } on DioException catch (e) {
      return Left(
        ServerFailure(
          message: e.response?.data?['message']?.toString() ?? e.message ?? 'Server error',
          code: e.response?.statusCode ?? -1,
        ),
      );
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), code: -1));
    }
  }

  @override
  Future<Either<Failure, ProfileUser>> getUserById(int id) async {
    try {
      final user = await remoteDataSource.getUserById(id);
      return Right(user);
    } on DioException catch (e) {
      return Left(
        ServerFailure(
          message: e.response?.data?['message']?.toString() ?? e.message ?? 'Server error',
          code: e.response?.statusCode ?? -1,
        ),
      );
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), code: -1));
    }
  }
}
