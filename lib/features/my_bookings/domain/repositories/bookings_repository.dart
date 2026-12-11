import 'package:booking_system_ui/core/errors/failure.dart';
import 'package:dartz/dartz.dart';
import '../entities/booking_item_entity.dart';

abstract class BookingsRepository {
  Future<Either<Failure, List<BookingItemEntity>>> getBookings({String? status});

  Future<Either<Failure, void>> createBooking({
    required int userId,
    required int type,
    int? flightSeatId,
    int? roomId,
  });

  Future<Either<Failure, void>> deleteBooking({required String bookingId});

  Future<Either<Failure, void>> cancelBooking({required String bookingId});
}