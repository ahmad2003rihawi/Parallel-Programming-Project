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
  Future<bool> toggleFavorite({required String itemId});
}

@LazySingleton(as: FavoritesRemoteDataSource)
class FavoritesRemoteDataSourceImpl implements FavoritesRemoteDataSource {
  final Dio dio;

  const FavoritesRemoteDataSourceImpl(this.dio);

  @override
  Future<List<FavoriteItemModel>> getFavorites() async {
    try {
      final response = await dio.get('api/Favorites');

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
  Future<bool> toggleFavorite({required String itemId}) async {
    try {
      final response = await dio.post('api/Favorites/$itemId/toggle');
      final data = response.data;

      if (data is bool) {
        return data;
      }
      if (data is Map<String, dynamic>) {
        final value = data['isFavorite'] ?? data['isFav'] ?? data['data'];
        if (value is bool) return value;
      }
      return true;
    } on DioException catch (e) {
      throw _mapDioException(e);
    } catch (e) {
      if (e is ServerException || e is NetworkException) rethrow;
      throw ServerException(message: 'خطأ غير متوقع أثناء تحديث المفضلة: $e');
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
