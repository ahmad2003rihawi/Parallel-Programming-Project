import 'package:booking_system_ui/core/errors/failure.dart';
import 'package:dartz/dartz.dart';
import '../entities/booking_entity.dart';
import '../repositories/bookings_repository.dart';

class GetBookingsUseCase {
  final BookingsRepository repository;
  const GetBookingsUseCase(this.repository);

  Future<Either<Failure, List<BookingEntity>>> call() {
    return repository.getBookings();
  }
}

class CancelBookingUseCase {
  final BookingsRepository repository;
  const CancelBookingUseCase(this.repository);

  Future<Either<Failure, List<BookingEntity>>> call(String id) {
    return repository.cancelBooking(id);
  }
}