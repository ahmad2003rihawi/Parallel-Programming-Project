import 'package:dartz/dartz.dart';
import 'package:booking_system_ui/core/errors/failure.dart';
import '../entities/booking_item_entity.dart';

abstract class BookingsRepository {
  Future<Either<Failure, List<BookingItemEntity>>> getBookings({
    String? status,
  });

  Future<Either<Failure, void>> cancelBooking({required String bookingId});
}
