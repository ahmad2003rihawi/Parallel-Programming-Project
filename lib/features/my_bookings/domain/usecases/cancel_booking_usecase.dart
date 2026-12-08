import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:booking_system_ui/core/errors/failure.dart';
import '../repositories/bookings_repository.dart';

@lazySingleton
class CancelBookingUseCase {
  final BookingsRepository repository;

  const CancelBookingUseCase(this.repository);

  Future<Either<Failure, void>> call({required String bookingId}) {
    return repository.cancelBooking(bookingId: bookingId);
  }
}
