import 'package:booking_system_ui/core/errors/failure.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../repositories/bookings_repository.dart';

@lazySingleton
class CreateBookingUseCase {
  final BookingsRepository repository;

  const CreateBookingUseCase(this.repository);

  Future<Either<Failure, void>> call({
    required int userId,
    required int type,
    int? flightSeatId,
    int? roomId,
  }) {
    return repository.createBooking(
      userId: userId,
      type: type,
      flightSeatId: flightSeatId,
      roomId: roomId,
    );
  }
}
