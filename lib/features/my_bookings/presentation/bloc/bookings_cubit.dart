import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../domain/usecases/cancel_booking_usecase.dart';
import '../../domain/usecases/create_booking_usecase.dart';
import '../../domain/usecases/delete_booking_usecase.dart';
import '../../domain/usecases/get_bookings_usecase.dart';
import 'bookings_state.dart';

@injectable
class BookingsCubit extends Cubit<BookingsState> {
  final GetBookingsUseCase getBookingsUseCase;
  final CancelBookingUseCase cancelBookingUseCase;
  final CreateBookingUseCase createBookingUseCase;
  final DeleteBookingUseCase deleteBookingUseCase;

  BookingsCubit(
    this.getBookingsUseCase,
    this.cancelBookingUseCase,
    this.createBookingUseCase,
    this.deleteBookingUseCase,
  ) : super(const BookingsState());

  Future<void> fetchBookings({
    String? status,
    bool clearFilter = false,
    bool isRefresh = false,
  }) async {
    final targetStatus = clearFilter ? null : (status ?? state.selectedStatus);

    if (isRefresh) {
      emit(
        state.copyWith(
          isRefreshing: true,
          clearError: true,
          clearSuccess: true,
        ),
      );
    } else {
      emit(
        state.copyWith(
          status: BookingsStatus.loading,
          selectedStatus: targetStatus,
          clearSelectedStatus: targetStatus == null,
          clearError: true,
          clearSuccess: true,
        ),
      );
    }

    final result = await getBookingsUseCase(status: targetStatus);

    result.fold(
      (failure) {
        emit(
          state.copyWith(
            status: BookingsStatus.error,
            errorMessage: failure.message,
            isRefreshing: false,
          ),
        );
      },
      (bookings) {
        emit(
          state.copyWith(
            status: bookings.isEmpty
                ? BookingsStatus.empty
                : BookingsStatus.loaded,
            items: bookings,
            isRefreshing: false,
            clearError: true,
          ),
        );
      },
    );
  }

  Future<void> createBooking({
    required String itemKey,
    required int userId,
    required int type,
    int? flightSeatId,
    int? roomId,
  }) async {
    emit(
      state.copyWith(
        creatingItemId: itemKey,
        clearError: true,
        clearSuccess: true,
      ),
    );

    final result = await createBookingUseCase(
      userId: userId,
      type: type,
      flightSeatId: type == 0 ? flightSeatId : null,
      roomId: type == 1 ? roomId : null,
    );

    await result.fold(
      (failure) async {
        emit(
          state.copyWith(
            clearCreatingId: true,
            errorMessage: failure.message,
          ),
        );
      },
      (_) async {
        emit(
          state.copyWith(
            clearCreatingId: true,
            successMessage: 'تم إنشاء الحجز بنجاح',
          ),
        );
        await fetchBookings(isRefresh: true);
      },
    );
  }

  Future<void> deleteBooking(String bookingId) async {
    emit(
      state.copyWith(
        deletingBookingId: bookingId,
        clearError: true,
        clearSuccess: true,
      ),
    );

    final result = await deleteBookingUseCase(bookingId: bookingId);

    await result.fold(
      (failure) async {
        emit(
          state.copyWith(
            clearDeletingId: true,
            errorMessage: failure.message,
          ),
        );
      },
      (_) async {
        emit(
          state.copyWith(
            clearDeletingId: true,
            successMessage: 'تم حذف الحجز بنجاح',
          ),
        );
        await fetchBookings(isRefresh: true);
      },
    );
  }

  Future<void> cancelBooking(String bookingId) async {
    emit(
      state.copyWith(
        cancellingBookingId: bookingId,
        clearError: true,
        clearSuccess: true,
      ),
    );

    final result = await cancelBookingUseCase(bookingId: bookingId);

    await result.fold(
      (failure) async {
        emit(
          state.copyWith(
            clearCancellingId: true,
            errorMessage: failure.message,
          ),
        );
      },
      (_) async {
        emit(
          state.copyWith(
            clearCancellingId: true,
            successMessage: 'تم إلغاء الحجز بنجاح',
          ),
        );
        await fetchBookings(isRefresh: true);
      },
    );
  }
}