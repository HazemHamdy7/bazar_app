import 'package:bazar_app/core/error/failure.dart';
import 'package:bazar_app/feature/profile/domain/entities/profile_user.dart';
import 'package:dartz/dartz.dart';

abstract class ProfileRepository {
  Future<Either<Failure, List<ProfileUser>>> getUsers();
  Future<Either<Failure, ProfileUser>> getUserById(int id);
}
