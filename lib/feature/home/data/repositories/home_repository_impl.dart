import 'package:dartz/dartz.dart';
import 'package:bazar_app/core/error/exception.dart';
import 'package:bazar_app/core/error/failure.dart';
import '../../domain/entities/home_data.dart';
import '../../domain/repositories/home_repository.dart';
import '../datasources/home_remote_data_source.dart';

class HomeRepositoryImpl implements HomeRepository {
  final HomeRemoteDataSource remoteDataSource;

  HomeRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, HomeData>> getHomeData() async {
    try {
      final categories = await remoteDataSource.fetchCategories();
      final products = await remoteDataSource.fetchProducts();
      return Right(HomeData(categories: categories, products: products));
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, code: e.code) as Failure);
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), code: -1) as Failure);
    }
  }
}
