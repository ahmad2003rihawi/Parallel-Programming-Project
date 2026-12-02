import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/bookings_usecases.dart';
import 'bookings_state.dart';

class BookingsCubit extends Cubit<BookingsState> {
  final GetBookingsUseCase getBookingsUseCase;
  final CancelBookingUseCase cancelBookingUseCase;

  BookingsCubit({
    required this.getBookingsUseCase,
    required this.cancelBookingUseCase,
  }) : super(const BookingsState());

  Future<void> loadBookings() async {
    emit(state.copyWith(status: BookingsLoadStatus.loading, errorMessage: null));
    final result = await getBookingsUseCase();
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: BookingsLoadStatus.error,
          errorMessage: failure.message,
        ),
      ),
      (bookings) => emit(
        state.copyWith(
          status: BookingsLoadStatus.loaded,
          allBookings: bookings,
        ),
      ),
    );
  }

  void changeTab(BookingTabFilter tab) {
    emit(state.copyWith(selectedTab: tab));
  }

  Future<void> cancelBooking(String id) async {
    final result = await cancelBookingUseCase(id);
    result.fold(
      (failure) => emit(state.copyWith(errorMessage: failure.message)),
      (bookings) => emit(
        state.copyWith(
          status: BookingsLoadStatus.loaded,
          allBookings: bookings,
        ),
      ),
    );
  }
}