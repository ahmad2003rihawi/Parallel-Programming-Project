import 'package:booking_system_ui/core/errors/failure.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../domain/entities/booking_item_entity.dart';
import '../../domain/repositories/bookings_repository.dart';
import '../datasources/bookings_remote_datasource.dart';

@LazySingleton(as: BookingsRepository)
class BookingsRepositoryImpl implements BookingsRepository {
  final BookingsRemoteDataSource remoteDataSource;

  const BookingsRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<BookingItemEntity>>> getBookings({
    String? status,
  }) async {
    try {
      final result = await remoteDataSource.getBookings(status: status);
      return Right(result);
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> createBooking({
    required int userId,
    required int type,
    int? flightSeatId,
    int? roomId,
  }) async {
    try {
      await remoteDataSource.createBooking(
        userId: userId,
        type: type,
        flightSeatId: flightSeatId,
        roomId: roomId,
      );
      return const Right(null);
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteBooking({
    required String bookingId,
  }) async {
    try {
      await remoteDataSource.deleteBooking(bookingId: bookingId);
      return const Right(null);
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> cancelBooking({
    required String bookingId,
  }) async {
    try {
      await remoteDataSource.cancelBooking(bookingId: bookingId);
      return const Right(null);
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }
}