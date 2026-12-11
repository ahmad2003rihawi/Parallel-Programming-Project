enum UserRole {
  customer(1),
  airlineProvider(2),
  hotelProvider(3),
  admin(4);

  final int value;
  const UserRole(this.value);

  static UserRole fromValue(int? value) {
    return UserRole.values.firstWhere(
      (role) => role.value == value,
      orElse: () => UserRole.customer,
    );
  }
}

class UserEntity {
  final int id;
  final String fullName;
  final String email;
  final UserRole role;
  final String? token;

  const UserEntity({
    required this.id,
    required this.fullName,
    required this.email,
    required this.role,
    this.token,
  });
}
