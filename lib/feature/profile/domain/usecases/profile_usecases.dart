import 'package:bazar_app/core/error/failure.dart';
import 'package:bazar_app/feature/profile/domain/entities/profile_user.dart';
import 'package:bazar_app/feature/profile/domain/repositories/profile_repository.dart';
import 'package:dartz/dartz.dart';

class GetUsersUseCase {
  final ProfileRepository repository;

  GetUsersUseCase(this.repository);

  Future<Either<Failure, List<ProfileUser>>> call() {
    return repository.getUsers();
  }
}

class GetUserByIdUseCase {
  final ProfileRepository repository;

  GetUserByIdUseCase(this.repository);

  Future<Either<Failure, ProfileUser>> call(int id) {
    return repository.getUserById(id);
  }
}
