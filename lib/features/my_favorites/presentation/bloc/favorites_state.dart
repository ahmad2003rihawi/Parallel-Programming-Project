import '../../domain/entities/favorite_item_entity.dart';

enum FavoritesStatus { initial, loading, loaded, empty, error }

class FavoritesState {
  final FavoritesStatus status;
  final List<FavoriteItemEntity> items;
  final String? errorMessage;
  final bool isRefreshing;
  final String? togglingItemId;

  const FavoritesState({
    this.status = FavoritesStatus.initial,
    this.items = const [],
    this.errorMessage,
    this.isRefreshing = false,
    this.togglingItemId,
  });

  FavoritesState copyWith({
    FavoritesStatus? status,
    List<FavoriteItemEntity>? items,
    String? errorMessage,
    bool clearError = false,
    bool? isRefreshing,
    String? togglingItemId,
    bool clearTogglingId = false,
  }) {
    return FavoritesState(
      status: status ?? this.status,
      items: items ?? this.items,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      isRefreshing: isRefreshing ?? this.isRefreshing,
      togglingItemId: clearTogglingId
          ? null
          : (togglingItemId ?? this.togglingItemId),
    );
  }
}
