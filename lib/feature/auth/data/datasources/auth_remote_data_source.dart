import 'package:bazar_app/feature/auth/data/models/auth_models.dart';
import 'package:dio/dio.dart';

/// Remote data source for authentication using Dio
/// Endpoint: POST https://api.escuelajs.co/api/v1/auth/login
class AuthRemoteDataSource {
  final String baseUrl = 'https://api.escuelajs.co/api/v1';
  final Dio dio;

  AuthRemoteDataSource({required this.dio});

  /// Login user
  Future<LoginResponse> login(LoginRequest request) async {
    try {
      final response = await dio.post(
        '/auth/login',
        data: request.toJson(),
        options: Options(headers: {'Content-Type': 'application/json'}),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return LoginResponse.fromJson(response.data);
      } else {
        throw (
          message: response.data['message'] ?? 'Login failed',
          code: response.statusCode ?? -1,
        );
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.sendTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        throw (message: 'Network error: ${e.message}', code: -1);
      }
      final message = e.response?.data['message'] ?? e.message;
      throw (message: message, code: e.response?.statusCode ?? -1);
    } catch (e) {
      e.toString();
      throw (message: 'Unexpected error: ${e.toString()}', code: -1);
    }
  }

  /// Register new user
  Future<UserResponse> register(RegisterRequest request) async {
    try {
      final payload = <String, dynamic>{
        ...request.toJson(),
        'avatar': 'https://picsum.photos/800',
      };
      final response = await dio.post(
        '/users/',
        data: payload,
        options: Options(headers: {'Content-Type': 'application/json'}),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return UserResponse.fromJson(response.data);
      } else {
        throw (
          message: response.data['message'] ?? 'Registration failed',
          code: response.statusCode ?? -1,
        );
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.sendTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        throw (message: 'Network error: ${e.message}', code: -1);
      }
      final message = e.response?.data['message'] ?? e.message;
      throw (message: message, code: e.response?.statusCode ?? -1);
    } catch (e) {
      e.toString();
      throw (message: 'Unexpected error: ${e.toString()}', code: -1);
    }
  }
}
