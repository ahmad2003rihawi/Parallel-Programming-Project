import 'package:booking_system_ui/core/errors/failure.dart';
import 'package:dartz/dartz.dart';
import '../../domain/entities/booking_entity.dart';
import '../../domain/repositories/bookings_repository.dart';
import '../datasources/bookings_local_datasource.dart';

class BookingsRepositoryImpl implements BookingsRepository {
  final BookingsLocalDataSource localDataSource;
  const BookingsRepositoryImpl(this.localDataSource);

  @override
  Future<Either<Failure, List<BookingEntity>>> getBookings() async {
    try {
      return Right(await localDataSource.getBookings());
    } catch (e) {
      return Left(CacheFailure(message: 'تعذر تحميل الحجوزات: $e'));
    }
  }

  @override
  Future<Either<Failure, List<BookingEntity>>> cancelBooking(String id) async {
    try {
      return Right(await localDataSource.cancelBooking(id));
    } catch (e) {
      return Left(CacheFailure(message: 'تعذر إلغاء الحجز: $e'));
    }
  }
}