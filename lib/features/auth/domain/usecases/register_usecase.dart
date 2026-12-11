import 'package:injectable/injectable.dart';

import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

@lazySingleton
class RegisterUseCase {
  final AuthRepository repository;

  const RegisterUseCase(this.repository);

  Future<UserEntity> call({
    required String fullName,
    required String email,
    required String password,
    UserRole role = UserRole.customer,
  }) {
    return repository.register(
      fullName: fullName,
      email: email,
      password: password,
      role: role,
    );
  }
}
