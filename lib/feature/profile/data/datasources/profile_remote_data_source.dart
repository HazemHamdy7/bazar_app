import 'package:bazar_app/feature/profile/data/models/profile_user_model.dart';
import 'package:dio/dio.dart';

abstract class ProfileRemoteDataSource {
  Future<List<ProfileUserModel>> getUsers();
  Future<ProfileUserModel> getUserById(int id);
}

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  final Dio dio;

  ProfileRemoteDataSourceImpl({required this.dio});

  @override
  Future<List<ProfileUserModel>> getUsers() async {
    final response = await dio.get('/users');
    final data = response.data as List<dynamic>;
    return data
        .map((user) => ProfileUserModel.fromJson(user as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<ProfileUserModel> getUserById(int id) async {
    final response = await dio.get('/users/$id');
    return ProfileUserModel.fromJson(response.data as Map<String, dynamic>);
  }
}
