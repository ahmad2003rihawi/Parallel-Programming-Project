import '../../domain/entities/booking_entity.dart';

enum BookingsLoadStatus { initial, loading, loaded, error }
enum BookingTabFilter { upcoming, past }

class BookingsState {
  final BookingsLoadStatus status;
  final BookingTabFilter selectedTab;
  final List<BookingEntity> allBookings;
  final String? errorMessage;

  const BookingsState({
    this.status = BookingsLoadStatus.initial,
    this.selectedTab = BookingTabFilter.upcoming,
    this.allBookings = const [],
    this.errorMessage,
  });

  List<BookingEntity> get filteredBookings => allBookings
      .where(
        (b) => selectedTab == BookingTabFilter.upcoming
            ? b.isUpcoming
            : !b.isUpcoming,
      )
      .toList();

  BookingsState copyWith({
    BookingsLoadStatus? status,
    BookingTabFilter? selectedTab,
    List<BookingEntity>? allBookings,
    String? errorMessage,
  }) {
    return BookingsState(
      status: status ?? this.status,
      selectedTab: selectedTab ?? this.selectedTab,
      allBookings: allBookings ?? this.allBookings,
      errorMessage: errorMessage,
    );
  }
}