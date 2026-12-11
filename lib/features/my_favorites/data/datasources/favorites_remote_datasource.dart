import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../models/favorite_item_model.dart';

class ServerException implements Exception {
  final String message;
  final int? statusCode;

  const ServerException({required this.message, this.statusCode});
}

class NetworkException implements Exception {
  final String message;

  const NetworkException({
    this.message = 'تعذر الاتصال بالخادم، تحقق من الشبكة',
  });
}

abstract class FavoritesRemoteDataSource {
  Future<List<FavoriteItemModel>> getFavorites();

  Future<FavoriteItemModel> addFavorite({
    required int userId,
    required int type,
    required int itemId,
  });

<<<<<<< HEAD
  Future<void> removeFavorite({required int itemId, int? userId, int? type});
=======
  Future<void> removeFavorite({
    required int itemId,
    int? userId,
    int? type,
  });
>>>>>>> origin/YJ

  Future<bool> toggleFavorite({
    required String itemId,
    int userId = 1,
    int type = 0,
  });
}

@LazySingleton(as: FavoritesRemoteDataSource)
class FavoritesRemoteDataSourceImpl implements FavoritesRemoteDataSource {
  final Dio dio;

  const FavoritesRemoteDataSourceImpl(this.dio);

  @override
  Future<List<FavoriteItemModel>> getFavorites() async {
    try {
      final response = await dio.get('api/favorites');

      final data = response.data;
      final List<dynamic> rawList;

      if (data is List) {
        rawList = data;
      } else if (data is Map<String, dynamic>) {
        final listValue = data['items'] ?? data['data'] ?? data['results'];
        rawList = listValue is List ? listValue : const [];
      } else {
        rawList = const [];
      }

     return rawList
          .whereType<Map<String, dynamic>>()
          .map<FavoriteItemModel>(FavoriteItemModel.fromJson)
          .toList();
    } on DioException catch (e) {
      throw _mapDioException(e);
    } catch (e) {
      if (e is ServerException || e is NetworkException) rethrow;
      throw ServerException(message: 'خطأ غير متوقع أثناء جلب المفضلة: $e');
    }
  }

  @override
  Future<FavoriteItemModel> addFavorite({
    required int userId,
    required int type,
    required int itemId,
  }) async {
    try {
      final response = await dio.post(
        'api/favorites',
<<<<<<< HEAD
        data: {'userId': userId, 'type': type, 'itemId': itemId},
=======
        data: {
          'userId': userId,
          'type': type,
          'itemId': itemId,
        },
>>>>>>> origin/YJ
      );

      final data = response.data;
      if (data is Map<String, dynamic>) {
        final itemMap = data['data'] is Map<String, dynamic>
            ? data['data'] as Map<String, dynamic>
            : data['item'] is Map<String, dynamic>
<<<<<<< HEAD
            ? data['item'] as Map<String, dynamic>
            : data;
=======
                ? data['item'] as Map<String, dynamic>
                : data;
>>>>>>> origin/YJ
        return FavoriteItemModel.fromJson(itemMap);
      }

      throw const ServerException(
        message: 'استجابة غير متوقعة من الخادم عند الإضافة للمفضلة',
      );
    } on DioException catch (e) {
      throw _mapDioException(e);
    } catch (e) {
      if (e is ServerException || e is NetworkException) rethrow;
      throw ServerException(
        message: 'خطأ غير متوقع أثناء إضافة العنصر إلى المفضلة: $e',
      );
    }
  }

  @override
  Future<void> removeFavorite({
    required int itemId,
    int? userId,
    int? type,
  }) async {
    try {
      final queryParams = <String, dynamic>{};
      if (userId != null) queryParams['userId'] = userId;
      if (type != null) queryParams['type'] = type;

      await dio.delete(
        'api/favorites/$itemId',
        queryParameters: queryParams.isEmpty ? null : queryParams,
      );
    } on DioException catch (e) {
      throw _mapDioException(e);
    } catch (e) {
      if (e is ServerException || e is NetworkException) rethrow;
      throw ServerException(
        message: 'خطأ غير متوقع أثناء حذف العنصر من المفضلة: $e',
      );
    }
  }

  @override
  Future<bool> toggleFavorite({
    required String itemId,
    int userId = 1,
    int type = 0,
  }) async {
    final parsedId = int.tryParse(itemId);
    if (parsedId == null) {
      throw const ServerException(message: 'معرّف العنصر غير صالح');
    }

    try {
      await addFavorite(userId: userId, type: type, itemId: parsedId);
      return true;
    } on ServerException catch (e) {
      if (e.statusCode == 409) {
        await removeFavorite(itemId: parsedId, userId: userId, type: type);
        return false;
      }
      rethrow;
    }
  }

  Exception _mapDioException(DioException e) {
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.sendTimeout ||
        e.type == DioExceptionType.receiveTimeout ||
        e.type == DioExceptionType.connectionError) {
      return const NetworkException();
    }

    final statusCode = e.response?.statusCode;
    final responseData = e.response?.data;

    String message = 'حدث خطأ أثناء التواصل مع الخادم';
    if (responseData is Map<String, dynamic> && responseData['error'] != null) {
      message = responseData['error'].toString();
    } else if (responseData is Map<String, dynamic> &&
        responseData['message'] != null) {
      message = responseData['message'].toString();
    } else if (e.message != null && e.message!.isNotEmpty) {
      message = e.message!;
    }

    return ServerException(message: message, statusCode: statusCode);
  }
}