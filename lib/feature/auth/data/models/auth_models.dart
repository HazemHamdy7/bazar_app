import 'dart:convert';

/// Login request model for API
class LoginRequest {
  final String email;
  final String password;

  const LoginRequest({required this.email, required this.password});

  Map<String, dynamic> toJson() {
    return {'email': email, 'password': password};
  }

  String toJsonString() => json.encode(toJson());
}

/// Login response model from API
class LoginResponse {
  final String accessToken;
  final String refreshToken;

  const LoginResponse({required this.accessToken, required this.refreshToken});

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      accessToken: json['access_token'] as String,
      refreshToken: json['refresh_token'] as String,
    );
  }

  factory LoginResponse.fromJsonString(String jsonString) {
    return LoginResponse.fromJson(json.decode(jsonString));
  }

  Map<String, dynamic> toJson() {
    return {'access_token': accessToken, 'refresh_token': refreshToken};
  }
}

/// Register request model for API
class RegisterRequest {
  final String name;
  final String email;
  final String password;
  final String? phoneNumber;

  const RegisterRequest({
    required this.name,
    required this.email,
    required this.password,
    this.phoneNumber,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'password': password,
      if (phoneNumber != null) 'phoneNumber': phoneNumber,
    };
  }

  String toJsonString() => json.encode(toJson());
}

/// User response model from API (for register/login)
class UserResponse {
  final int id;
  final String email;
  final String name;
  final String? phoneNumber;
  final String? profileImageUrl;
  final bool isVerified;
  final DateTime createdAt;

  const UserResponse({
    required this.id,
    required this.email,
    required this.name,
    this.phoneNumber,
    this.profileImageUrl,
    this.isVerified = false,
    required this.createdAt,
  });

  factory UserResponse.fromJson(Map<String, dynamic> json) {
    final createdAtRaw = json['createdAt'] ?? json['creationAt'];
    return UserResponse(
      id: json['id'] as int,
      email: json['email'] as String,
      name: json['name'] as String,
      phoneNumber: json['phoneNumber'] as String?,
      profileImageUrl: (json['profileImageUrl'] ?? json['avatar']) as String?,
      isVerified: json['isVerified'] as bool? ?? false,
      createdAt: DateTime.parse(
        (createdAtRaw ?? DateTime.now().toIso8601String()) as String,
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'phoneNumber': phoneNumber,
      'profileImageUrl': profileImageUrl,
      'isVerified': isVerified,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  String toJsonString() => json.encode(toJson());
}
