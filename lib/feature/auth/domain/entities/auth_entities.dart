/// User entity for auth feature (domain layer)
class User {
  final int id;
  final String email;
  final String name;
  final String? phoneNumber;
  final String? profileImageUrl;
  final bool isVerified;
  final DateTime createdAt;

  const User({
    required this.id,
    required this.email,
    required this.name,
    this.phoneNumber,
    this.profileImageUrl,
    this.isVerified = false,
    required this.createdAt,
  });

  User copyWith({
    int? id,
    String? email,
    String? name,
    String? phoneNumber,
    String? profileImageUrl,
    bool? isVerified,
    DateTime? createdAt,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      isVerified: isVerified ?? this.isVerified,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

/// Credentials for login
class LoginCredentials {
  final String email;
  final String password;

  const LoginCredentials({
    required this.email,
    required this.password,
  });
}

/// Credentials for register
class RegisterCredentials {
  final String name;
  final String email;
  final String password;
  final String? phoneNumber;

  const RegisterCredentials({
    required this.name,
    required this.email,
    required this.password,
    this.phoneNumber,
  });
}
