import 'package:booking_system_ui/core/errors/failure.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../repositories/bookings_repository.dart';

@lazySingleton
class DeleteBookingUseCase {
  final BookingsRepository repository;

  const DeleteBookingUseCase(this.repository);

  Future<Either<Failure, void>> call({required String bookingId}) {
    return repository.deleteBooking(bookingId: bookingId);
  }
}