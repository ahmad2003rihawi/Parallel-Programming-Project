import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../../domain/entities/user_entity.dart';
import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login({required String email, required String password});

  Future<UserModel> register({
    required String fullName,
    required String email,
    required String password,
    required UserRole role,
  });
}

@LazySingleton(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final Dio dio;

  const AuthRemoteDataSourceImpl(this.dio);

  @override
  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    final response = await dio.post(
      '/api/auth/login',
      data: {'email': email.trim(), 'password': password},
    );

    final data =
        response.data is Map<String, dynamic> &&
            response.data['data'] is Map<String, dynamic>
        ? response.data['data'] as Map<String, dynamic>
        : response.data as Map<String, dynamic>;

    return UserModel.fromJson(data);
  }

  @override
  Future<UserModel> register({
    required String fullName,
    required String email,
    required String password,
    required UserRole role,
  }) async {
    final response = await dio.post(
      '/api/auth/register',
      data: {
        'fullName': fullName.trim(),
        'email': email.trim(),
        'password': password,
        'role': role.value,
      },
    );

    final data =
        response.data is Map<String, dynamic> &&
            response.data['data'] is Map<String, dynamic>
        ? response.data['data'] as Map<String, dynamic>
        : response.data as Map<String, dynamic>;

    return UserModel.fromJson(data);
  }
}
