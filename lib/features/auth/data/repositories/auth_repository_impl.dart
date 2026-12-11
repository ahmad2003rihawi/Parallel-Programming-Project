import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';
import '../models/user_model.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  static const _cachedUserKey = 'CACHED_AUTH_USER';

  final AuthRemoteDataSource remoteDataSource;
  final SharedPreferences prefs;

  const AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.prefs,
  });

  @override
  Future<UserEntity> login({
    required String email,
    required String password,
  }) async {
    try {
      final user = await remoteDataSource.login(
        email: email,
        password: password,
      );
      await _cacheUser(user);
      return user;
    } on DioException catch (e) {
      throw Exception(_extractErrorMessage(e, fallback: 'فشل تسجيل الدخول'));
    }
  }

  @override
  Future<UserEntity> register({
    required String fullName,
    required String email,
    required String password,
    UserRole role = UserRole.customer,
  }) async {
    try {
      final user = await remoteDataSource.register(
        fullName: fullName,
        email: email,
        password: password,
        role: role,
      );
      await _cacheUser(user);
      return user;
    } on DioException catch (e) {
      throw Exception(_extractErrorMessage(e, fallback: 'فشل إنشاء الحساب'));
    }
  }

  @override
  Future<void> logout() async {
    await prefs.remove(_cachedUserKey);
  }

  @override
  Future<UserEntity?> getCachedUser() async {
    final raw = prefs.getString(_cachedUserKey);
    if (raw == null || raw.isEmpty) return null;
    final map = jsonDecode(raw) as Map<String, dynamic>;
    return UserModel.fromJson(map);
  }

  Future<void> _cacheUser(UserModel user) async {
    await prefs.setString(_cachedUserKey, jsonEncode(user.toJson()));
  }

  String _extractErrorMessage(DioException e, {required String fallback}) {
    final responseData = e.response?.data;
    if (responseData is Map<String, dynamic>) {
      if (responseData['error'] != null)
        return responseData['error'].toString();
      if (responseData['message'] != null)
        return responseData['message'].toString();
    }
    if (responseData is String && responseData.isNotEmpty) {
      return responseData;
    }
    return e.message ?? fallback;
  }
}
