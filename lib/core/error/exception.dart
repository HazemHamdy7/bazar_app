abstract class AppException implements Exception {
  final String message;
  final dynamic code;
  const AppException({required this.message, this.code});
}

class ServerException extends AppException {
  ServerException({required super.message, super.code});
}

class CacheException extends AppException {
  CacheException({required super.message, super.code});
}

class DatabaseException extends AppException {
  DatabaseException({required super.message, super.code});
}

class JsonParseException extends AppException {
  JsonParseException({required super.message, super.code});
}
