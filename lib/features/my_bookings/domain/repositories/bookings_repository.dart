import 'package:booking_system_ui/core/errors/failure.dart';
import 'package:dartz/dartz.dart';
import '../entities/booking_entity.dart';

abstract class BookingsRepository {
  Future<Either<Failure, List<BookingEntity>>> getBookings();
  Future<Either<Failure, List<BookingEntity>>> cancelBooking(String id);
}