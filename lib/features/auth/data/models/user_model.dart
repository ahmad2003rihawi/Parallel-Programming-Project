import '../../domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.id,
    required super.fullName,
    required super.email,
    required super.role,
    super.token,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    final rawRole = json['role'];
    final parsedRole = rawRole is int
        ? UserRole.fromValue(rawRole)
        : _parseRoleName(rawRole?.toString());

    return UserModel(
      id: (json['id'] as num?)?.toInt() ?? 0,
      fullName: (json['fullName'] ?? json['name'] ?? '').toString(),
      email: (json['email'] ?? '').toString(),
      role: parsedRole,
      token: json['token']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'fullName': fullName,
      'email': email,
      'role': role.value,
      if (token != null) 'token': token,
    };
  }

  static UserRole _parseRoleName(String? name) {
    switch (name?.toLowerCase()) {
      case 'airlineprovider':
        return UserRole.airlineProvider;
      case 'hotelprovider':
        return UserRole.hotelProvider;
      case 'admin':
        return UserRole.admin;
      case 'customer':
      default:
        return UserRole.customer;
    }
  }
}
