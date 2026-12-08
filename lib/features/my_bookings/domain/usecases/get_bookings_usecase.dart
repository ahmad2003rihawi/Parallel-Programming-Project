import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:booking_system_ui/core/errors/failure.dart';
import '../entities/booking_item_entity.dart';
import '../repositories/bookings_repository.dart';

@lazySingleton
class GetBookingsUseCase {
  final BookingsRepository repository;

  const GetBookingsUseCase(this.repository);

  Future<Either<Failure, List<BookingItemEntity>>> call({String? status}) {
    return repository.getBookings(status: status);
  }
}
