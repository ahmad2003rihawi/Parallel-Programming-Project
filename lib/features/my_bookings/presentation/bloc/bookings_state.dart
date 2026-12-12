import '../../domain/entities/booking_item_entity.dart';

enum BookingsStatus { initial, loading, loaded, empty, error }

class BookingsState {
  final BookingsStatus status;
  final List<BookingItemEntity> items;
  final String? selectedStatus;
  final String? errorMessage;
  final bool isRefreshing;
  final String? cancellingBookingId;

  const BookingsState({
    this.status = BookingsStatus.initial,
    this.items = const [],
    this.selectedStatus,
    this.errorMessage,
    this.isRefreshing = false,
    this.cancellingBookingId,
  });

  BookingsState copyWith({
    BookingsStatus? status,
    List<BookingItemEntity>? items,
    String? selectedStatus,
    bool clearSelectedStatus = false,
    String? errorMessage,
    bool clearError = false,
    bool? isRefreshing,
    String? cancellingBookingId,
    bool clearCancellingId = false,
  }) {
    return BookingsState(
      status: status ?? this.status,
      items: items ?? this.items,
      selectedStatus: clearSelectedStatus
          ? null
          : (selectedStatus ?? this.selectedStatus),
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      isRefreshing: isRefreshing ?? this.isRefreshing,
      cancellingBookingId: clearCancellingId
          ? null
          : (cancellingBookingId ?? this.cancellingBookingId),
    );
  }
}
