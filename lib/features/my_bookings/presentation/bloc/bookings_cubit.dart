import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../domain/usecases/cancel_booking_usecase.dart';
import '../../domain/usecases/get_bookings_usecase.dart';
import 'bookings_state.dart';

@injectable
class BookingsCubit extends Cubit<BookingsState> {
  final GetBookingsUseCase getBookingsUseCase;
  final CancelBookingUseCase cancelBookingUseCase;

  BookingsCubit(this.getBookingsUseCase, this.cancelBookingUseCase)
    : super(const BookingsState());

  Future<void> fetchBookings({
    String? status,
    bool clearFilter = false,
    bool isRefresh = false,
  }) async {
    final targetStatus = clearFilter ? null : (status ?? state.selectedStatus);

    if (isRefresh) {
      emit(state.copyWith(isRefreshing: true, clearError: true));
    } else {
      emit(
        state.copyWith(
          status: BookingsStatus.loading,
          selectedStatus: targetStatus,
          clearSelectedStatus: targetStatus == null,
          clearError: true,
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

  Future<void> cancelBooking(String bookingId) async {
    emit(state.copyWith(cancellingBookingId: bookingId, clearError: true));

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
        emit(state.copyWith(clearCancellingId: true));
        await fetchBookings(isRefresh: true);
      },
    );
  }
}
