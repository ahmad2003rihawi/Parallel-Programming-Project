import '../../../home/domain/entities/home_item_entity.dart';

enum FavoritesStatus { initial, loading, loaded, empty, error }

class FavoritesState {
  final FavoritesStatus status;
  final List<HomeItemEntity> items;
  final String? errorMessage;

  const FavoritesState({
    this.status = FavoritesStatus.initial,
    this.items = const [],
    this.errorMessage,
  });

  FavoritesState copyWith({
    FavoritesStatus? status,
    List<HomeItemEntity>? items,
    String? errorMessage,
  }) {
    return FavoritesState(
      status: status ?? this.status,
      items: items ?? this.items,
      errorMessage: errorMessage,
    );
  }
}