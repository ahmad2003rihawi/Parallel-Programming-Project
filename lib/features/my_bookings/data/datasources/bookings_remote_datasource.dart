import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../models/booking_item_model.dart';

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

abstract class BookingsRemoteDataSource {
  Future<List<BookingItemModel>> getBookings({String? status});

  Future<void> createBooking({
    required int userId,
    required int type,
    int? flightSeatId,
    int? roomId,
  });

  Future<void> deleteBooking({required String bookingId});

  Future<void> cancelBooking({required String bookingId});
}

@LazySingleton(as: BookingsRemoteDataSource)
class BookingsRemoteDataSourceImpl implements BookingsRemoteDataSource {
  final Dio dio;

  const BookingsRemoteDataSourceImpl(this.dio);

  @override
  Future<List<BookingItemModel>> getBookings({String? status}) async {
    try {
      final response = await dio.get(
        'api/Bookings',
        queryParameters: {
          if (status != null && status.isNotEmpty) 'status': status,
        },
      );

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
          .map<BookingItemModel>(BookingItemModel.fromJson)
          .toList();
    } on DioException catch (e) {
      throw _mapDioException(e);
    } catch (e) {
      if (e is ServerException || e is NetworkException) rethrow;
      throw ServerException(message: 'خطأ غير متوقع أثناء جلب الحجوزات: $e');
    }
  }

  @override
  Future<void> createBooking({
    required int userId,
    required int type,
    int? flightSeatId,
    int? roomId,
  }) async {
    try {
      final payload = <String, dynamic>{
        'userId': userId,
        'type': type,
        'flightSeatId': type == 0 ? flightSeatId : null,
        'roomId': type == 1 ? roomId : null,
      };

      await dio.post('api/bookings', data: payload);
    } on DioException catch (e) {
      throw _mapDioException(e);
    } catch (e) {
      if (e is ServerException || e is NetworkException) rethrow;
      throw ServerException(message: 'خطأ غير متوقع أثناء إنشاء الحجز: $e');
    }
  }

  @override
  Future<void> deleteBooking({required String bookingId}) async {
    try {
      await dio.delete('api/bookings/$bookingId');
    } on DioException catch (e) {
      throw _mapDioException(e);
    } catch (e) {
      if (e is ServerException || e is NetworkException) rethrow;
      throw ServerException(message: 'خطأ غير متوقع أثناء حذف الحجز: $e');
    }
  }

  @override
  Future<void> cancelBooking({required String bookingId}) async {
    try {
      await dio.post('api/Bookings/$bookingId/cancel');
    } on DioException catch (e) {
      throw _mapDioException(e);
    } catch (e) {
      if (e is ServerException || e is NetworkException) rethrow;
      throw ServerException(message: 'خطأ غير متوقع أثناء إلغاء الحجز: $e');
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