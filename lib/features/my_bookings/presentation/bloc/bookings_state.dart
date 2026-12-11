import '../../domain/entities/booking_item_entity.dart';

enum BookingsStatus { initial, loading, loaded, empty, error }

class BookingsState {
  final BookingsStatus status;
  final List<BookingItemEntity> items;
  final String? selectedStatus;
  final String? errorMessage;
  final String? successMessage;
  final bool isRefreshing;
  final String? cancellingBookingId;
  final String? deletingBookingId;
  final String? creatingItemId;

  const BookingsState({
    this.status = BookingsStatus.initial,
    this.items = const [],
    this.selectedStatus,
    this.errorMessage,
    this.successMessage,
    this.isRefreshing = false,
    this.cancellingBookingId,
    this.deletingBookingId,
    this.creatingItemId,
  });

  BookingsState copyWith({
    BookingsStatus? status,
    List<BookingItemEntity>? items,
    String? selectedStatus,
    bool clearSelectedStatus = false,
    String? errorMessage,
    bool clearError = false,
    String? successMessage,
    bool clearSuccess = false,
    bool? isRefreshing,
    String? cancellingBookingId,
    bool clearCancellingId = false,
    String? deletingBookingId,
    bool clearDeletingId = false,
    String? creatingItemId,
    bool clearCreatingId = false,
  }) {
    return BookingsState(
      status: status ?? this.status,
      items: items ?? this.items,
      selectedStatus: clearSelectedStatus
          ? null
          : (selectedStatus ?? this.selectedStatus),
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      successMessage: clearSuccess
          ? null
          : (successMessage ?? this.successMessage),
      isRefreshing: isRefreshing ?? this.isRefreshing,
      cancellingBookingId: clearCancellingId
          ? null
          : (cancellingBookingId ?? this.cancellingBookingId),
      deletingBookingId: clearDeletingId
          ? null
          : (deletingBookingId ?? this.deletingBookingId),
      creatingItemId: clearCreatingId
          ? null
          : (creatingItemId ?? this.creatingItemId),
    );
  }
}